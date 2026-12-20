import SwiftUI

/// PoseWala premium design system: deep black glass, violet→pink→gold
/// gradients, soft glows, rounded geometry. Used across camera, library,
/// and studio so the free app feels more premium than the paid rivals.
enum Theme {
    static let ink = Color(red: 0.10, green: 0.05, blue: 0.07)          // deep maroon-black
    static let maroon = Color(red: 0.16, green: 0.08, blue: 0.10)
    static let cardTaupe = Color(red: 0.28, green: 0.21, blue: 0.21)
    static let cardTaupeDark = Color(red: 0.13, green: 0.09, blue: 0.10)
    static let cream = Color(red: 0.93, green: 0.89, blue: 0.82)        // clay mannequin
    static let creamShadow = Color(red: 0.72, green: 0.66, blue: 0.58)
    static let magenta = Color(red: 0.85, green: 0.25, blue: 0.58)      // Open Camera CTA
    static let magentaGradient = LinearGradient(
        colors: [Color(red: 0.90, green: 0.32, blue: 0.62),
                 Color(red: 0.72, green: 0.18, blue: 0.50)],
        startPoint: .top, endPoint: .bottom)
    static let violet = Color(red: 0.49, green: 0.36, blue: 1.0)
    static let pink = Color(red: 0.93, green: 0.33, blue: 0.62)
    static let gold = Color(red: 0.98, green: 0.76, blue: 0.35)
    static let mint = Color(red: 0.30, green: 0.90, blue: 0.65)

    static let brandGradient = LinearGradient(
        colors: [violet, pink, gold],
        startPoint: .topLeading, endPoint: .bottomTrailing)

    static let cardGradients: [LinearGradient] = [
        LinearGradient(colors: [Color(red: 0.31, green: 0.27, blue: 0.90),
                                Color(red: 0.58, green: 0.20, blue: 0.92)],
                       startPoint: .topLeading, endPoint: .bottomTrailing),
        LinearGradient(colors: [Color(red: 0.85, green: 0.25, blue: 0.55),
                                Color(red: 0.98, green: 0.55, blue: 0.30)],
                       startPoint: .topLeading, endPoint: .bottomTrailing),
        LinearGradient(colors: [Color(red: 0.05, green: 0.55, blue: 0.65),
                                Color(red: 0.20, green: 0.35, blue: 0.95)],
                       startPoint: .topLeading, endPoint: .bottomTrailing),
        LinearGradient(colors: [Color(red: 0.12, green: 0.12, blue: 0.20),
                                Color(red: 0.35, green: 0.25, blue: 0.55)],
                       startPoint: .topLeading, endPoint: .bottomTrailing),
    ]

    static func cardGradient(for id: String) -> LinearGradient {
        cardGradients[abs(id.hashValue) % cardGradients.count]
    }
}

/// Frosted dark glass pill/card with a hairline gradient border.
struct GlassCard: ViewModifier {
    var cornerRadius: CGFloat = 18
    func body(content: Content) -> some View {
        content
            .background(.ultraThinMaterial.opacity(0.55),
                        in: RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Theme.brandGradient.opacity(0.55), lineWidth: 1))
            .shadow(color: .black.opacity(0.35), radius: 14, y: 6)
    }
}

extension View {
    func glassCard(cornerRadius: CGFloat = 18) -> some View {
        modifier(GlassCard(cornerRadius: cornerRadius))
    }

    /// Gradient brand text for the logo / headlines.
    func brandText() -> some View {
        self.foregroundStyle(Theme.brandGradient)
    }
}

/// Primary gradient CTA with glow.
struct PremiumButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.bold())
            .foregroundStyle(.white)
            .padding(.horizontal, 16).padding(.vertical, 11)
            .background(Theme.brandGradient, in: Capsule())
            .shadow(color: Theme.pink.opacity(0.45), radius: 12, y: 5)
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.spring(response: 0.3, dampingFraction: 0.7),
                       value: configuration.isPressed)
    }
}
