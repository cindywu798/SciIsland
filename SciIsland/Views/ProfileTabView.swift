import SwiftUI

struct ProfileTabView: View {
    @EnvironmentObject var store: AppStore
    @State private var soundMuted: Bool = SoundManager.shared.isMuted
    @State private var hapticsEnabled: Bool = HapticsManager.shared.isEnabled
    @State private var confirmReset: Bool = false

    var body: some View {
        NavigationStack {
            ZStack {
                LabBackgroundView(accentHex: 0x4F46E5)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        headerRow
                        summaryStatsCard
                        sevenDayChartCard
                        domainMasteryCard
                        gradeProgressCard
                        settingsCard
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
            .alert(store.t("Reset All Progress?", "确认重置全部成长档案？"), isPresented: $confirmReset) {
                Button(store.t("Cancel", "取消"), role: .cancel) {}
                Button(store.t("Reset", "确认重置"), role: .destructive) {
                    store.resetAllProgress()
                }
            } message: {
                Text(store.t("This will clear stars, labs, badges, and Nova's XP on this device.", "这会清空当前设备上的闯关星星、实验记录、勋章与奇奇成长进度。"))
            }
        }
    }

    private var headerRow: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(store.t("Growth Portfolio", "科学成长档案"))
                    .font(.system(size: 22, weight: .heavy, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
                Text(store.t("NGSS & Primary Science Curriculum Tracker", "小学 1–6 年级双语科学全科能力图谱"))
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(SciTheme.inkSecondary)
            }
            Spacer()
        }
    }

    private var summaryStatsCard: some View {
        let accuracy = store.progress.totalAnswered > 0
            ? Int(Double(store.progress.totalCorrect) / Double(store.progress.totalAnswered) * 100)
            : 100

        return HStack(spacing: 10) {
            statTile(icon: "star.fill", value: "\(store.progress.totalStars)", label: store.t("Stars", "总星数"), color: SciTheme.amber)
            statTile(icon: "flask.fill", value: "\(store.progress.completedLabs.count)/5", label: store.t("Labs", "实验室"), color: SciTheme.teal)
            statTile(icon: "checkmark.seal.fill", value: "\(accuracy)%", label: store.t("Accuracy", "正确率"), color: SciTheme.emerald)
            statTile(icon: "flame.fill", value: "\(store.progress.streakDays)d", label: store.t("Streak", "连续天数"), color: SciTheme.coral)
        }
        .labCard()
    }

    private func statTile(icon: String, value: String, label: String, color: Color) -> some View {
        VStack(spacing: 5) {
            Image(systemName: icon).foregroundColor(color).font(.headline)
            Text(value).font(.system(size: 17, weight: .heavy, design: .rounded)).foregroundColor(SciTheme.inkPrimary)
            Text(label).font(.system(size: 11, weight: .semibold, design: .rounded)).foregroundColor(SciTheme.inkSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(RoundedRectangle(cornerRadius: 14).fill(color.opacity(0.08)))
    }

    private var sevenDayChartCard: some View {
        let records = store.lastSevenDaysActivity()
        let maxVal = max(5, records.map { $0.count }.max() ?? 5)

        return VStack(alignment: .leading, spacing: 12) {
            Text(store.t("Last 7 Days Explorations", "近 7 天科学探索活跃度"))
                .font(.system(size: 16, weight: .heavy, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)

            HStack(alignment: .bottom, spacing: 10) {
                ForEach(Array(records.enumerated()), id: \.offset) { _, rec in
                    let h = max(8, CGFloat(rec.count) / CGFloat(maxVal) * 86)
                    VStack(spacing: 6) {
                        Text("\(rec.count)")
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(SciTheme.inkSecondary)
                        RoundedRectangle(cornerRadius: 6)
                            .fill(rec.count > 0 ? SciTheme.teal : SciTheme.border)
                            .frame(height: h)
                        Text(rec.label)
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(SciTheme.inkSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .frame(height: 126, alignment: .bottom)
        }
        .labCard()
    }

    private var domainMasteryCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(store.t("4 Science Domains Mastery", "四大科学领域掌握度"))
                .font(.system(size: 16, weight: .heavy, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)

            ForEach(ScienceDomain.allCases) { domain in
                let pct = store.domainMastery(domain)
                VStack(spacing: 5) {
                    HStack {
                        Image(systemName: domain.icon).foregroundColor(Color(hex: domain.hex))
                        Text(store.t(domain.title))
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(SciTheme.inkPrimary)
                        Spacer()
                        Text("\(Int(pct * 100))%")
                            .font(.system(size: 12, weight: .heavy, design: .monospaced))
                            .foregroundColor(Color(hex: domain.hex))
                    }
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule().fill(SciTheme.border).frame(height: 9)
                            Capsule()
                                .fill(Color(hex: domain.hex))
                                .frame(width: max(8, geo.size.width * pct), height: 9)
                        }
                    }
                    .frame(height: 9)
                }
            }
        }
        .labCard()
    }

    private var gradeProgressCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(store.t("Grades 1–6 Island Map Progress", "1–6 年级科学岛通关进度"))
                .font(.system(size: 16, weight: .heavy, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)

            ForEach(QuestionBank.grades) { g in
                let pct = store.gradeProgress(g.id)
                HStack(spacing: 10) {
                    Text(store.t(g.gradeLabel))
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(Color(hex: g.deepHex))
                        .frame(width: 58, alignment: .leading)
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule().fill(SciTheme.border).frame(height: 9)
                            Capsule()
                                .fill(Color(hex: g.primaryHex))
                                .frame(width: max(8, geo.size.width * pct), height: 9)
                        }
                    }
                    .frame(height: 9)
                    Text("\(Int(pct * 100))%")
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .foregroundColor(SciTheme.inkSecondary)
                        .frame(width: 36, alignment: .trailing)
                }
            }
        }
        .labCard()
    }

    private var settingsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(store.t("Preferences & Parent Controls", "偏好与家长设置"))
                .font(.system(size: 16, weight: .heavy, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)

            HStack {
                Label(store.t("App Language", "界面与题库语言"), systemImage: "globe")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                Spacer()
                Button(action: { store.toggleLanguage() }) {
                    Text(store.lang.displayName)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(SciTheme.teal))
                }
                .buttonStyle(.plain)
            }

            Toggle(isOn: Binding(
                get: { !soundMuted },
                set: { enabled in
                    soundMuted = !enabled
                    SoundManager.shared.isMuted = !enabled
                }
            )) {
                Label(store.t("Lab Sound Effects", "实验互动音效"), systemImage: "speaker.wave.2.fill")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
            }
            .tint(SciTheme.teal)

            Toggle(isOn: Binding(
                get: { hapticsEnabled },
                set: { enabled in
                    hapticsEnabled = enabled
                    HapticsManager.shared.isEnabled = enabled
                }
            )) {
                Label(store.t("Tactile Haptics", "触感震动反馈"), systemImage: "iphone.radiowaves.left.and.right")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
            }
            .tint(SciTheme.teal)

            Divider()

            Button(action: { confirmReset = true }) {
                HStack {
                    Image(systemName: "arrow.counterclockwise")
                    Text(store.t("Reset Learning Progress", "重置全部学习进度"))
                }
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundColor(SciTheme.coral)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(RoundedRectangle(cornerRadius: 12).fill(SciTheme.coral.opacity(0.10)))
            }
            .buttonStyle(.plain)
        }
        .labCard()
    }
}
