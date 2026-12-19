import SwiftUI

// MARK: - 1. Electric Circuit Sandbox
struct CircuitSandboxView: View {
    @EnvironmentObject var store: AppStore
    @State private var batteryCount: Int = 2
    @State private var switchClosed: Bool = true
    @State private var material: CircuitMaterial = .copperWire

    private var voltage: Double { Double(batteryCount) * 1.5 }
    private var isFlowing: Bool { switchClosed && material.isConductor }
    private var brightness: Double {
        guard isFlowing else { return 0.0 }
        return min(1.0, (voltage / 3.0) * material.conductance)
    }
    private var currentAmps: Double {
        guard isFlowing else { return 0.0 }
        return (voltage / 3.0) * material.conductance * 0.60
    }
    private var challengePassed: Bool {
        switchClosed && batteryCount == 2 && material.conductance >= 0.85
    }

    var body: some View {
        VStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    LabTagView(text: store.t("Lab #1 · Electricity", "实验 1 · 电学电路"), color: SciTheme.amberDeep)
                    Spacer()
                    Text(String(format: "%.1fV · %.2fA", isFlowing ? voltage : 0.0, currentAmps))
                        .font(.system(size: 13, weight: .heavy, design: .monospaced))
                        .foregroundColor(isFlowing ? SciTheme.tealDeep : SciTheme.inkSecondary)
                }
                Text(store.t("Test Conductors & Voltage", "导体检测与串联电压实验"))
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // Live animated circuit canvas
            TimelineView(.animation) { timeline in
                let phase = timeline.date.timeIntervalSinceReferenceDate * (0.45 + brightness * 0.9)
                Canvas { ctx, size in
                    let rect = CGRect(x: 34, y: 34, width: size.width - 68, height: size.height - 68)
                    let wirePath = Path(roundedRect: rect, cornerRadius: 24)
                    ctx.stroke(
                        wirePath,
                        with: .color(isFlowing ? Color(hex: 0xF59E0B) : Color(hex: 0x94A3B8)),
                        lineWidth: 5
                    )

                    // Animated electron dots moving along circuit loop
                    if isFlowing {
                        let dotCount = 12
                        for i in 0..<dotCount {
                            let t = (Double(i) / Double(dotCount) + phase).truncatingRemainder(dividingBy: 1.0)
                            let pt = pointAlongRect(rect, progress: t)
                            let dot = CGRect(x: pt.x - 4.5, y: pt.y - 4.5, width: 9, height: 9)
                            ctx.fill(Path(ellipseIn: dot), with: .color(Color(hex: 0x0EA5E9)))
                        }
                    }

                    // Bulb glow at top center
                    let bulbCenter = CGPoint(x: size.width / 2, y: 34)
                    if brightness > 0.05 {
                        let glowR = CGFloat(26.0 + brightness * 24.0)
                        let glowRect = CGRect(x: bulbCenter.x - glowR, y: bulbCenter.y - glowR, width: glowR * 2, height: glowR * 2)
                        ctx.fill(Path(ellipseIn: glowRect), with: .color(Color(hex: 0xFBBF24).opacity(0.28 + brightness * 0.35)))
                    }
                    let bulbRect = CGRect(x: bulbCenter.x - 16, y: bulbCenter.y - 16, width: 32, height: 32)
                    ctx.fill(Path(ellipseIn: bulbRect), with: .color(brightness > 0.05 ? Color(hex: 0xFEF08A) : Color.white))
                    ctx.stroke(Path(ellipseIn: bulbRect), with: .color(Color(hex: 0xB45309)), lineWidth: 2.5)

                    // Material test bar at bottom center
                    let matRect = CGRect(x: size.width / 2 - 42, y: rect.maxY - 11, width: 84, height: 22)
                    ctx.fill(Path(roundedRect: matRect, cornerRadius: 7), with: .color(Color(hex: material.badgeColorHex)))
                }
                .frame(height: 185)
                .background(RoundedRectangle(cornerRadius: 20).fill(Color(hex: 0x0F172A)))
                .overlay(alignment: .bottom) {
                    Text(store.t(material.name))
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.bottom, 8)
                }
            }

            // Live status explanation
            HStack(spacing: 8) {
                Image(systemName: isFlowing ? "lightbulb.fill" : "lightbulb.slash")
                    .foregroundColor(isFlowing ? SciTheme.amber : SciTheme.coral)
                Text(circuitStatusText)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
                Spacer()
            }
            .padding(11)
            .background(RoundedRectangle(cornerRadius: 14).fill(SciTheme.canvasSoft))

            // Controls: Batteries & Switch
            HStack(spacing: 10) {
                Button(action: {
                    batteryCount = batteryCount == 1 ? 2 : 1
                    SoundManager.shared.playSpark()
                    HapticsManager.shared.tap()
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "battery.100.bolt")
                        Text(batteryCount == 2 ? store.t("2 Batteries (3.0V)", "2 节电池 (3.0V)") : store.t("1 Battery (1.5V)", "1 节电池 (1.5V)"))
                    }
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(RoundedRectangle(cornerRadius: 13).fill(SciTheme.emerald))
                }
                .buttonStyle(.plain)

                Button(action: {
                    switchClosed.toggle()
                    SoundManager.shared.playTap()
                    HapticsManager.shared.impact()
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: switchClosed ? "power.circle.fill" : "power.circle")
                        Text(switchClosed ? store.t("Switch: ON", "开关：闭合") : store.t("Switch: OFF", "开关：断开"))
                    }
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(RoundedRectangle(cornerRadius: 13).fill(switchClosed ? SciTheme.teal : SciTheme.coral))
                }
                .buttonStyle(.plain)
            }

            // Test gap materials
            VStack(alignment: .leading, spacing: 8) {
                Text(store.t("Swap Material in Test Gap:", "点击更换检测夹中的测试材料："))
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(SciTheme.inkSecondary)

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                    ForEach(CircuitMaterial.allCases) { item in
                        let selected = item == material
                        Button(action: {
                            material = item
                            SoundManager.shared.playTap()
                            HapticsManager.shared.tap()
                        }) {
                            Text(store.t(item.name))
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(selected ? .white : SciTheme.inkPrimary)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 9)
                                .padding(.horizontal, 6)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(selected ? Color(hex: item.badgeColorHex) : SciTheme.canvas)
                                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(selected ? Color.clear : SciTheme.border, lineWidth: 1))
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            // Guided discovery goal
            Button(action: {
                if challengePassed {
                    store.completeLab(.circuit)
                } else {
                    store.showToast(store.t("Goal: Use 2 batteries + Switch ON + a strong metal conductor!", "实验目标：接上 2 节电池 + 闭合开关 + 选一种良导体金属！"))
                    HapticsManager.shared.error()
                }
            }) {
                HStack {
                    Image(systemName: challengePassed ? "checkmark.seal.fill" : "flask.fill")
                    Text(challengePassed ? store.t("Claim Circuit Discovery (+25 Coins)", "记录实验成果（领 +25 星币）") : store.t("Goal: Light Bulb at Max Power (3.0V Metal)", "目标：用 3.0V 与金属导体让灯泡最亮"))
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: challengePassed ? SciTheme.emerald : SciTheme.amber, shadow: challengePassed ? SciTheme.emeraldDeep : SciTheme.amberDeep))
        }
        .labCard()
    }

    private var circuitStatusText: String {
        if !switchClosed {
            return store.t("Open circuit! Flip the switch ON so electrons can loop around.", "电路已断开！请合上开关形成完整闭合回路。")
        }
        if !material.isConductor {
            return store.t("\(material.name.en) is an insulator — it blocks electric current!", "「\(material.name.zh)」是绝缘体，自由电子无法通过！")
        }
        if material.conductance < 0.7 {
            return store.t("\(material.name.en) conducts electricity with higher resistance (dimmer glow).", "「\(material.name.zh)」可以导电但电阻偏大，灯泡亮度较柔和。")
        }
        return store.t("Strong conductor! Electrons race smoothly at \(String(format: "%.1fV", voltage)).", "优良金属导体！电流在 \(String(format: "%.1fV", voltage)) 下畅通无阻，灯泡璀璨发亮！")
    }

    private func pointAlongRect(_ r: CGRect, progress: Double) -> CGPoint {
        let p = progress.truncatingRemainder(dividingBy: 1.0)
        let seg = CGFloat(p * 4.0)
        if seg < 1.0 {
            return CGPoint(x: r.minX + r.width * seg, y: r.minY)
        } else if seg < 2.0 {
            return CGPoint(x: r.maxX, y: r.minY + r.height * (seg - 1.0))
        } else if seg < 3.0 {
            return CGPoint(x: r.maxX - r.width * (seg - 2.0), y: r.maxY)
        } else {
            return CGPoint(x: r.minX, y: r.maxY - r.height * (seg - 3.0))
        }
    }
}

