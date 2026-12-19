import SwiftUI

struct QuizSessionView: View {
    @EnvironmentObject var store: AppStore
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm: QuizSessionViewModel

    init(mission: ScienceMission, isMistakeRecovery: Bool = false) {
        _vm = StateObject(wrappedValue: QuizSessionViewModel(mission: mission, isMistakeRecovery: isMistakeRecovery))
    }

    var body: some View {
        ZStack {
            LabBackgroundView(accentHex: vm.mission.domain.hex)

            if vm.isFinished {
                victoryScreen
            } else {
                questionScreen
            }
        }
        .onDisappear {
            SpeechManager.shared.stop()
        }
    }

    private var questionScreen: some View {
        let q = vm.currentQuestion
        return VStack(spacing: 14) {
            // Top bar
            HStack(spacing: 12) {
                Button(action: {
                    SpeechManager.shared.stop()
                    dismiss()
                }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(SciTheme.inkSecondary)
                        .frame(width: 36, height: 36)
                        .background(Circle().fill(Color.white))
                }

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(SciTheme.border).frame(height: 12)
                        Capsule()
                            .fill(Color(hex: vm.mission.domain.hex))
                            .frame(width: max(12, geo.size.width * vm.progressFraction), height: 12)
                            .animation(.spring(response: 0.35), value: vm.progressFraction)
                    }
                }
                .frame(height: 12)

                HStack(spacing: 4) {
                    Image(systemName: "heart.fill").foregroundColor(SciTheme.coral)
                    Text("\(store.progress.hearts)")
                        .font(.system(size: 14, weight: .heavy, design: .rounded))
                        .foregroundColor(SciTheme.inkPrimary)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 14) {
                    HStack {
                        LabTagView(text: store.t(q.domain.title), color: Color(hex: q.domain.hex))
                        Spacer()
                        Button(action: {
                            SpeechManager.shared.speak(store.t(q.prompt), language: store.lang)
                        }) {
                            HStack(spacing: 4) {
                                Image(systemName: "speaker.wave.2.fill")
                                Text(store.t("Listen", "朗读"))
                            }
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundColor(SciTheme.tealDeep)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Capsule().fill(SciTheme.teal.opacity(0.12)))
                        }
                    }

                    ScienceVisualAidView(kind: q.visualAid, param: q.visualParam, lang: store.lang)

                    Text(store.t(q.prompt))
                        .font(.system(size: 19, weight: .heavy, design: .rounded))
                        .foregroundColor(SciTheme.inkPrimary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .fixedSize(horizontal: false, vertical: true)

                    // Nova hint toggle
                    if !vm.isSubmitted {
                        Button(action: {
                            withAnimation { vm.showHint.toggle() }
                            SoundManager.shared.playTap()
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "lightbulb.fill").foregroundColor(SciTheme.amber)
                                Text(vm.showHint ? store.t(q.hint) : store.t("Ask Nova for a science clue", "点开查看奇奇的科学锦囊提示"))
                                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                                    .foregroundColor(SciTheme.amberDeep)
                                    .multilineTextAlignment(.leading)
                                Spacer()
                            }
                            .padding(11)
                            .background(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .fill(SciTheme.amber.opacity(0.12))
                            )
                        }
                        .buttonStyle(.plain)
                    }

                    // Options
                    VStack(spacing: 10) {
                        ForEach(Array(q.options.enumerated()), id: \.offset) { idx, opt in
                            optionButton(index: idx, option: opt, question: q)
                        }
                    }

                    // Explanation banner after submit
                    if vm.isSubmitted {
                        let isCorrect = vm.selectedOptionIndex == q.correctIndex
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 6) {
                                Image(systemName: isCorrect ? "checkmark.seal.fill" : "exclamationmark.triangle.fill")
                                    .foregroundColor(isCorrect ? SciTheme.emerald : SciTheme.coral)
                                Text(isCorrect ? store.t("Spot On! Great Observation", "观察精准！回答正确") : store.t("Good Try! Here's the Science", "再接再厉！科学原理解析"))
                                    .font(.system(size: 15, weight: .heavy, design: .rounded))
                                    .foregroundColor(isCorrect ? SciTheme.emeraldDeep : SciTheme.coralDeep)
                            }
                            Text(store.t(q.explanation))
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .foregroundColor(SciTheme.inkPrimary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .fill((isCorrect ? SciTheme.emerald : SciTheme.coral).opacity(0.12))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .stroke((isCorrect ? SciTheme.emerald : SciTheme.coral).opacity(0.4), lineWidth: 1.3)
                                )
                        )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }

            if vm.isSubmitted {
                Button(action: { vm.advance(store: store) }) {
                    Text(vm.currentIndex + 1 < vm.questions.count ? store.t("Next Question", "下一题") : store.t("See Results", "查看成果"))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(ChunkyLabButtonStyle(fill: SciTheme.teal, shadow: SciTheme.tealDeep))
                .padding(.horizontal, 16)
                .padding(.bottom, 12)
            }
        }
    }

    private func optionButton(index: Int, option: LText, question: ScienceQuestion) -> some View {
        let isSelected = vm.selectedOptionIndex == index
        let isCorrectOpt = index == question.correctIndex

        let borderColor: Color = {
            if !vm.isSubmitted { return SciTheme.border }
            if isCorrectOpt { return SciTheme.emerald }
            if isSelected { return SciTheme.coral }
            return SciTheme.border
        }()

        let fillColor: Color = {
            if !vm.isSubmitted { return Color.white }
            if isCorrectOpt { return SciTheme.emerald.opacity(0.14) }
            if isSelected { return SciTheme.coral.opacity(0.14) }
            return Color.white.opacity(0.7)
        }()

        let labels = ["A", "B", "C", "D"]

        return Button(action: {
            vm.selectOption(index, store: store)
        }) {
            HStack(spacing: 12) {
                Text(labels[min(index, 3)])
                    .font(.system(size: 14, weight: .heavy, design: .rounded))
                    .foregroundColor(vm.isSubmitted && isCorrectOpt ? .white : SciTheme.tealDeep)
                    .frame(width: 30, height: 30)
                    .background(
                        Circle().fill(vm.isSubmitted && isCorrectOpt ? SciTheme.emerald : SciTheme.teal.opacity(0.14))
                    )
                Text(store.t(option))
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
                    .multilineTextAlignment(.leading)
                Spacer()
                if vm.isSubmitted && isCorrectOpt {
                    Image(systemName: "checkmark.circle.fill").foregroundColor(SciTheme.emerald)
                } else if vm.isSubmitted && isSelected {
                    Image(systemName: "xmark.circle.fill").foregroundColor(SciTheme.coral)
                }
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(fillColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(borderColor, lineWidth: 1.8)
                    )
            )
        }
        .buttonStyle(.plain)
        .disabled(vm.isSubmitted)
    }

    private var victoryScreen: some View {
        VStack(spacing: 20) {
            Spacer()
            OwlMascotView(
                stageIndex: store.progress.owlStageIndex,
                equipped: store.progress.equippedAccessories,
                size: 140,
                isExcited: true
            )

            Text(store.t("Mission Complete!", "科学探险大成功！"))
                .font(.system(size: 28, weight: .heavy, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)

            HStack(spacing: 10) {
                ForEach(1...3, id: \.self) { star in
                    Image(systemName: star <= vm.earnedStars ? "star.fill" : "star")
                        .font(.system(size: 38))
                        .foregroundColor(star <= vm.earnedStars ? SciTheme.gold : SciTheme.border)
                }
            }

            HStack(spacing: 14) {
                rewardBadge(icon: "checkmark.circle.fill", text: "\(vm.correctCount)/\(vm.questions.count)", color: SciTheme.emerald)
                rewardBadge(icon: "star.fill", text: "+\(vm.earnedStars * 10)", color: SciTheme.amber)
                if vm.earnedStars >= 2 {
                    rewardBadge(icon: "leaf.fill", text: "+1", color: SciTheme.teal)
                }
            }
            .labCard()

            Spacer()

            Button(action: { dismiss() }) {
                Text(store.t("Back to SciIsland", "返回奇科岛"))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: SciTheme.teal, shadow: SciTheme.tealDeep))
            .padding(.horizontal, 24)
            .padding(.bottom, 24)
        }
        .padding(.horizontal, 16)
    }

    private func rewardBadge(icon: String, text: String, color: Color) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon).foregroundColor(color)
            Text(text).font(.system(size: 16, weight: .heavy, design: .rounded)).foregroundColor(SciTheme.inkPrimary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(RoundedRectangle(cornerRadius: 12).fill(color.opacity(0.12)))
    }
}
