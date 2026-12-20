import CoreImage
import CoreImage.CIFilterBuiltins
import SwiftUI

/// Free studio: Digital Flash (relight), film looks, brightness/contrast.
/// Everything PosePal locks behind Pro — here it's all free, on-device.
struct StudioView: View {
    let original: UIImage
    let onSave: (UIImage) -> Void
    @Environment(\.dismiss) private var dismiss

    @State private var digitalFlash: Double = 0      // 0...1
    @State private var brightness: Double = 0        // -0.5...0.5
    @State private var contrast: Double = 1          // 0.5...1.5
    @State private var look: FilmLook = .none
    @State private var rendered: UIImage?

    enum FilmLook: String, CaseIterable, Identifiable {
        case none = "Original", warm = "Warm 35mm", noir = "Noir"
        case vivid = "Vivid", fade = "Faded", cool = "Cool Digicam"
        var id: String { rawValue }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(uiImage: rendered ?? original)
                    .resizable().scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(FilmLook.allCases) { item in
                            Button(item.rawValue) { look = item; render() }
                                .font(.caption.bold())
                                .padding(.horizontal, 12).padding(.vertical, 7)
                                .background(look == item ? Color.primary : Color.secondary.opacity(0.2),
                                            in: Capsule())
                                .foregroundStyle(look == item ? Color(.systemBackground) : .primary)
                        }
                    }
                }

                sliderRow("Digital Flash ⚡", value: $digitalFlash, range: 0...1)
                sliderRow("Brightness", value: $brightness, range: -0.5...0.5)
                sliderRow("Contrast", value: $contrast, range: 0.5...1.5)

                HStack {
                    ShareLink(item: Image(uiImage: rendered ?? original),
                              preview: SharePreview("PoseWala photo",
                                                    image: Image(uiImage: rendered ?? original))) {
                        Label("Share", systemImage: "square.and.arrow.up")
                    }
                    Spacer()
                    Button("Save to Photos ✦") {
                        onSave(rendered ?? original)
                        dismiss()
                    }
                    .buttonStyle(PremiumButtonStyle())
                }
            }
            .padding()
            .navigationTitle("Studio — all free ✦")
            .preferredColorScheme(.dark)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
            .onAppear { render() }
        }
    }

    private func sliderRow(_ title: String, value: Binding<Double>,
                           range: ClosedRange<Double>) -> some View {
        HStack {
            Text(title).font(.subheadline).frame(width: 130, alignment: .leading)
            Slider(value: value, in: range) { _ in render() }
        }
    }

    private func render() {
        guard let ci = CIImage(image: original) else { return }
        var image = ci

        // Digital Flash: lift shadows + gentle exposure, like a fill light.
        if digitalFlash > 0 {
            let shadow = CIFilter.highlightShadowAdjust()
            shadow.inputImage = image
            shadow.shadowAmount = Float(digitalFlash * 1.2)
            shadow.highlightAmount = Float(1 - digitalFlash * 0.25)
            image = shadow.outputImage ?? image
            let exposure = CIFilter.exposureAdjust()
            exposure.inputImage = image
            exposure.ev = Float(digitalFlash * 0.9)
            image = exposure.outputImage ?? image
        }

        switch look {
        case .none: break
        case .warm:
            image = apply(CIFilter.photoEffectTransfer(), to: image)
        case .noir:
            image = apply(CIFilter.photoEffectNoir(), to: image)
        case .vivid:
            image = apply(CIFilter.photoEffectChrome(), to: image)
        case .fade:
            image = apply(CIFilter.photoEffectFade(), to: image)
        case .cool:
            image = apply(CIFilter.photoEffectProcess(), to: image)
        }

        let controls = CIFilter.colorControls()
        controls.inputImage = image
        controls.brightness = Float(brightness)
        controls.contrast = Float(contrast)
        image = controls.outputImage ?? image

        let context = CIContext()
        if let cg = context.createCGImage(image, from: image.extent) {
            rendered = UIImage(cgImage: cg, scale: original.scale,
                               orientation: original.imageOrientation)
        }
    }

    private func apply(_ filter: CIFilter, to image: CIImage) -> CIImage {
        filter.setValue(image, forKey: kCIInputImageKey)
        return filter.outputImage ?? image
    }
}