// MARK: - 2. States of Matter & pH Beaker Lab
struct MatterPhLabView: View {
    @EnvironmentObject var store: AppStore
    @State private var mode: Int = 0 // 0 = States of Matter, 1 = pH Beaker
    @State private var temperatureC: Double = 24
    @State private var selectedSubstance: PhSubstance = QuestionBank.phSubstances[3]
    @State private var testedPhIDs: Set<String> = ["water"]

    private var matterStateLabel: LText {
        if temperatureC <= 0 { return LText("SOLID · Ice Crystal", "固态 · 冰晶格") }
        if temperatureC < 100 { return LText("LIQUID · Flowing Water", "液态 · 流动水") }
        return LText("GAS · High-Speed Steam", "气态 · 高速水蒸气")
    }

    private var matterColor: Color {
        if temperatureC <= 0 { return SciTheme.sky }
        if temperatureC < 100 { return SciTheme.teal }
        return SciTheme.coral
    }

    var body: some View {
        VStack(spacing: 14) {
            Picker("", selection: $mode) {
                Text(store.t("H₂O Molecular States", "水分子三态模拟")).tag(0)
                Text(store.t("pH Indicator Beaker", "酸碱 pH 烧杯")).tag(1)
            }
            .pickerStyle(.segmented)

            if mode == 0 {
                statesOfMatterSection
            } else {
                phBeakerSection
            }
        }
        .labCard()
    }

