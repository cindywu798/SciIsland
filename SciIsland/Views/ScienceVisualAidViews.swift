import SwiftUI

/// Pure-SwiftUI visual science diagrams rendered inside quizzes and daily wonders.
struct ScienceVisualAidView: View {
    let kind: VisualAidKind
    let param: Int
    let lang: AppLanguage

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(hex: 0xF0FDFA))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(SciTheme.teal.opacity(0.24), lineWidth: 1.2)
                )

            diagramContent
                .padding(12)
        }
        .frame(height: 118)
    }

    @ViewBuilder
    private var diagramContent: some View {
        switch kind {
        case .seedSprout:
            seedDiagram
        case .magnetPoles:
            magnetDiagram
        case .statesOfMatter:
            statesDiagram
        case .waterCycle:
            waterCycleDiagram
        case .leverBalance:
            leverDiagram
        case .electricCircuit:
            circuitDiagram
        case .prismLight:
            prismDiagram
        case .foodChain:
            foodChainDiagram
        case .photosynthesis:
            photosynthesisDiagram
        case .earthLayers:
            earthLayersDiagram
        case .moonPhases:
            moonPhaseDiagram
        case .solarOrbit:
            solarOrbitDiagram
        case .soundWave:
            soundWaveDiagram
        case .phScale:
            phScaleDiagram
        }
    }

    private var seedDiagram: some View {
        HStack(spacing: 18) {
            VStack(spacing: 4) {
                Image(systemName: "drop.fill").foregroundColor(SciTheme.sky)
                Text(lang == .zhHans ? "水分" : "Water").font(.caption2.bold())
            }
            VStack(spacing: 2) {
                Image(systemName: "leaf.fill")
                    .font(.system(size: 32))
                    .foregroundColor(SciTheme.emerald)
                Rectangle().fill(SciTheme.emeraldDeep).frame(width: 4, height: 18)
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color(hex: 0x92400E).opacity(0.75))
                    .frame(width: 84, height: 14)
            }
            VStack(spacing: 4) {
                Image(systemName: "sun.max.fill").foregroundColor(SciTheme.amber)
                Text(lang == .zhHans ? "阳光" : "Sun").font(.caption2.bold())
            }
        }
    }

    private var magnetDiagram: some View {
        HStack(spacing: param == 1 ? 16 : 6) {
            magnetBar(left: "S", leftColor: SciTheme.sky, right: "N", rightColor: SciTheme.coral)
            Image(systemName: param == 1 ? "arrow.left.and.right" : "arrow.right.and.line.vertical.and.arrow.left")
                .font(.title3.bold())
                .foregroundColor(param == 1 ? SciTheme.coral : SciTheme.emerald)
            if param == 1 {
                magnetBar(left: "N", leftColor: SciTheme.coral, right: "S", rightColor: SciTheme.sky)
            } else {
                magnetBar(left: "S", leftColor: SciTheme.sky, right: "N", rightColor: SciTheme.coral)
            }
        }
    }

    private func magnetBar(left: String, leftColor: Color, right: String, rightColor: Color) -> some View {
        HStack(spacing: 0) {
            Text(left).font(.caption.bold()).foregroundColor(.white)
                .frame(width: 40, height: 30).background(leftColor)
            Text(right).font(.caption.bold()).foregroundColor(.white)
                .frame(width: 40, height: 30).background(rightColor)
        }
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private var statesDiagram: some View {
        HStack(spacing: 14) {
            stateBox(title: lang == .zhHans ? "固态" : "Solid", color: SciTheme.sky, highlight: param == 0, rows: 3)
            Image(systemName: "arrow.right").foregroundColor(SciTheme.inkSecondary)
            stateBox(title: lang == .zhHans ? "液态" : "Liquid", color: SciTheme.teal, highlight: param == 1, rows: 2)
            Image(systemName: "arrow.right").foregroundColor(SciTheme.inkSecondary)
            stateBox(title: lang == .zhHans ? "气态" : "Gas", color: SciTheme.amber, highlight: param == 2, rows: 1)
        }
    }

    private func stateBox(title: String, color: Color, highlight: Bool, rows: Int) -> some View {
        VStack(spacing: 4) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(color.opacity(highlight ? 0.22 : 0.08))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(color, lineWidth: highlight ? 2 : 1))
                    .frame(width: 64, height: 54)
                VStack(spacing: rows == 3 ? 4 : 9) {
                    ForEach(0..<rows, id: \.self) { _ in
                        HStack(spacing: rows == 3 ? 4 : 10) {
                            ForEach(0..<3, id: \.self) { _ in
                                Circle().fill(color).frame(width: 8, height: 8)
                            }
                        }
                    }
                }
            }
            Text(title).font(.caption2.bold()).foregroundColor(SciTheme.inkPrimary)
        }
    }

    private var waterCycleDiagram: some View {
        HStack(spacing: 14) {
            VStack(spacing: 4) {
                Image(systemName: "water.waves").font(.title2).foregroundColor(SciTheme.sky)
                Image(systemName: "arrow.up").font(.caption.bold()).foregroundColor(SciTheme.amber)
                Text(lang == .zhHans ? "蒸发" : "Evaporate").font(.caption2.bold())
            }
            VStack(spacing: 4) {
                Image(systemName: "cloud.fill").font(.title).foregroundColor(SciTheme.indigo)
                Text(lang == .zhHans ? "凝结成云" : "Condense").font(.caption2.bold())
            }
            VStack(spacing: 4) {
                Image(systemName: "cloud.rain.fill").font(.title2).foregroundColor(SciTheme.teal)
                Text(lang == .zhHans ? "降水" : "Rain/Snow").font(.caption2.bold())
            }
        }
    }

    private var leverDiagram: some View {
        VStack(spacing: 4) {
            ZStack {
                Capsule()
                    .fill(SciTheme.amberDeep)
                    .frame(width: 190, height: 8)
                    .rotationEffect(.degrees(param == 1 ? -6 : (param == 2 ? 6 : 0)))
                HStack(spacing: 112) {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(SciTheme.teal)
                        .frame(width: 28, height: 24)
                        .overlay(Text("2kg").font(.system(size: 10, weight: .bold)).foregroundColor(.white))
                    RoundedRectangle(cornerRadius: 6)
                        .fill(SciTheme.indigo)
                        .frame(width: 28, height: 24)
                        .overlay(Text("3kg").font(.system(size: 10, weight: .bold)).foregroundColor(.white))
                }
                .offset(y: -16)
            }
            Image(systemName: "triangle.fill")
                .font(.title2)
                .foregroundColor(SciTheme.amber)
        }
    }

    private var circuitDiagram: some View {
        HStack(spacing: 18) {
            VStack(spacing: 3) {
                Image(systemName: "battery.100.bolt").font(.title2).foregroundColor(SciTheme.emerald)
                Text("3.0V").font(.caption2.bold())
            }
            Rectangle().fill(SciTheme.amber).frame(width: 48, height: 4)
            VStack(spacing: 3) {
                Image(systemName: "lightbulb.fill")
                    .font(.title)
                    .foregroundColor(param == 0 ? .gray : SciTheme.gold)
                Text(lang == .zhHans ? "闭合回路" : "Closed Loop").font(.caption2.bold())
            }
            Rectangle().fill(SciTheme.amber).frame(width: 48, height: 4)
            Image(systemName: "switch.2").font(.title3).foregroundColor(SciTheme.teal)
        }
    }

    private var prismDiagram: some View {
        HStack(spacing: 10) {
            Rectangle().fill(Color.white).overlay(Rectangle().stroke(SciTheme.inkSecondary, lineWidth: 1))
                .frame(width: 46, height: 7)
            Image(systemName: "triangle.fill")
                .font(.system(size: 46))
                .foregroundColor(SciTheme.sky.opacity(0.45))
                .overlay(Image(systemName: "triangle").font(.system(size: 46)).foregroundColor(SciTheme.skyDeep))
            VStack(spacing: 3) {
                ForEach([0xEF4444, 0xF59E0B, 0x10B981, 0x0EA5E9, 0x6366F1], id: \.self) { hex in
                    Capsule().fill(Color(hex: UInt(hex))).frame(width: 60, height: 5)
                }
            }
        }
    }

    private var foodChainDiagram: some View {
        HStack(spacing: 10) {
            chainNode("🌿", lang == .zhHans ? "生产者" : "Producer")
            Image(systemName: "arrow.right").foregroundColor(SciTheme.emerald)
            chainNode("🐇", lang == .zhHans ? "食草" : "Herbivore")
            Image(systemName: "arrow.right").foregroundColor(SciTheme.emerald)
            chainNode("🦊", lang == .zhHans ? "食肉" : "Carnivore")
        }
    }

    private func chainNode(_ emoji: String, _ title: String) -> some View {
        VStack(spacing: 3) {
            Text(emoji).font(.title2)
            Text(title).font(.caption2.bold()).foregroundColor(SciTheme.inkPrimary)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(RoundedRectangle(cornerRadius: 12).fill(Color.white))
    }

    private var photosynthesisDiagram: some View {
        HStack(spacing: 14) {
            VStack(alignment: .trailing, spacing: 4) {
                Text("☀️ + CO₂ + H₂O").font(.caption.bold()).foregroundColor(SciTheme.amberDeep)
                Text(lang == .zhHans ? "输入能量与原料" : "Inputs").font(.caption2).foregroundColor(SciTheme.inkSecondary)
            }
            Image(systemName: "leaf.circle.fill").font(.system(size: 42)).foregroundColor(SciTheme.emerald)
            VStack(alignment: .leading, spacing: 4) {
                Text("O₂ + 🍬").font(.caption.bold()).foregroundColor(SciTheme.tealDeep)
                Text(lang == .zhHans ? "氧气与养分" : "Oxygen + Sugar").font(.caption2).foregroundColor(SciTheme.inkSecondary)
            }
        }
    }

    private var earthLayersDiagram: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle().fill(SciTheme.sky).frame(width: 78, height: 78)
                Circle().fill(Color(hex: 0xD97706)).frame(width: 62, height: 62)
                Circle().fill(Color(hex: 0xF97316)).frame(width: 40, height: 40)
                Circle().fill(SciTheme.gold).frame(width: 20, height: 20)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(lang == .zhHans ? "• 地壳 (Crust)" : "• Crust").font(.caption2.bold()).foregroundColor(SciTheme.skyDeep)
                Text(lang == .zhHans ? "• 地幔 (Mantle)" : "• Mantle").font(.caption2.bold()).foregroundColor(SciTheme.amberDeep)
                Text(lang == .zhHans ? "• 地核 (Core)" : "• Core").font(.caption2.bold()).foregroundColor(SciTheme.coralDeep)
            }
        }
    }

    private var moonPhaseDiagram: some View {
        HStack(spacing: 16) {
            Image(systemName: "sun.max.fill").font(.title).foregroundColor(SciTheme.amber)
            Image(systemName: "arrow.right").foregroundColor(SciTheme.amber)
            ZStack {
                Circle().fill(Color(hex: 0x1E293B)).frame(width: 48, height: 48)
                Circle().fill(Color(hex: 0xFEF08A))
                    .frame(width: 48, height: 48)
                    .mask(
                        Rectangle()
                            .frame(width: param == 0 ? 12 : 48, height: 48)
                            .offset(x: param == 0 ? -18 : 0)
                    )
            }
            Image(systemName: "globe.asia.australia.fill").font(.title).foregroundColor(SciTheme.sky)
        }
    }

    private var solarOrbitDiagram: some View {
        ZStack {
            Circle().stroke(SciTheme.indigo.opacity(0.25), style: StrokeStyle(lineWidth: 1.2, dash: [4, 4])).frame(width: 82, height: 82)
            Circle().stroke(SciTheme.indigo.opacity(0.2), style: StrokeStyle(lineWidth: 1.2, dash: [4, 4])).frame(width: 52, height: 52)
            Circle().fill(SciTheme.gold).frame(width: 22, height: 22)
            Circle().fill(SciTheme.sky).frame(width: 10, height: 10).offset(x: 26, y: 0)
            Circle().fill(SciTheme.amberDeep).frame(width: 14, height: 14).offset(x: -36, y: -18)
        }
    }

    private var soundWaveDiagram: some View {
        HStack(spacing: 5) {
            Image(systemName: "speaker.wave.3.fill").font(.title2).foregroundColor(SciTheme.indigo)
            ForEach(0..<10, id: \.self) { idx in
                let h: CGFloat = param == 2
                    ? (idx % 2 == 0 ? 44 : 16)
                    : (idx % 3 == 0 ? 38 : 18)
                Capsule()
                    .fill(SciTheme.teal)
                    .frame(width: 6, height: h)
            }
        }
    }

    private var phScaleDiagram: some View {
        VStack(spacing: 8) {
            HStack(spacing: 3) {
                ForEach([0xEF4444, 0xF97316, 0xF59E0B, 0x84CC16, 0x10B981, 0x0EA5E9, 0x6366F1], id: \.self) { hex in
                    RoundedRectangle(cornerRadius: 4).fill(Color(hex: UInt(hex))).frame(height: 18)
                }
            }
            HStack {
                Text(lang == .zhHans ? "pH 0 强酸" : "pH 0 Acid").font(.caption2.bold()).foregroundColor(SciTheme.coral)
                Spacer()
                Text(lang == .zhHans ? "pH 7 中性" : "pH 7 Neutral").font(.caption2.bold()).foregroundColor(SciTheme.emeraldDeep)
                Spacer()
                Text(lang == .zhHans ? "pH 14 强碱" : "pH 14 Base").font(.caption2.bold()).foregroundColor(SciTheme.indigo)
            }
        }
    }
}
