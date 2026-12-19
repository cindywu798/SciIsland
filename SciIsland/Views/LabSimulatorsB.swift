import SwiftUI

// MARK: - 4. Solar System & Moon Phase Observatory
struct CosmosMoonLabView: View {
    @EnvironmentObject var store: AppStore
    @State private var subMode: Int = 0 // 0 = Solar System, 1 = Moon Phases
    @State private var selectedPlanet: PlanetFact = QuestionBank.planets[2] // Earth
    @State private var isOrbitPlaying: Bool = true
    @State private var moonAngleDeg: Double = 180 // 0 = New, 180 = Full
    @State private var inspectedCount: Int = 1

    var body: some View {
        VStack(spacing: 14) {
            Picker("", selection: $subMode) {
                Text(store.t("Solar System", "太阳系轨道")).tag(0)
                Text(store.t("Moon Phases 360°", "360° 月相仪")).tag(1)
            }
            .pickerStyle(.segmented)

            if subMode == 0 {
                solarSystemSection
            } else {
                moonPhaseSection
            }
        }
        .labCard()
    }

    private var solarSystemSection: some View {
        VStack(spacing: 12) {
            TimelineView(.animation(paused: !isOrbitPlaying)) { timeline in
                let t = timeline.date.timeIntervalSinceReferenceDate * 0.45
                Canvas { ctx, size in
                    let cx = Double(size.width) / 2.0
                    let cy = Double(size.height) / 2.0
                    let maxR = Double(min(size.width, size.height)) * 0.46

                    // Starfield dots
                    for s in 0..<24 {
                        let sx = Double((s * 73 + 17) % Int(max(1, size.width)))
                        let sy = Double((s * 47 + 29) % Int(max(1, size.height)))
                        ctx.fill(Path(ellipseIn: CGRect(x: sx, y: sy, width: 2, height: 2)), with: .color(.white.opacity(0.45)))
                    }

                    // Sun
                    let sunRect = CGRect(x: cx - 14, y: cy - 14, width: 28, height: 28)
                    ctx.fill(Path(ellipseIn: sunRect), with: .color(Color(hex: 0xFBBF24)))

                    for (idx, planet) in QuestionBank.planets.enumerated() {
                        let r = maxR * planet.orbitRadiusFraction
                        let orbitRect = CGRect(x: cx - r, y: cy - r, width: r * 2, height: r * 2)
                        let isSel = planet.id == selectedPlanet.id
                        ctx.stroke(
                            Path(ellipseIn: orbitRect),
                            with: .color(isSel ? Color(hex: planet.colorHex) : Color.white.opacity(0.18)),
                            lineWidth: isSel ? 1.8 : 0.8
                        )

                        let angle = t * planet.angularSpeed + Double(idx) * 0.85
                        let px = cx + cos(angle) * r
                        let py = cy + sin(angle) * r
                        let pr = planet.size * 0.55

                        if planet.hasRings {
                            let ringRect = CGRect(x: px - pr * 1.9, y: py - pr * 0.65, width: pr * 3.8, height: pr * 1.3)
                            ctx.stroke(Path(ellipseIn: ringRect), with: .color(Color(hex: 0xFDE68A).opacity(0.85)), lineWidth: 1.8)
                        }

                        let pRect = CGRect(x: px - pr, y: py - pr, width: pr * 2, height: pr * 2)
                        ctx.fill(Path(ellipseIn: pRect), with: .color(Color(hex: planet.colorHex)))
                    }
                }
                .frame(height: 220)
                .background(RoundedRectangle(cornerRadius: 20).fill(Color(hex: 0x0B1026)))
                .overlay(alignment: .topTrailing) {
                    Button(action: { isOrbitPlaying.toggle() }) {
                        Image(systemName: isOrbitPlaying ? "pause.circle.fill" : "play.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.88))
                            .padding(10)
                    }
                }
            }

            // Planet selector chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(QuestionBank.planets) { p in
                        let sel = p.id == selectedPlanet.id
                        Button(action: {
                            selectedPlanet = p
                            inspectedCount += 1
                            SoundManager.shared.playTap()
                            HapticsManager.shared.tap()
                        }) {
                            HStack(spacing: 5) {
                                Circle().fill(Color(hex: p.colorHex)).frame(width: 9, height: 9)
                                Text(store.t(p.name))
                                    .font(.system(size: 12, weight: .bold, design: .rounded))
                            }
                            .foregroundColor(sel ? .white : SciTheme.inkPrimary)
                            .padding(.horizontal, 11)
                            .padding(.vertical, 7)
                            .background(Capsule().fill(sel ? SciTheme.indigo : SciTheme.canvas))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            // Planet fact card
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(store.t(selectedPlanet.name))
                        .font(.system(size: 17, weight: .heavy, design: .rounded))
                        .foregroundColor(SciTheme.inkPrimary)
                    Spacer()
                    LabTagView(text: "\(selectedPlanet.distanceAU) · \(selectedPlanet.gravityRatio)", color: SciTheme.indigo)
                }
                Text(store.t(selectedPlanet.funFact))
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(SciTheme.inkSecondary)
            }
            .padding(12)
            .background(RoundedRectangle(cornerRadius: 15).fill(SciTheme.canvasSoft))

            Button(action: {
                store.completeLab(.cosmos)
            }) {
                Text(store.t("Log Astronomy Observation (+25 Coins)", "记录天文观测日志（领 +25 星币）"))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: SciTheme.indigo, shadow: SciTheme.indigoDeep))
        }
    }

    private var moonPhaseSection: some View {
        let phaseFraction = (1.0 - cos(moonAngleDeg * .pi / 180.0)) / 2.0
        return VStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(hex: 0x0B1026))
                    .frame(height: 175)

                VStack(spacing: 10) {
                    ZStack {
                        Circle()
                            .fill(Color(hex: 0x1E293B))
                            .frame(width: 96, height: 96)

                        Canvas { ctx, size in
                            let r = Double(min(size.width, size.height)) / 2.0
                            let cx = Double(size.width) / 2.0
                            let cy = Double(size.height) / 2.0
                            let rad = moonAngleDeg * .pi / 180.0
                            let isWaxing = moonAngleDeg <= 180
                            let litPath = Path { p in
                                p.addArc(
                                    center: CGPoint(x: cx, y: cy),
                                    radius: CGFloat(r),
                                    startAngle: .degrees(isWaxing ? -90 : 90),
                                    endAngle: .degrees(isWaxing ? 90 : 270),
                                    clockwise: false
                                )
                                let rx = r * abs(cos(rad))
                                let steps = 36
                                for i in 0...steps {
                                    let theta = (isWaxing ? 90.0 : 270.0) + Double(i) * (180.0 / Double(steps))
                                    let tr = theta * .pi / 180.0
                                    let signX: Double = (moonAngleDeg < 90 || moonAngleDeg > 270) ? (isWaxing ? 1.0 : -1.0) : (isWaxing ? -1.0 : 1.0)
                                    let x = cx + signX * rx * abs(cos(tr))
                                    let y = cy + r * sin(tr)
                                    p.addLine(to: CGPoint(x: x, y: y))
                                }
                                p.closeSubpath()
                            }
                            ctx.fill(litPath, with: .color(Color(hex: 0xFEF08A)))
                        }
                        .frame(width: 96, height: 96)
                    }

                    Text("\(store.t(moonPhaseName(moonAngleDeg))) · \(Int(phaseFraction * 100))% \(store.t("Lit", "亮面"))")
                        .font(.system(size: 14, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                }
            }

            VStack(spacing: 4) {
                Slider(value: $moonAngleDeg, in: 0...360, step: 5)
                    .tint(SciTheme.indigo)
                HStack {
                    Text(store.t("0° New", "0° 新月")).font(.caption2.bold())
                    Spacer()
                    Text(store.t("90° 1st Qtr", "90° 上弦")).font(.caption2.bold())
                    Spacer()
                    Text(store.t("180° Full", "180° 满月")).font(.caption2.bold())
                    Spacer()
                    Text(store.t("270° Last Qtr", "270° 下弦")).font(.caption2.bold())
                }
                .foregroundColor(SciTheme.inkSecondary)
            }

            Button(action: { store.completeLab(.cosmos) }) {
                Text(store.t("Save Lunar Phase Chart (+25 Coins)", "保存月相观察图（+25 星币）"))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: SciTheme.indigo, shadow: SciTheme.indigoDeep))
        }
    }

    private func moonPhaseName(_ deg: Double) -> LText {
        switch deg {
        case 0..<22, 338...360: return LText("New Moon", "新月（朔）")
        case 22..<68: return LText("Waxing Crescent", "蛾眉月")
        case 68..<112: return LText("First Quarter", "上弦月")
        case 112..<158: return LText("Waxing Gibbous", "盈凸月")
        case 158..<202: return LText("Full Moon", "满月（望）")
        case 202..<248: return LText("Waning Gibbous", "亏凸月")
        case 248..<292: return LText("Third Quarter", "下弦月")
        default: return LText("Waning Crescent", "残月")
        }
    }
}

