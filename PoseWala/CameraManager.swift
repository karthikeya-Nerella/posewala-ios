import AVFoundation
import AudioToolbox
import Photos
import UIKit
import Vision

/// Camera session + on-device body-pose detection + match scoring +
/// countdown capture. No network, no account, nothing leaves the phone.
final class CameraManager: NSObject, ObservableObject {

    @Published var isAuthorized = false
    @Published var authorizationDenied = false
    @Published var isFrontCamera = true
    @Published var countdown: Int? = nil
    @Published var countdownSeconds = 3
    @Published var lastPhoto: UIImage? = nil
    @Published var flashOpacity: Double = 0
    /// Live pose-match score 0...100 against the selected guide (nil = no body seen).
    @Published var matchScore: Int? = nil
    @Published var autoCapture = false

    /// First figure of the selected pose, set by the view.
    var targetFigure: [Joint: CGPoint]? = nil

    let session = AVCaptureSession()
    private let sessionQueue = DispatchQueue(label: "posewala.session")
    private let videoQueue = DispatchQueue(label: "posewala.video")
    private let photoOutput = AVCapturePhotoOutput()
    private var videoInput: AVCaptureDeviceInput?
    private var lastAnalysis = Date.distantPast
    private var countdownTask: Task<Void, Never>?
    private var goodScoreFrames = 0

    func start() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            isAuthorized = true
            configureSession()
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { [weak self] granted in
                DispatchQueue.main.async {
                    self?.isAuthorized = granted
                    self?.authorizationDenied = !granted
                    if granted { self?.configureSession() }
                }
            }
        default:
            authorizationDenied = true
        }
    }

    func stop() {
        countdownTask?.cancel()
        sessionQueue.async { [session] in
            if session.isRunning { session.stopRunning() }
        }
    }

    private func configureSession() {
        sessionQueue.async { [weak self] in
            guard let self, !self.session.isRunning else { return }
            self.session.beginConfiguration()
            self.session.sessionPreset = .photo
            self.addCameraInput(position: .front)
            if self.session.canAddOutput(self.photoOutput) {
                self.session.addOutput(self.photoOutput)
            }
            let videoOutput = AVCaptureVideoDataOutput()
            videoOutput.alwaysDiscardsLateVideoFrames = true
            videoOutput.setSampleBufferDelegate(self, queue: self.videoQueue)
            if self.session.canAddOutput(videoOutput) {
                self.session.addOutput(videoOutput)
            }
            if let connection = videoOutput.connection(with: .video),
               connection.isVideoRotationAngleSupported(90) {
                connection.videoRotationAngle = 90
            }
            self.session.commitConfiguration()
            self.session.startRunning()
        }
    }

    private func addCameraInput(position: AVCaptureDevice.Position) {
        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                   for: .video, position: position),
              let input = try? AVCaptureDeviceInput(device: device),
              session.canAddInput(input) else { return }
        session.addInput(input)
        videoInput = input
    }

    func switchCamera() {
        let newPosition: AVCaptureDevice.Position = isFrontCamera ? .back : .front
        isFrontCamera.toggle()
        sessionQueue.async { [weak self] in
            guard let self else { return }
            self.session.beginConfiguration()
            if let old = self.videoInput { self.session.removeInput(old) }
            self.addCameraInput(position: newPosition)
            self.session.commitConfiguration()
        }
    }

    // MARK: Capture

    func triggerCapture() {
        guard countdown == nil else { return }
        countdownTask?.cancel()
        countdownTask = Task { @MainActor [weak self] in
            guard let self else { return }
            if self.countdownSeconds > 0 {
                for remaining in stride(from: self.countdownSeconds, through: 1, by: -1) {
                    if Task.isCancelled { return }
                    self.countdown = remaining
                    AudioServicesPlaySystemSound(1113)
                    UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                    try? await Task.sleep(nanoseconds: 1_000_000_000)
                }
            }
            if Task.isCancelled { return }
            self.countdown = nil
            self.capturePhoto()
        }
    }

    func cancelCountdown() {
        countdownTask?.cancel()
        countdown = nil
    }

    private func capturePhoto() {
        if let connection = photoOutput.connection(with: .video),
           connection.isVideoRotationAngleSupported(90) {
            connection.videoRotationAngle = 90
        }
        photoOutput.capturePhoto(with: AVCapturePhotoSettings(), delegate: self)
    }

    func saveToPhotos(_ image: UIImage) {
        PHPhotoLibrary.requestAuthorization(for: .addOnly) { status in
            guard status == .authorized || status == .limited else { return }
            PHPhotoLibrary.shared().performChanges {
                PHAssetChangeRequest.creationRequestForAsset(from: image)
            }
        }
    }
}

