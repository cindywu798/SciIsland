import SwiftUI

/// Hand-crafted pure SwiftUI vector mascot: Nova / 奇奇 (Lab Owl Scientist).
struct OwlMascotView: View {
    var stageIndex: Int = 0
    var equipped: Set<String> = [OwlAccessory.goggles.rawValue]
    var size: CGFloat = 128
    var isExcited: Bool = false

    @State private var floatOffset: CGFloat = 0
    @State private var blinkClosed: Bool = false

    private var hasGoggles: Bool { equipped.contains(OwlAccessory.goggles.rawValue) }
    private var hasTelescope: Bool { equipped.contains(OwlAccessory.telescope.rawValue) }
    private var hasCape: Bool { equipped.contains(OwlAccessory.leafCape.rawValue) }
    private var hasCrown: Bool { equipped.contains(OwlAccessory.teslaCrown.rawValue) }
    private var hasCoat: Bool { equipped.contains(OwlAccessory.labCoat.rawValue) }
    private var hasHalo: Bool { equipped.contains(OwlAccessory.atomHalo.rawValue) }

    private var bodyColor: Color {
        switch stageIndex {
        case 0: return Color(hex: 0xA67B5B)
        case 1: return Color(hex: 0x8F6346)
        case 2: return Color(hex: 0x2F857A)
        case 3: return Color(hex: 0x4F46E5)
        default: return Color(hex: 0x1E293B)
        }
    }

    private var bellyColor: Color {
        stageIndex >= 3 ? Color(hex: 0xE0F2FE) : Color(hex: 0xF6E8D5)
    }

    var body: some View {
        let s = size / 128.0
        ZStack {
            // Stage evolution aura
            if stageIndex >= 2 {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [SciTheme.teal.opacity(0.28), Color.clear],
                            center: .center,
                            startRadius: 12 * s,
                            endRadius: 68 * s
                        )
                    )
                    .frame(width: 132 * s, height: 132 * s)
            }

            // Golden Atom Halo behind head
            if hasHalo {
                ZStack {
                    Ellipse()
                        .stroke(SciTheme.gold, lineWidth: 2.6 * s)
                        .frame(width: 96 * s, height: 34 * s)
                        .rotationEffect(.degrees(-22))
                    Ellipse()
                        .stroke(SciTheme.teal, lineWidth: 2.2 * s)
                        .frame(width: 96 * s, height: 34 * s)
                        .rotationEffect(.degrees(22))
                    Circle()
                        .fill(SciTheme.gold)
                        .frame(width: 8 * s, height: 8 * s)
                        .offset(x: 42 * s, y: -12 * s)
                }
                .offset(y: -36 * s)
            }

