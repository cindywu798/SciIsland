import SwiftUI

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}

/// Luminous Botanical-Lab color palette for SciIsland (奇科岛).
enum SciTheme {
    static let canvas = Color(hex: 0xF4FAF9)
    static let canvasSoft = Color(hex: 0xE7F5F2)
    static let card = Color.white
    static let border = Color(hex: 0xD4E8E4)
    static let inkPrimary = Color(hex: 0x132A2E)
    static let inkSecondary = Color(hex: 0x526D73)

    static let teal = Color(hex: 0x0D9488)
    static let tealDeep = Color(hex: 0x0F766E)
    static let emerald = Color(hex: 0x10B981)
    static let emeraldDeep = Color(hex: 0x047857)
    static let sky = Color(hex: 0x0EA5E9)
    static let skyDeep = Color(hex: 0x0369A1)
    static let amber = Color(hex: 0xF59E0B)
    static let amberDeep = Color(hex: 0xB45309)
    static let coral = Color(hex: 0xF43F5E)
    static let coralDeep = Color(hex: 0xBE123C)
    static let indigo = Color(hex: 0x4F46E5)
    static let indigoDeep = Color(hex: 0x3730A3)
    static let gold = Color(hex: 0xFBBF24)
}

/// Tactile 3D chunky button matching the Island educational family.
struct ChunkyLabButtonStyle: ButtonStyle {
    let fill: Color
    let shadow: Color
    var foreground: Color = .white
    var cornerRadius: CGFloat = 18
    var depth: CGFloat = 5

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .bold, design: .rounded))
            .foregroundColor(foreground)
            .padding(.vertical, 13)
            .padding(.horizontal, 18)
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(shadow)
                        .offset(y: configuration.isPressed ? 1 : depth)
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(fill)
                        .offset(y: configuration.isPressed ? depth - 1 : 0)
                }
            )
            .padding(.bottom, depth)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct LabCardModifier: ViewModifier {
    var cornerRadius: CGFloat = 22
    var padding: CGFloat = 16
    var fill: Color = SciTheme.card

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(fill)
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .stroke(SciTheme.border, lineWidth: 1.4)
                    )
                    .shadow(color: Color(hex: 0x0F4C4C).opacity(0.06), radius: 10, x: 0, y: 4)
            )
    }
}

extension View {
    func labCard(cornerRadius: CGFloat = 22, padding: CGFloat = 16, fill: Color = SciTheme.card) -> some View {
        modifier(LabCardModifier(cornerRadius: cornerRadius, padding: padding, fill: fill))
    }
}

struct LabTagView: View {
    let text: String
    var color: Color = SciTheme.teal

    var body: some View {
        Text(text)
            .font(.system(size: 11, weight: .bold, design: .rounded))
            .foregroundColor(color)
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .background(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(color.opacity(0.12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(color.opacity(0.32), lineWidth: 1)
                    )
            )
    }
}

struct LabBackgroundView: View {
    var accentHex: UInt = 0x0D9488

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [SciTheme.canvas, Color(hex: accentHex, alpha: 0.08), SciTheme.canvasSoft],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            GeometryReader { geo in
                Circle()
                    .fill(Color(hex: accentHex, alpha: 0.08))
                    .frame(width: 240, height: 240)
                    .offset(x: geo.size.width - 130, y: -70)

                Circle()
                    .fill(SciTheme.amber.opacity(0.07))
                    .frame(width: 190, height: 190)
                    .offset(x: -70, y: geo.size.height - 210)
            }
            .ignoresSafeArea()
        }
    }
}
