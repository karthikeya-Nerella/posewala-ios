import SwiftUI

/// Clay-mannequin pose figure, drawn entirely in code: thick cream limbs
/// with soft shadow + highlight, filled torso, round head. No copied
/// artwork — every pose is generated from joint coordinates.
struct SkeletonView: View {
    let figure: Figure
    var opacity: Double = 0.92

    var body: some View {
        Canvas { context, size in
            let scale = min(size.width, size.height)
            func pt(_ j: Joint) -> CGPoint {
                let p = figure[j] ?? CGPoint(x: 0.5, y: 0.5)
                return CGPoint(x: p.x * size.width, y: p.y * size.height)
            }
            // Torso: filled clay shape
            var torso = Path()
            torso.move(to: pt(.leftShoulder))
            torso.addLine(to: pt(.rightShoulder))
            torso.addLine(to: pt(.rightHip))
            torso.addLine(to: pt(.leftHip))
            torso.closeSubpath()
            context.fill(torso, with: .linearGradient(
                Gradient(colors: [Theme.cream, Theme.creamShadow]),
                startPoint: CGPoint(x: 0, y: 0),
                endPoint: CGPoint(x: size.width, y: size.height)))
            // Limbs: shadow pass, clay pass, highlight pass
            let passes: [(CGFloat, Color, CGFloat)] = [
                (0.115, Theme.creamShadow.opacity(0.55), 0.012),
                (0.092, Theme.cream, 0),
                (0.040, Color.white.opacity(0.55), -0.018),
            ]
            for (width, color, offset) in passes {
                for (a, b) in Joint.bones {
                    var line = Path()
                    line.move(to: CGPoint(x: pt(a).x + offset * scale, y: pt(a).y))
                    line.addLine(to: CGPoint(x: pt(b).x + offset * scale, y: pt(b).y))
                    context.stroke(line, with: .color(color),
                                   style: StrokeStyle(lineWidth: width * scale,
                                                      lineCap: .round, lineJoin: .round))
                }
            }
            // Head: clay sphere with soft shading
            let head = pt(.head)
            let r = 0.075 * scale
            let headRect = CGRect(x: head.x - r, y: head.y - r, width: r * 2, height: r * 2.15)
            context.fill(Path(ellipseIn: headRect), with: .radialGradient(
                Gradient(colors: [Color.white.opacity(0.95), Theme.cream, Theme.creamShadow]),
                center: CGPoint(x: head.x - r * 0.35, y: head.y - r * 0.4),
                startRadius: r * 0.1, endRadius: r * 1.5))
        }
        .opacity(opacity)
        .shadow(color: .black.opacity(0.35), radius: 10, y: 6)
    }
}

/// Library card: clay mannequin on dark taupe, name bottom-left.
struct PoseThumbnail: View {
    let pose: PoseGuide
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RadialGradient(colors: [Theme.cardTaupe, Theme.cardTaupeDark],
                           center: .center, startRadius: 10, endRadius: 190)
            if let clay = ClayPose.image(for: pose) {
                Image(uiImage: clay).resizable().scaledToFit().padding(12)
            } else {
                HStack(spacing: 0) {
                    ForEach(Array(pose.figures.enumerated()), id: \.offset) { _, figure in
                        SkeletonView(figure: figure).padding(10)
                    }
                }
            }
            LinearGradient(colors: [.clear, .black.opacity(0.45)],
                           startPoint: .center, endPoint: .bottom)
            Text(pose.name.lowercased())
                .font(.subheadline.bold()).foregroundStyle(.white)
                .padding(12)
        }
    }
}

/// Multi-figure (couple/group) convenience used by the camera overlay.
struct SkeletonViewPlural: View {
    let figures: [Figure]
    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(figures.enumerated()), id: \.offset) { _, f in
                SkeletonView(figure: f)
            }
        }
    }
}