extension CameraManager: AVCapturePhotoCaptureDelegate {
    func photoOutput(_ output: AVCapturePhotoOutput,
                     didFinishProcessingPhoto photo: AVCapturePhoto,
                     error: Error?) {
        guard error == nil,
              let data = photo.fileDataRepresentation(),
              var image = UIImage(data: data) else { return }
        if isFrontCamera, let cg = image.cgImage {
            image = UIImage(cgImage: cg, scale: image.scale, orientation: .leftMirrored)
        }
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            self.flashOpacity = 0.9
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { self.flashOpacity = 0 }
            AudioServicesPlaySystemSound(1108)
            self.lastPhoto = image
            self.saveToPhotos(image)
        }
    }
}

// MARK: - Body-pose detection + scoring

extension CameraManager: AVCaptureVideoDataOutputSampleBufferDelegate {
    func captureOutput(_ output: AVCaptureOutput,
                       didOutput sampleBuffer: CMSampleBuffer,
                       from connection: AVCaptureConnection) {
        let now = Date()
        guard now.timeIntervalSince(lastAnalysis) > 0.12 else { return }
        lastAnalysis = now
        guard let target = targetFigure else { return }

        let request = VNDetectHumanBodyPoseRequest()
        let handler = VNImageRequestHandler(cmSampleBuffer: sampleBuffer,
                                            orientation: .up, options: [:])
        do { try handler.perform([request]) } catch { return }
        guard let observation = request.results?.first else {
            DispatchQueue.main.async { [weak self] in
                self?.matchScore = nil
                self?.goodScoreFrames = 0
            }
            return
        }

        let mapping: [(Joint, VNHumanBodyPoseObservation.JointName)] = [
            (.head, .nose), (.neck, .neck),
            (.leftShoulder, .leftShoulder), (.leftElbow, .leftElbow), (.leftWrist, .leftWrist),
            (.rightShoulder, .rightShoulder), (.rightElbow, .rightElbow), (.rightWrist, .rightWrist),
            (.leftHip, .leftHip), (.leftKnee, .leftKnee), (.leftAnkle, .leftAnkle),
            (.rightHip, .rightHip), (.rightKnee, .rightKnee), (.rightAnkle, .rightAnkle),
        ]
        var detected: [Joint: CGPoint] = [:]
        for (joint, name) in mapping {
            if let point = try? observation.recognizedPoint(name), point.confidence > 0.25 {
                // Vision origin is bottom-left; overlay origin is top-left.
                detected[joint] = CGPoint(x: point.location.x, y: 1 - point.location.y)
            }
        }
        let score = PoseMatcher.score(target: target, detected: detected)

        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            self.matchScore = score
            // Auto-capture: hold a great match for ~1 second.
            if self.autoCapture, self.countdown == nil {
                if score >= 85 {
                    self.goodScoreFrames += 1
                    if self.goodScoreFrames >= 8 {
                        self.goodScoreFrames = 0
                        self.triggerCapture()
                    }
                } else {
                    self.goodScoreFrames = 0
                }
            }
        }
    }
}
