import SwiftUI

struct BuddyTabView: View {
    @EnvironmentObject var store: AppStore
    @State private var excited: Bool = false
    @State private var quoteIndex: Int = 0

    private let owlQuotes: [LText] = [
        LText("Hoot! Ready to mix a rainbow or light a circuit?", "咕咕！今天想调配酸碱溶液，还是点亮小灯泡呀？"),
        LText("Every great scientist starts by asking 'Why?'", "每一位伟大科学家，都是从一句“为什么”开始的！"),
        LText("Did you know Saturn could float in a giant ocean?", "你知道吗？土星的平均密度比水还小哦！"),
        LText("Feed me Energy Berries to unlock my Galaxy form!", "喂我吃能量果，一起解锁「银河科学王」终极进化形态吧！")
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                LabBackgroundView(accentHex: 0x0D9488)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        headerRow
                        mascotHeroCard
                        wardrobeSection
                        badgesSection
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
        }
    }

    private var headerRow: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(store.t("Buddy Nova", "科学伙伴 · 奇奇"))
                    .font(.system(size: 22, weight: .heavy, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
                Text(store.t(store.progress.owlStageTitle))
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(SciTheme.tealDeep)
            }
            Spacer()
            LabTagView(text: "⭐ \(store.progress.starCoins)", color: SciTheme.amberDeep)
        }
    }

    private var mascotHeroCard: some View {
        let pct = min(1.0, Double(store.progress.owlXP) / Double(max(1, store.progress.nextStageThreshold)))
        return VStack(spacing: 14) {
            Text("“\(store.t(owlQuotes[quoteIndex % owlQuotes.count]))”")
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundColor(SciTheme.tealDeep)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Capsule().fill(SciTheme.teal.opacity(0.11)))

            Button(action: {
                excited = true
                quoteIndex += 1
                SoundManager.shared.playOwlHoot()
                HapticsManager.shared.tap()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) {
                    excited = false
                }
            }) {
                OwlMascotView(
                    stageIndex: store.progress.owlStageIndex,
                    equipped: store.progress.equippedAccessories,
                    size: 152,
                    isExcited: excited
                )
            }
            .buttonStyle(.plain)

            VStack(spacing: 6) {
                HStack {
                    Text("\(store.t("Stage", "进化阶段")) \(store.progress.owlStageIndex + 1)/5 · \(store.t(store.progress.owlStageTitle))")
                        .font(.system(size: 13, weight: .heavy, design: .rounded))
                        .foregroundColor(SciTheme.inkPrimary)
                    Spacer()
                    Text("\(store.progress.owlXP)/\(store.progress.nextStageThreshold) XP")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundColor(SciTheme.tealDeep)
                }
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(SciTheme.border).frame(height: 10)
                        Capsule().fill(SciTheme.teal).frame(width: max(12, geo.size.width * pct), height: 10)
                    }
                }
                .frame(height: 10)
            }

            Button(action: {
                excited = true
                store.feedOwl()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { excited = false }
            }) {
                HStack(spacing: 8) {
                    Image(systemName: "leaf.fill")
                    Text(store.t("Feed Energy Berry (\(store.progress.energyBerries) left)", "喂食能量果（剩余 \(store.progress.energyBerries) 颗）"))
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: SciTheme.emerald, shadow: SciTheme.emeraldDeep))
        }
        .labCard()
    }

    private var wardrobeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(store.t("Lab Gear & Accessories", "科学装扮工坊"))
                .font(.system(size: 17, weight: .heavy, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(OwlAccessory.allCases) { item in
                    let owned = store.progress.ownedAccessories.contains(item.rawValue)
                    let equipped = store.progress.equippedAccessories.contains(item.rawValue)
                    Button(action: { store.buyOrToggleAccessory(item) }) {
                        VStack(spacing: 8) {
                            Image(systemName: item.icon)
                                .font(.title2)
                                .foregroundColor(equipped ? .white : SciTheme.teal)
                                .frame(width: 44, height: 44)
                                .background(Circle().fill(equipped ? SciTheme.teal : SciTheme.teal.opacity(0.12)))

                            Text(store.t(item.name))
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundColor(SciTheme.inkPrimary)
                                .lineLimit(1)

                            Text(equipped
                                 ? store.t("Equipped", "已穿戴")
                                 : (owned ? store.t("Tap to Wear", "点击穿戴") : "⭐ \(item.cost)"))
                                .font(.system(size: 11, weight: .heavy, design: .rounded))
                                .foregroundColor(equipped ? SciTheme.emeraldDeep : (owned ? SciTheme.teal : SciTheme.amberDeep))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(equipped ? SciTheme.teal.opacity(0.09) : SciTheme.canvas)
                                .overlay(RoundedRectangle(cornerRadius: 16).stroke(equipped ? SciTheme.teal : SciTheme.border, lineWidth: 1.4))
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .labCard()
    }

    private var badgesSection: some View {
        let unlockedCount = QuestionBank.badges.filter { store.isBadgeUnlocked($0) }.count
        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(store.t("Science Badges", "科学荣誉勋章"))
                    .font(.system(size: 17, weight: .heavy, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
                Spacer()
                LabTagView(text: "\(unlockedCount)/\(QuestionBank.badges.count)", color: SciTheme.indigo)
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(QuestionBank.badges) { badge in
                    let unlocked = store.isBadgeUnlocked(badge)
                    VStack(spacing: 6) {
                        Image(systemName: badge.icon)
                            .font(.title3)
                            .foregroundColor(unlocked ? .white : SciTheme.inkSecondary.opacity(0.5))
                            .frame(width: 42, height: 42)
                            .background(Circle().fill(unlocked ? Color(hex: badge.colorHex) : SciTheme.border.opacity(0.6)))
                        Text(store.t(badge.title))
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(unlocked ? SciTheme.inkPrimary : SciTheme.inkSecondary)
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .padding(.horizontal, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(unlocked ? Color(hex: badge.colorHex).opacity(0.10) : SciTheme.canvas)
                    )
                }
            }
        }
        .labCard()
    }
}
