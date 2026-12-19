import SwiftUI

struct MapTabView: View {
    @EnvironmentObject var store: AppStore
    @State private var activeMission: ScienceMission? = nil

    private var currentGradeInfo: ScienceGradeInfo {
        QuestionBank.grades.first(where: { $0.id == store.progress.selectedGrade }) ?? QuestionBank.grades[0]
    }

    private var units: [ScienceUnit] {
        QuestionBank.units(for: store.progress.selectedGrade)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                LabBackgroundView(accentHex: currentGradeInfo.primaryHex)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        topStatusBar
                        gradeSelectorStrip
                        islandHeroCard

                        ForEach(units) { unit in
                            unitTrailCard(unit)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
            .fullScreenCover(item: $activeMission) { mission in
                QuizSessionView(mission: mission)
                    .environmentObject(store)
            }
        }
    }

    private var topStatusBar: some View {
        HStack(spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: "atom")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(SciTheme.teal)
                Text(store.t("SciIsland", "奇科岛"))
                    .font(.system(size: 19, weight: .heavy, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
            }

            Spacer()

            hudPill(icon: "flame.fill", value: "\(store.progress.streakDays)", color: SciTheme.coral)
            hudPill(icon: "heart.fill", value: "\(store.progress.hearts)", color: Color(hex: 0xEF4444)) {
                if store.progress.hearts < store.progress.maxHearts {
                    store.refillHeartsForFree()
                }
            }
            hudPill(icon: "star.fill", value: "\(store.progress.starCoins)", color: SciTheme.amber)

            Button(action: { store.toggleLanguage() }) {
                Text(store.lang == .en ? "中/EN" : "EN/中")
                    .font(.system(size: 11, weight: .heavy, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(SciTheme.teal))
            }
        }
    }

    private func hudPill(icon: String, value: String, color: Color, action: (() -> Void)? = nil) -> some View {
        Button(action: { action?() }) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(color)
                Text(value)
                    .font(.system(size: 12, weight: .heavy, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
            }
            .padding(.horizontal, 9)
            .padding(.vertical, 5)
            .background(
                Capsule()
                    .fill(Color.white)
                    .overlay(Capsule().stroke(SciTheme.border, lineWidth: 1))
            )
        }
        .buttonStyle(.plain)
    }

    private var gradeSelectorStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(QuestionBank.grades) { g in
                    let selected = g.id == store.progress.selectedGrade
                    Button(action: { store.selectGrade(g.id) }) {
                        HStack(spacing: 6) {
                            Image(systemName: g.icon)
                                .font(.system(size: 12, weight: .bold))
                            Text(store.t(g.gradeLabel))
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                        }
                        .foregroundColor(selected ? .white : SciTheme.inkPrimary)
                        .padding(.horizontal, 13)
                        .padding(.vertical, 8)
                        .background(
                            Capsule()
                                .fill(selected ? Color(hex: g.primaryHex) : Color.white)
                                .overlay(
                                    Capsule().stroke(selected ? Color.clear : SciTheme.border, lineWidth: 1.2)
                                )
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical, 2)
        }
    }

    private var islandHeroCard: some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                LabTagView(
                    text: "\(store.t(currentGradeInfo.gradeLabel)) · \(Int(store.gradeProgress(currentGradeInfo.id) * 100))%",
                    color: Color(hex: currentGradeInfo.deepHex)
                )
                Text(store.t(currentGradeInfo.islandName))
                    .font(.system(size: 21, weight: .heavy, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
                Text(store.t(currentGradeInfo.summary))
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(SciTheme.inkSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 4)
            OwlMascotView(
                stageIndex: store.progress.owlStageIndex,
                equipped: store.progress.equippedAccessories,
                size: 84
            )
        }
        .labCard(fill: Color(hex: currentGradeInfo.softHex))
    }

    private func unitTrailCard(_ unit: ScienceUnit) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: unit.domain.icon)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 30, height: 30)
                        .background(Circle().fill(Color(hex: unit.domain.hex)))
                    VStack(alignment: .leading, spacing: 2) {
                        Text(store.t(unit.title))
                            .font(.system(size: 16, weight: .heavy, design: .rounded))
                            .foregroundColor(SciTheme.inkPrimary)
                        Text(store.t(unit.subtitle))
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(SciTheme.inkSecondary)
                    }
                }
                Spacer()
                LabTagView(text: store.t(unit.domain.shortTitle), color: Color(hex: unit.domain.hex))
            }

            // Winding stepping-stone mission trail
            VStack(spacing: 14) {
                ForEach(Array(unit.missions.enumerated()), id: \.element.id) { idx, mission in
                    let stars = store.progress.completedMissionStars[mission.id] ?? 0
                    let xOffset: CGFloat = idx == 0 ? -42 : (idx == 1 ? 42 : 0)

                    HStack {
                        Spacer()
                        missionNodeButton(mission: mission, stars: stars, accentHex: unit.domain.hex)
                            .offset(x: xOffset)
                        Spacer()
                    }
                }
            }
            .padding(.vertical, 6)
        }
        .labCard()
    }

    private func missionNodeButton(mission: ScienceMission, stars: Int, accentHex: UInt) -> some View {
        Button(action: {
            HapticsManager.shared.impact()
            SoundManager.shared.playTap()
            if store.progress.hearts == 0 {
                store.refillHeartsForFree()
            }
            activeMission = mission
        }) {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color(hex: accentHex).opacity(0.22))
                        .frame(width: 56, height: 56)
                    Circle()
                        .fill(stars > 0 ? Color(hex: accentHex) : SciTheme.teal)
                        .frame(width: 46, height: 46)
                    Image(systemName: mission.role.sfSymbol)
                        .font(.system(size: 19, weight: .bold))
                        .foregroundColor(.white)
                }

                VStack(alignment: .leading, spacing: 3) {
                    Text(store.t(mission.role.badge))
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(Color(hex: accentHex))
                    Text(store.t(mission.title))
                        .font(.system(size: 15, weight: .heavy, design: .rounded))
                        .foregroundColor(SciTheme.inkPrimary)
                    HStack(spacing: 3) {
                        ForEach(1...3, id: \.self) { starIdx in
                            Image(systemName: starIdx <= stars ? "star.fill" : "star")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(starIdx <= stars ? SciTheme.gold : SciTheme.border)
                        }
                    }
                }
                .frame(minWidth: 112, alignment: .leading)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .stroke(stars > 0 ? Color(hex: accentHex) : SciTheme.border, lineWidth: 1.6)
                    )
                    .shadow(color: Color(hex: accentHex).opacity(0.14), radius: 6, y: 3)
            )
        }
        .buttonStyle(.plain)
    }
}