// MARK: - 5. Prism Optics & RGB Additive Color Lab
struct PrismOpticsLabView: View {
    @EnvironmentObject var store: AppStore
    @State private var mode: Int = 0 // 0 = Prism, 1 = RGB Mixer
    @State private var incidentDeg: Double = 36
    @State private var redOn: Bool = true
    @State private var greenOn: Bool = true
    @State private var blueOn: Bool = true

    private let spectrumHex: [UInt] = [0xEF4444, 0xF97316, 0xFACC15, 0x22C55E, 0x06B6D4, 0x3B82F6, 0x8B5CF6]

    var body: some View {
        VStack(spacing: 14) {
            Picker("", selection: $mode) {
                Text(store.t("Glass Prism Dispersion", "三棱镜色散")).tag(0)
                Text(store.t("RGB Light Mixing", "光的三原色混合")).tag(1)
            }
            .pickerStyle(.segmented)

            if mode == 0 {
                prismSection
            } else {
                rgbSection
            }
        }
        .labCard()
    }

    private var prismSection: some View {
        VStack(spacing: 12) {
            Canvas { ctx, size in
                let cx = Double(size.width) * 0.45
                let cy = Double(size.height) * 0.56
                let prismPath = Path { p in
                    p.move(to: CGPoint(x: cx, y: cy - 58))
                    p.addLine(to: CGPoint(x: cx + 56, y: cy + 44))
                    p.addLine(to: CGPoint(x: cx - 56, y: cy + 44))
                    p.closeSubpath()
                }

                let entry = CGPoint(x: cx - 24, y: cy - 4)
                let startY = Double(entry.y) + (incidentDeg - 35.0) * 1.4
                let inRay = Path { p in
                    p.move(to: CGPoint(x: 10.0, y: startY))
                    p.addLine(to: entry)
                }
                ctx.stroke(inRay, with: .color(.white), lineWidth: 5)

                let exitX = cx + 22.0
                let exitY = cy + 4.0
                let spreadScale = 0.7 + (incidentDeg / 65.0) * 0.8
                for (i, hex) in spectrumHex.enumerated() {
                    let dy = (Double(i) - 3.0) * 11.5 * spreadScale
                    let ray = Path { p in
                        p.move(to: entry)
                        p.addLine(to: CGPoint(x: exitX, y: exitY + dy * 0.22))
                        p.addLine(to: CGPoint(x: Double(size.width) - 10.0, y: exitY + dy + (incidentDeg - 35.0) * 0.35))
                    }
                    ctx.stroke(ray, with: .color(Color(hex: hex)), lineWidth: 3.5)
                }

                ctx.fill(prismPath, with: .color(Color(hex: 0x38BDF8).opacity(0.24)))
                ctx.stroke(prismPath, with: .color(Color(hex: 0x7DD3FC)), lineWidth: 2)
            }
            .frame(height: 190)
            .background(RoundedRectangle(cornerRadius: 20).fill(Color(hex: 0x0F172A)))

            VStack(spacing: 4) {
                HStack {
                    Text(store.t("Incident Ray Angle", "入射光角度"))
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                    Spacer()
                    Text("\(Int(incidentDeg))°")
                        .font(.system(size: 15, weight: .heavy, design: .monospaced))
                        .foregroundColor(SciTheme.coral)
                }
                Slider(value: $incidentDeg, in: 15...65, step: 1)
                    .tint(SciTheme.coral)
            }

            Button(action: { store.completeLab(.optics) }) {
                Text(store.t("Capture Rainbow Spectrum (+25 Coins)", "捕获彩虹光谱发现（+25 星币）"))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: Color(hex: 0xEC4899), shadow: Color(hex: 0xBE185D)))
        }
    }

    private var rgbSection: some View {
        let mixResult: LText = {
            switch (redOn, greenOn, blueOn) {
            case (true, true, true): return LText("White Light (R+G+B)", "白光（红+绿+蓝）")
            case (true, true, false): return LText("Yellow Light (R+G)", "黄光（红+绿）")
            case (true, false, true): return LText("Magenta Light (R+B)", "品红光（红+蓝）")
            case (false, true, true): return LText("Cyan Light (G+B)", "青光（绿+蓝）")
            case (true, false, false): return LText("Pure Red", "纯红光")
            case (false, true, false): return LText("Pure Green", "纯绿光")
            case (false, false, true): return LText("Pure Blue", "纯蓝光")
            default: return LText("Darkness (Lights Off)", "全暗（所有光源已关）")
            }
        }()

        return VStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.black)
                    .frame(height: 185)

                ZStack {
                    if redOn {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 96, height: 96)
                            .offset(x: 0, y: -22)
                            .blendMode(.screen)
                    }
                    if greenOn {
                        Circle()
                            .fill(Color.green)
                            .frame(width: 96, height: 96)
                            .offset(x: -24, y: 18)
                            .blendMode(.screen)
                    }
                    if blueOn {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 96, height: 96)
                            .offset(x: 24, y: 18)
                            .blendMode(.screen)
                    }
                }
                .compositingGroup()
            }
            .overlay(alignment: .bottom) {
                Text(store.t(mixResult))
                    .font(.system(size: 13, weight: .heavy, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.bottom, 10)
            }

            HStack(spacing: 10) {
                rgbToggle("R", isOn: $redOn, color: .red)
                rgbToggle("G", isOn: $greenOn, color: .green)
                rgbToggle("B", isOn: $blueOn, color: .blue)
            }

            Button(action: { store.completeLab(.optics) }) {
                Text(store.t("Log Optics Discovery (+25 Coins)", "记录光学实验成果（+25 星币）"))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: Color(hex: 0xEC4899), shadow: Color(hex: 0xBE185D)))
        }
    }

    private func rgbToggle(_ label: String, isOn: Binding<Bool>, color: Color) -> some View {
        Button(action: {
            isOn.wrappedValue.toggle()
            SoundManager.shared.playTap()
            HapticsManager.shared.tap()
        }) {
            Text("\(label) · \(isOn.wrappedValue ? "ON" : "OFF")")
                .font(.system(size: 14, weight: .heavy, design: .rounded))
                .foregroundColor(isOn.wrappedValue ? .white : SciTheme.inkSecondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(
                    RoundedRectangle(cornerRadius: 13)
                        .fill(isOn.wrappedValue ? color : SciTheme.canvas)
                        .overlay(RoundedRectangle(cornerRadius: 13).stroke(isOn.wrappedValue ? Color.clear : SciTheme.border, lineWidth: 1.2))
                )
        }
        .buttonStyle(.plain)
    }
}