    private var statesOfMatterSection: some View {
        VStack(spacing: 12) {
            HStack {
                LabTagView(text: store.t(matterStateLabel), color: matterColor)
                Spacer()
                Text("\(Int(temperatureC))°C")
                    .font(.system(size: 20, weight: .heavy, design: .monospaced))
                    .foregroundColor(matterColor)
            }

            TimelineView(.animation) { timeline in
                let t = timeline.date.timeIntervalSinceReferenceDate
                Canvas { ctx, size in
                    let w = Double(size.width)
                    let h = Double(size.height)
                    let count = 18
                    for i in 0..<count {
                        let col = i % 6
                        let row = i / 6
                        let px: Double
                        let py: Double
                        if temperatureC <= 0 {
                            let bx = w * 0.22 + Double(col) * (w * 0.11)
                            let by = h * 0.44 + Double(row) * 26.0
                            px = bx + sin(t * 7.0 + Double(i)) * 1.4
                            py = by + cos(t * 6.0 + Double(i)) * 1.4
                        } else if temperatureC < 100 {
                            let speed = 1.6 + (temperatureC / 100.0) * 1.8
                            let bx = w * 0.14 + Double(col) * (w * 0.145) + sin(t * speed + Double(i) * 0.9) * 16.0
                            let by = h * 0.52 + Double(row) * 22.0 + cos(t * speed * 1.1 + Double(i)) * 9.0
                            px = min(max(18.0, bx), w - 18.0)
                            py = min(max(40.0, by), h - 16.0)
                        } else {
                            let speed = 3.2 + (temperatureC - 100.0) * 0.04
                            let xNorm = abs(sin(t * speed * 0.35 + Double(i) * 1.37))
                            let yNorm = abs(cos(t * speed * 0.42 + Double(i) * 2.13))
                            px = 16.0 + xNorm * (w - 32.0)
                            py = 16.0 + yNorm * (h - 32.0)
                        }
                        let r: Double = temperatureC >= 100 ? 7.5 : 9.5
                        let circle = CGRect(x: px - r, y: py - r, width: r * 2, height: r * 2)
                        ctx.fill(Path(ellipseIn: circle), with: .color(matterColor))
                        let shine = CGRect(x: px - r * 0.45, y: py - r * 0.45, width: r * 0.5, height: r * 0.5)
                        ctx.fill(Path(ellipseIn: shine), with: .color(.white.opacity(0.65)))
                    }
                }
                .frame(height: 170)
                .background(RoundedRectangle(cornerRadius: 18).fill(matterColor.opacity(0.10)))
                .overlay(RoundedRectangle(cornerRadius: 18).stroke(matterColor.opacity(0.4), lineWidth: 1.5))
            }

            VStack(spacing: 4) {
                Slider(value: $temperatureC, in: -40...150, step: 1)
                    .tint(matterColor)
                HStack {
                    Text("-40°C").font(.caption2.bold()).foregroundColor(SciTheme.sky)
                    Spacer()
                    Text("0°C \(store.t("Freeze", "冰点"))").font(.caption2.bold()).foregroundColor(SciTheme.inkSecondary)
                    Spacer()
                    Text("100°C \(store.t("Boil", "沸点"))").font(.caption2.bold()).foregroundColor(SciTheme.coral)
                    Spacer()
                    Text("150°C").font(.caption2.bold()).foregroundColor(SciTheme.coralDeep)
                }
            }

            Button(action: {
                if temperatureC >= 105 {
                    store.completeLab(.matterPh)
                } else {
                    store.showToast(store.t("Heat water past 105°C to boil it into steam!", "把温度拉升到 105°C 以上观察水沸腾成气态分子！"))
                    HapticsManager.shared.tap()
                }
            }) {
                Text(temperatureC >= 105 ? store.t("Record Boiling Discovery (+25 Coins)", "记录汽化发现（领 +25 星币）") : store.t("Challenge: Heat Water Into Steam (>105°C)", "挑战：加热到 105°C 以上让水沸腾！"))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: temperatureC >= 105 ? SciTheme.emerald : SciTheme.teal, shadow: temperatureC >= 105 ? SciTheme.emeraldDeep : SciTheme.tealDeep))
        }
    }

    private var phBeakerSection: some View {
        let col = Color(hex: selectedSubstance.colorHex)
        return VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(store.t(selectedSubstance.name))
                        .font(.system(size: 18, weight: .heavy, design: .rounded))
                        .foregroundColor(SciTheme.inkPrimary)
                    Text(phCategoryLabel(selectedSubstance.ph))
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(col)
                }
                Spacer()
                Text(String(format: "pH %.1f", selectedSubstance.ph))
                    .font(.system(size: 22, weight: .heavy, design: .monospaced))
                    .foregroundColor(col)
            }

            // Animated bubbling pH beaker
            TimelineView(.animation) { timeline in
                let t = timeline.date.timeIntervalSinceReferenceDate
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(col.opacity(0.10))
                        .frame(height: 150)

                    ZStack(alignment: .bottom) {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(col.opacity(0.75))
                            .frame(width: 112, height: 84)
                            .animation(.easeInOut(duration: 0.4), value: selectedSubstance.id)

                        Canvas { ctx, size in
                            for i in 0..<8 {
                                let y = size.height - ((t * 36 + Double(i) * 19).truncatingRemainder(dividingBy: Double(size.height)))
                                let x = 16 + Double((i * 23) % 80)
                                let b = CGRect(x: x, y: y, width: 7, height: 7)
                                ctx.fill(Path(ellipseIn: b), with: .color(.white.opacity(0.55)))
                            }
                        }
                        .frame(width: 112, height: 84)

                        RoundedRectangle(cornerRadius: 18)
                            .stroke(SciTheme.inkPrimary.opacity(0.6), lineWidth: 3)
                            .frame(width: 116, height: 112)
                    }
                }
            }

            Text(store.t(selectedSubstance.note))
                .font(.system(size: 13, weight: .medium, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                ForEach(QuestionBank.phSubstances) { sub in
                    let isSel = sub.id == selectedSubstance.id
                    Button(action: {
                        selectedSubstance = sub
                        testedPhIDs.insert(sub.id)
                        SoundManager.shared.playBubble()
                        HapticsManager.shared.tap()
                    }) {
                        Text(store.t(sub.name))
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundColor(isSel ? .white : SciTheme.inkPrimary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 9)
                            .background(
                                RoundedRectangle(cornerRadius: 11)
                                    .fill(isSel ? Color(hex: sub.colorHex) : SciTheme.canvas)
                                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(isSel ? Color.clear : SciTheme.border, lineWidth: 1))
                            )
                    }
                    .buttonStyle(.plain)
                }
            }

            Button(action: {
                if testedPhIDs.count >= 3 {
                    store.completeLab(.matterPh)
                } else {
                    store.showToast(store.t("Test at least 3 different liquids to record your pH log!", "请至少滴入测试 3 种不同的溶液再提交记录！"))
                }
            }) {
                Text(testedPhIDs.count >= 3 ? store.t("Save pH Lab Report (+25 Coins)", "提交酸碱实验报告（+25 星币）") : store.t("Tested \(testedPhIDs.count)/3 Liquids", "已测试 \(testedPhIDs.count)/3 种液体"))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: testedPhIDs.count >= 3 ? SciTheme.emerald : SciTheme.teal, shadow: testedPhIDs.count >= 3 ? SciTheme.emeraldDeep : SciTheme.tealDeep))
        }
    }

    private func phCategoryLabel(_ ph: Double) -> String {
        if ph < 6.7 { return store.t("Acidic Solution", "酸性溶液") }
        if ph > 7.3 { return store.t("Alkaline / Basic", "碱性溶液") }
        return store.t("Neutral Solution", "中性溶液")
    }
}

