import AVFoundation
import PhotosUI
import SwiftUI

enum CameraMode: String, CaseIterable, Identifiable {
    case overlay = "overlay", normal = "normal", poses = "poses"
    var id: String { rawValue }
}

struct ContentView: View {
    @StateObject private var camera = CameraManager()
    @State private var mode: CameraMode = .poses
    @State private var selectedPose: PoseGuide = PoseLibrary.all[0]
    @State private var showLibrary = false
    @State private var showStudio = false
    @State private var favorites: Set<String> = []

    // Overlay transform (pinch / drag / rotate), shared by pose + reference photo
    @State private var overlayScale: CGFloat = 0.92
    @State private var overlayOffset: CGSize = .zero
    @State private var overlayRotation: Angle = .zero
    @State private var overlayOpacity: Double = 0.75
    @State private var referenceItem: PhotosPickerItem?
    @State private var referenceImage: UIImage?

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if camera.authorizationDenied {
                deniedView
            } else {
                CameraPreview(session: camera.session).ignoresSafeArea()
                overlayLayer
                VStack {
                    topBar
                    Spacer()
                    if mode == .poses { scorePill }
                    controls
                }
                .padding()
            }

            if let countdown = camera.countdown {
                Text("\(countdown)")
                    .font(.system(size: 140, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white).shadow(radius: 12)
            }
            Color.white.opacity(camera.flashOpacity)
                .ignoresSafeArea().allowsHitTesting(false)
                .animation(.easeOut(duration: 0.35), value: camera.flashOpacity)
        }
        .onAppear {
            camera.targetFigure = selectedPose.figures.first
            camera.start()
        }
        .onDisappear { camera.stop() }
        .onChange(of: selectedPose) { _, pose in
            camera.targetFigure = pose.figures.first
            resetOverlay()
        }
        .sheet(isPresented: $showLibrary) {
            PoseLibraryView(selected: $selectedPose, favorites: $favorites)
        }
        .sheet(isPresented: $showStudio) {
            if let photo = camera.lastPhoto {
                StudioView(original: photo) { edited in
                    camera.lastPhoto = edited
                    camera.saveToPhotos(edited)
                }
            }
        }
        .onChange(of: referenceItem) { _, item in
            Task {
                if let data = try? await item?.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {
                    referenceImage = image
                    mode = .overlay
                    resetOverlay()
                }
            }
        }
    }

    // MARK: Overlay

    @ViewBuilder
    private var overlayLayer: some View {
        GeometryReader { geo in
            let side = min(geo.size.width, geo.size.height * 0.82)
            Group {
                if mode == .poses {
                    Group {
                        // Real clay-human image when we have one for this pose,
                        // code-drawn clay figure otherwise.
                        if let clay = ClayPose.image(for: selectedPose) {
                            Image(uiImage: clay).resizable().scaledToFit()
                        } else {
                            SkeletonViewPlural(figures: selectedPose.figures)
                        }
                    }
                        .frame(width: side * 0.72, height: side)
                } else if mode == .overlay, let referenceImage {
                    Image(uiImage: referenceImage)
                        .resizable().scaledToFit()
                        .frame(width: side * 0.8, height: side)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .opacity(overlayOpacity)
            .scaleEffect(overlayScale)
            .rotationEffect(overlayRotation)
            .offset(overlayOffset)
            .position(x: geo.size.width / 2, y: geo.size.height / 2)
            .gesture(
                DragGesture()
                    .onChanged { overlayOffset = $0.translation }
            )
            .gesture(
                MagnifyGesture()
                    .onChanged { overlayScale = min(max($0.magnification * 0.92, 0.3), 2.2) }
            )
            .gesture(
                RotateGesture()
                    .onChanged { overlayRotation = $0.rotation }
            )
        }
        .ignoresSafeArea()
    }

    private func resetOverlay() {
        overlayScale = 0.92
        overlayOffset = .zero
        overlayRotation = .zero
    }

    // MARK: Chrome

    private var topBar: some View {
        HStack {
            Label("PoseWala", systemImage: "figure.stand")
                .font(.title3.bold()).brandText()
                .shadow(color: .black.opacity(0.4), radius: 6)
            Text("ALL FREE ✦")
                .font(.caption2.bold())
                .padding(.horizontal, 8).padding(.vertical, 4)
                .background(Theme.brandGradient, in: Capsule()).foregroundStyle(.white)
            Spacer()
            Button { camera.switchCamera() } label: {
                Image(systemName: "arrow.triangle.2.circlepath.camera.fill")
                    .font(.title3).foregroundStyle(.white)
                    .padding(10).background(.black.opacity(0.35), in: Circle())
            }
            .accessibilityLabel("Switch camera")
        }
    }

    private var scorePill: some View {
        HStack(spacing: 8) {
            if let score = camera.matchScore {
                Text(score >= 85 ? "Perfect pose! 🔥" : score >= 65 ? "Almost there…" : "Line up with the guide")
                    .font(.subheadline.bold())
                Text("\(score)%")
                    .font(.subheadline.bold().monospacedDigit())
                    .padding(.horizontal, 8).padding(.vertical, 3)
                    .background(score >= 85 ? Color.green : Color.orange, in: Capsule())
            } else {
                Text(selectedPose.name).font(.subheadline.bold())
                Text("· step into frame").font(.subheadline).opacity(0.8)
            }
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 16).padding(.vertical, 11)
        .glassCard(cornerRadius: 99)
        .padding(.bottom, 10)
    }

    private var controls: some View {
        VStack(spacing: 12) {
            // Zoom pill like the reference camera: 0.5 · 1x · 5
            HStack(spacing: 22) {
                Text("0.5").opacity(0.85)
                Text("1×").font(.subheadline.bold()).foregroundStyle(.black)
                    .padding(9).background(.white, in: Circle())
                Text("5").opacity(0.85)
            }
            .font(.subheadline.bold()).foregroundStyle(.white)
            .padding(.horizontal, 20).padding(.vertical, 6)
            .background(.black.opacity(0.35), in: Capsule())

            Picker("Mode", selection: $mode) {
                ForEach(CameraMode.allCases) { Text($0.rawValue).tag($0) }
            }
            .pickerStyle(.segmented)

            if mode != .normal {
                HStack(spacing: 10) {
                    Image(systemName: "eye").foregroundStyle(.white)
                    Slider(value: $overlayOpacity, in: 0.15...1).tint(Theme.magenta)
                    Button("Reset") { resetOverlay() }
                        .font(.caption.bold()).foregroundStyle(.white)
                }
            }

            HStack(spacing: 10) {
                if mode == .poses {
                    Button { showLibrary = true } label: {
                        VStack(spacing: 2) {
                            Image(systemName: "figure.stand").font(.title3)
                            Text("Poses").font(.caption2.bold())
                        }
                        .foregroundStyle(.white)
                        .frame(width: 68, height: 68)
                        .background(Theme.magentaGradient, in: Circle())
                        .shadow(color: Theme.magenta.opacity(0.5), radius: 14)
                    }
                    Button {
                        if let next = PoseLibrary.all.randomElement() { selectedPose = next }
                    } label: {
                        Image(systemName: "shuffle")
                    }
                    .buttonStyle(.bordered)
                    .accessibilityLabel("Random pose")
                }
                if mode == .overlay {
                    PhotosPicker(selection: $referenceItem, matching: .images) {
                        Label("Pick reference photo", systemImage: "photo.on.rectangle")
                    }
                    .buttonStyle(.borderedProminent)
                }
                Menu {
                    ForEach([0, 3, 5, 10], id: \.self) { seconds in
                        Button("\(seconds)s timer") { camera.countdownSeconds = seconds }
                    }
                    Toggle("Auto-capture at 85%+ match", isOn: $camera.autoCapture)
                } label: {
                    Label("\(camera.countdownSeconds)s", systemImage: "timer")
                }
                .buttonStyle(.bordered)
            }
            .tint(.white)

            HStack {
                Button {
                    if camera.lastPhoto != nil { showStudio = true }
                } label: {
                    Group {
                        if let photo = camera.lastPhoto {
                            Image(uiImage: photo).resizable().scaledToFill()
                        } else {
                            Image(systemName: "wand.and.stars").foregroundStyle(.white)
                        }
                    }
                    .frame(width: 52, height: 52)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(.white, lineWidth: 1.5))
                }
                .accessibilityLabel("Open studio")
                Spacer()
                Button {
                    if camera.countdown == nil { camera.triggerCapture() }
                    else { camera.cancelCountdown() }
                } label: {
                    ZStack {
                        Circle().stroke(Theme.brandGradient, lineWidth: 5)
                            .frame(width: 78, height: 78)
                            .shadow(color: Theme.pink.opacity(0.55), radius: 14)
                        Circle().fill(camera.countdown == nil ? Color.white : Color.red)
                            .frame(width: 62, height: 62)
                        if camera.countdown != nil {
                            Image(systemName: "xmark").bold().foregroundStyle(.white)
                        }
                    }
                }
                .accessibilityLabel("Take photo")
                Spacer()
                Color.clear.frame(width: 52, height: 52)
            }
        }
    }

    private var deniedView: some View {
        VStack(spacing: 16) {
            Image(systemName: "figure.stand")
                .font(.system(size: 56)).foregroundStyle(.white)
            Text("Camera access needed")
                .font(.title2.bold()).foregroundStyle(.white)
            Text("PoseWala uses the camera to show the pose guide over you and take the photo. Everything stays on your phone — no account, no uploads.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.8))
            Button("Open Settings") {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(url)
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(32)
    }
}

// MARK: - Pose library sheet

struct PoseLibraryView: View {
    @Binding var selected: PoseGuide
    @Binding var favorites: Set<String>
    @Environment(\.dismiss) private var dismiss
    @State private var audience: Audience = .men
    @State private var vibe: Vibe? = nil
    @State private var query = ""

    private var results: [PoseGuide] {
        PoseLibrary.search(query, audience: audience, vibe: vibe)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 10) {
                Picker("Audience", selection: $audience) {
                    ForEach(Audience.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        chip("✦ all \(PoseLibrary.all.count)", active: vibe == nil) { vibe = nil }
                        ForEach(Vibe.allCases) { item in
                            chip("\(item.rawValue.lowercased()) \(PoseLibrary.all.filter { $0.vibe == item }.count)",
                                 active: vibe == item) { vibe = item }
                        }
                    }
                    .padding(.horizontal)
                }

                ScrollView {
                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 12),
                                        GridItem(.flexible(), spacing: 12)],
                              spacing: 12) {
                        ForEach(results) { pose in
                            Button {
                                selected = pose
                                dismiss()
                            } label: {
                                PoseThumbnail(pose: pose)
                                    .aspectRatio(0.80, contentMode: .fit)
                                    .clipShape(RoundedRectangle(cornerRadius: 22))
                                    .overlay(RoundedRectangle(cornerRadius: 22)
                                        .stroke(.white.opacity(0.10), lineWidth: 1))
                                    .overlay(alignment: .topTrailing) {
                                        Button {
                                            if favorites.contains(pose.id) {
                                                favorites.remove(pose.id)
                                            } else {
                                                favorites.insert(pose.id)
                                            }
                                        } label: {
                                            Image(systemName: favorites.contains(pose.id)
                                                  ? "heart.fill" : "heart")
                                                .foregroundStyle(.white)
                                                .padding(10)
                                        }
                                    }
                            }
                        }
                    }
                    .padding(.horizontal, 14)
                    .padding(.bottom, 90)
                }
            }
            .background(LinearGradient(colors: [Theme.maroon, Theme.ink],
                                       startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea())
            .safeAreaInset(edge: .bottom) {
                Button { dismiss() } label: {
                    Label("Open Camera", systemImage: "camera.fill")
                        .font(.headline).foregroundStyle(.white)
                        .frame(maxWidth: .infinity).padding(.vertical, 17)
                        .background(Theme.magentaGradient,
                                    in: RoundedRectangle(cornerRadius: 20))
                        .shadow(color: Theme.magenta.opacity(0.45), radius: 16, y: 6)
                }
                .padding(.horizontal, 14).padding(.bottom, 8)
            }
            .preferredColorScheme(.dark)
            .navigationTitle("Select Pose — all free ✦")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $query, prompt: "Search poses")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
        }
    }

    private func chip(_ title: String, active: Bool, action: @escaping () -> Void) -> some View {
        Button(title, action: action)
            .font(.subheadline.bold())
            .padding(.horizontal, 16).padding(.vertical, 10)
            .background(active ? Color(red: 0.96, green: 0.92, blue: 0.94)
                               : Color.white.opacity(0.08), in: Capsule())
            .overlay(Capsule().stroke(.white.opacity(active ? 0 : 0.14), lineWidth: 1))
            .foregroundStyle(active ? Color.black : Color.white.opacity(0.85))
    }
}

struct CameraPreview: UIViewRepresentable {
    let session: AVCaptureSession
    func makeUIView(context: Context) -> PreviewView {
        let view = PreviewView()
        view.videoPreviewLayer.session = session
        view.videoPreviewLayer.videoGravity = .resizeAspectFill
        return view
    }
    func updateUIView(_ uiView: PreviewView, context: Context) {}
    final class PreviewView: UIView {
        override class var layerClass: AnyClass { AVCaptureVideoPreviewLayer.self }
        var videoPreviewLayer: AVCaptureVideoPreviewLayer { layer as! AVCaptureVideoPreviewLayer }
    }
}