            // Botanist Leaf Cape
            if hasCape {
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [SciTheme.emerald, SciTheme.tealDeep],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 98 * s, height: 62 * s)
                    .offset(y: 26 * s)
            }

            // Owl torso & head
            ZStack {
                // Ear tufts
                HStack(spacing: 48 * s) {
                    RoundedRectangle(cornerRadius: 6 * s)
                        .fill(bodyColor)
                        .frame(width: 18 * s, height: 22 * s)
                        .rotationEffect(.degrees(-24))
                    RoundedRectangle(cornerRadius: 6 * s)
                        .fill(bodyColor)
                        .frame(width: 18 * s, height: 22 * s)
                        .rotationEffect(.degrees(24))
                }
                .offset(y: -38 * s)

                // Wings
                HStack(spacing: 68 * s) {
                    Capsule()
                        .fill(bodyColor.opacity(0.92))
                        .frame(width: 24 * s, height: 44 * s)
                        .rotationEffect(.degrees(isExcited ? 32 : 14))
                    Capsule()
                        .fill(bodyColor.opacity(0.92))
                        .frame(width: 24 * s, height: 44 * s)
                        .rotationEffect(.degrees(isExcited ? -32 : -14))
                }
                .offset(y: 12 * s)

                // Main rounded owl body
                RoundedRectangle(cornerRadius: 42 * s, style: .continuous)
                    .fill(bodyColor)
                    .frame(width: 84 * s, height: 92 * s)

                // Starry Lab Coat overlay
                if hasCoat {
                    RoundedRectangle(cornerRadius: 28 * s, style: .continuous)
                        .fill(Color.white.opacity(0.92))
                        .frame(width: 78 * s, height: 46 * s)
                        .offset(y: 24 * s)
                }

                // Soft Belly
                Ellipse()
                    .fill(bellyColor)
                    .frame(width: 56 * s, height: 48 * s)
                    .offset(y: 18 * s)

                // Glowing Turquoise Science Flask held in center
                ZStack {
                    Path { p in
                        p.move(to: CGPoint(x: 11 * s, y: 0))
                        p.addLine(to: CGPoint(x: 17 * s, y: 0))
                        p.addLine(to: CGPoint(x: 17 * s, y: 8 * s))
                        p.addLine(to: CGPoint(x: 26 * s, y: 24 * s))
                        p.addLine(to: CGPoint(x: 2 * s, y: 24 * s))
                        p.addLine(to: CGPoint(x: 11 * s, y: 8 * s))
                        p.closeSubpath()
                    }
                    .fill(Color(hex: 0xCCFBF1))
                    .overlay(
                        Path { p in
                            p.move(to: CGPoint(x: 6 * s, y: 15 * s))
                            p.addLine(to: CGPoint(x: 22 * s, y: 15 * s))
                            p.addLine(to: CGPoint(x: 25 * s, y: 23 * s))
                            p.addLine(to: CGPoint(x: 3 * s, y: 23 * s))
                            p.closeSubpath()
                        }
                        .fill(SciTheme.teal)
                    )
                    .overlay(
                        Path { p in
                            p.move(to: CGPoint(x: 11 * s, y: 0))
                            p.addLine(to: CGPoint(x: 17 * s, y: 0))
                            p.addLine(to: CGPoint(x: 17 * s, y: 8 * s))
                            p.addLine(to: CGPoint(x: 26 * s, y: 24 * s))
                            p.addLine(to: CGPoint(x: 2 * s, y: 24 * s))
                            p.addLine(to: CGPoint(x: 11 * s, y: 8 * s))
                            p.closeSubpath()
                        }
                        .stroke(SciTheme.tealDeep, lineWidth: 1.5 * s)
                    )
                    .frame(width: 28 * s, height: 26 * s)
                }
                .offset(y: 22 * s)

                // Facial eye discs
                HStack(spacing: 8 * s) {
                    owlEye(s: s)
                    owlEye(s: s)
                }
                .offset(y: -14 * s)

                // Brass Safety Goggles
                if hasGoggles {
                    HStack(spacing: 4 * s) {
                        Circle()
                            .stroke(SciTheme.amber, lineWidth: 4 * s)
                            .background(Circle().fill(Color.cyan.opacity(0.14)))
                            .frame(width: 30 * s, height: 30 * s)
                        Rectangle()
                            .fill(SciTheme.amberDeep)
                            .frame(width: 6 * s, height: 4 * s)
                        Circle()
                            .stroke(SciTheme.amber, lineWidth: 4 * s)
                            .background(Circle().fill(Color.cyan.opacity(0.14)))
                            .frame(width: 30 * s, height: 30 * s)
                    }
                    .offset(y: -14 * s)
                }

                // Golden Beak
                Path { p in
                    p.move(to: CGPoint(x: 7 * s, y: 0))
                    p.addLine(to: CGPoint(x: 14 * s, y: 7 * s))
                    p.addLine(to: CGPoint(x: 7 * s, y: 14 * s))
                    p.addLine(to: CGPoint(x: 0, y: 7 * s))
                    p.closeSubpath()
                }
                .fill(SciTheme.amber)
                .frame(width: 14 * s, height: 14 * s)
                .offset(y: 1 * s)

                // Feet
                HStack(spacing: 22 * s) {
                    Capsule().fill(SciTheme.amber).frame(width: 16 * s, height: 8 * s)
                    Capsule().fill(SciTheme.amber).frame(width: 16 * s, height: 8 * s)
                }
                .offset(y: 47 * s)

                // Spark Antenna Crown
                if hasCrown {
                    VStack(spacing: 0) {
                        Image(systemName: "bolt.fill")
                            .font(.system(size: 16 * s, weight: .bold))
                            .foregroundColor(SciTheme.gold)
                        Rectangle()
                            .fill(SciTheme.amberDeep)
                            .frame(width: 3 * s, height: 10 * s)
                    }
                    .offset(y: -56 * s)
                }

                // Pocket Telescope tucked at right wing
                if hasTelescope {
                    RoundedRectangle(cornerRadius: 4 * s)
                        .fill(
                            LinearGradient(
                                colors: [SciTheme.amber, SciTheme.amberDeep],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: 28 * s, height: 10 * s)
                        .rotationEffect(.degrees(-28))
                        .offset(x: 42 * s, y: 6 * s)
                }
            }
        }
        .frame(width: size, height: size)
        .offset(y: floatOffset)
        .onAppear {
            withAnimation(.easeInOut(duration: 2.1).repeatForever(autoreverses: true)) {
                floatOffset = -5 * s
            }
            scheduleBlink()
        }
    }

    private func owlEye(s: CGFloat) -> some View {
        ZStack {
            Circle()
                .fill(Color.white)
                .frame(width: 25 * s, height: 25 * s)
            if blinkClosed {
                Capsule()
                    .fill(SciTheme.inkPrimary)
                    .frame(width: 14 * s, height: 3 * s)
            } else {
                Circle()
                    .fill(SciTheme.inkPrimary)
                    .frame(width: 13 * s, height: 13 * s)
                Circle()
                    .fill(Color.white)
                    .frame(width: 4.5 * s, height: 4.5 * s)
                    .offset(x: -3 * s, y: -3 * s)
            }
        }
    }

    private func scheduleBlink() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.4) {
            blinkClosed = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.14) {
                blinkClosed = false
                scheduleBlink()
            }
        }
    }
}