// MARK: - 3. Lever & Torque Balance Lab
struct LeverBalanceLabView: View {
    @EnvironmentObject var store: AppStore
    @State private var leftMass: Int = 4
    @State private var leftDistance: Int = 3
    @State private var rightMass: Int = 3
    @State private var rightDistance: Int = 2

    private var leftTorque: Int { leftMass * leftDistance }
    private var rightTorque: Int { rightMass * rightDistance }
    private var isBalanced: Bool { leftTorque == rightTorque }

    private var tiltAngle: Double {
        let diff = Double(rightTorque - leftTorque)
        return max(-18.0, min(18.0, diff * 1.4))
    }

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    LabTagView(text: store.t("Lab #3 · Torque Physics", "实验 3 · 杠杆力矩"), color: SciTheme.emeraldDeep)
                    Text(store.t("Balance the Seesaw Lever", "调节质量与力臂让杠杆水平平衡"))
                        .font(.system(size: 17, weight: .heavy, design: .rounded))
                        .foregroundColor(SciTheme.inkPrimary)
                }
                Spacer()
            }

            // Formula pill
            HStack(spacing: 12) {
                Text("\(leftMass)kg × \(leftDistance)m = \(leftTorque)")
                    .font(.system(size: 14, weight: .heavy, design: .monospaced))
                    .foregroundColor(SciTheme.tealDeep)
                Text(isBalanced ? "=" : (leftTorque > rightTorque ? ">" : "<"))
                    .font(.system(size: 18, weight: .heavy))
                    .foregroundColor(isBalanced ? SciTheme.emerald : SciTheme.coral)
                Text("\(rightMass)kg × \(rightDistance)m = \(rightTorque)")
                    .font(.system(size: 14, weight: .heavy, design: .monospaced))
                    .foregroundColor(SciTheme.indigo)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(Capsule().fill(isBalanced ? SciTheme.emerald.opacity(0.14) : SciTheme.canvasSoft))

            // Visual lever beam
            ZStack {
                RoundedRectangle(cornerRadius: 18).fill(SciTheme.canvas).frame(height: 165)

                VStack(spacing: 0) {
                    ZStack {
                        // Beam
                        Capsule()
                            .fill(isBalanced ? SciTheme.emerald : SciTheme.amberDeep)
                            .frame(width: 260, height: 10)

                        // Left weight block
                        RoundedRectangle(cornerRadius: 8)
                            .fill(SciTheme.teal)
                            .frame(width: CGFloat(24 + leftMass * 5), height: CGFloat(24 + leftMass * 4))
                            .overlay(Text("\(leftMass)kg").font(.system(size: 11, weight: .heavy)).foregroundColor(.white))
                            .offset(x: -CGFloat(leftDistance) * 24.0, y: -CGFloat(16 + leftMass * 2))

                        // Right weight block
                        RoundedRectangle(cornerRadius: 8)
                            .fill(SciTheme.indigo)
                            .frame(width: CGFloat(24 + rightMass * 5), height: CGFloat(24 + rightMass * 4))
                            .overlay(Text("\(rightMass)kg").font(.system(size: 11, weight: .heavy)).foregroundColor(.white))
                            .offset(x: CGFloat(rightDistance) * 24.0, y: -CGFloat(16 + rightMass * 2))
                    }
                    .rotationEffect(.degrees(tiltAngle))
                    .animation(.spring(response: 0.45, dampingFraction: 0.65), value: tiltAngle)

                    Image(systemName: "triangle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(SciTheme.amber)
                        .offset(y: -4)
                }
            }

            // Right side interactive sliders (solve for target left side)
            VStack(spacing: 10) {
                stepperRow(
                    title: store.t("Right Mass (kg)", "右侧砝码质量"),
                    valueText: "\(rightMass) kg",
                    color: SciTheme.indigo,
                    onMinus: { if rightMass > 1 { rightMass -= 1; tick() } },
                    onPlus: { if rightMass < 6 { rightMass += 1; tick() } }
                )
                stepperRow(
                    title: store.t("Right Distance (m)", "右侧力臂距离"),
                    valueText: "\(rightDistance) m",
                    color: SciTheme.teal,
                    onMinus: { if rightDistance > 1 { rightDistance -= 1; tick() } },
                    onPlus: { if rightDistance < 5 { rightDistance += 1; tick() } }
                )
            }

            HStack(spacing: 10) {
                Button(action: {
                    let presets = [(4, 3), (3, 4), (5, 2), (2, 5), (6, 2)]
                    let next = presets.randomElement() ?? (4, 3)
                    leftMass = next.0
                    leftDistance = next.1
                    rightMass = 2
                    rightDistance = 2
                    SoundManager.shared.playTap()
                }) {
                    Text(store.t("New Puzzle", "换一题"))
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(SciTheme.tealDeep)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(RoundedRectangle(cornerRadius: 15).fill(SciTheme.teal.opacity(0.12)))
                }
                .buttonStyle(.plain)

                Button(action: {
                    if isBalanced {
                        store.completeLab(.lever)
                    } else {
                        store.showToast(store.t("Make Left Torque (\(leftTorque)) equal Right Torque (\(rightTorque))!", "让两侧力矩相等（目标 \(leftTorque)）即可平衡通关！"))
                        HapticsManager.shared.error()
                    }
                }) {
                    Text(isBalanced ? store.t("Balanced! Claim +25 Coins", "完美平衡！领 +25 星币") : store.t("Balance Target: \(leftTorque)", "目标力矩：\(leftTorque)"))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(ChunkyLabButtonStyle(fill: isBalanced ? SciTheme.emerald : SciTheme.indigo, shadow: isBalanced ? SciTheme.emeraldDeep : SciTheme.indigoDeep))
            }
        }
        .labCard()
    }

    private func tick() {
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
    }

    private func stepperRow(title: String, valueText: String, color: Color, onMinus: @escaping () -> Void, onPlus: @escaping () -> Void) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)
            Spacer()
            HStack(spacing: 12) {
                Button(action: onMinus) {
                    Image(systemName: "minus.circle.fill").font(.title3).foregroundColor(color)
                }
                Text(valueText)
                    .font(.system(size: 15, weight: .heavy, design: .monospaced))
                    .foregroundColor(SciTheme.inkPrimary)
                    .frame(minWidth: 52)
                Button(action: onPlus) {
                    Image(systemName: "plus.circle.fill").font(.title3).foregroundColor(color)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(RoundedRectangle(cornerRadius: 13).fill(SciTheme.canvas))
    }
}
