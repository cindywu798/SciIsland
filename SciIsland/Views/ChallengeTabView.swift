import Combine
import SwiftUI

struct ChallengeTabView: View {
    @EnvironmentObject var store: AppStore
    @State private var showSprintSheet: Bool = false
    @State private var mistakeMission: ScienceMission? = nil
    @State private var dailySelectedIdx: Int? = nil

    private var wonder: DailyWonder {
        QuestionBank.dailyWonder(for: store.todayDateKey)
    }

    private var dailyDone: Bool {
        store.progress.completedDailyWonderKeys.contains(store.todayDateKey)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                LabBackgroundView(accentHex: 0xF59E0B)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        headerRow
                        dailyWonderCard
                        lightningSprintCard
                        mistakeRecoveryCard
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
            .fullScreenCover(isPresented: $showSprintSheet) {
                ScienceSprintView()
                    .environmentObject(store)
            }
            .fullScreenCover(item: $mistakeMission) { mission in
                QuizSessionView(mission: mission, isMistakeRecovery: true)
                    .environmentObject(store)
            }
        }
    }

    private var headerRow: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(store.t("Science Arena", "科学闪电擂台"))
                    .font(.system(size: 22, weight: .heavy, design: .rounded))
                    .foregroundColor(SciTheme.inkPrimary)
                Text(store.t("Daily wonder, 60-second sprint & mistake clinic", "每日科学奇观、60 秒极速冲刺与错题消除营"))
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(SciTheme.inkSecondary)
            }
            Spacer()
        }
    }

    private var dailyWonderCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                LabTagView(text: store.t("Daily Wonder", "今日科学奇观"), color: SciTheme.indigo)
                Spacer()
                if dailyDone {
                    LabTagView(text: store.t("Solved +20", "已通关 +20"), color: SciTheme.emerald)
                }
            }

            Text(store.t(wonder.title))
                .font(.system(size: 18, weight: .heavy, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)

            Text(store.t(wonder.fact))
                .font(.system(size: 13, weight: .medium, design: .rounded))
                .foregroundColor(SciTheme.inkSecondary)

            ScienceVisualAidView(kind: wonder.question.visualAid, param: wonder.question.visualParam, lang: store.lang)

            Text(store.t(wonder.question.prompt))
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundColor(SciTheme.inkPrimary)

            VStack(spacing: 8) {
                ForEach(Array(wonder.question.options.enumerated()), id: \.offset) { idx, opt in
                    let picked = dailySelectedIdx == idx
                    let correct = idx == wonder.question.correctIndex
                    let reveal = dailySelectedIdx != nil || dailyDone
                    Button(action: {
                        guard !reveal else { return }
                        dailySelectedIdx = idx
                        if correct {
                            SoundManager.shared.playVictory()
                            HapticsManager.shared.success()
                            store.completeDailyWonder()
                            store.showToast(store.t("Daily Wonder Solved! +20 Coins & +1 Berry", "每日奇观答对啦！+20 星币 & +1 能量果"))
                        } else {
                            SoundManager.shared.playError()
                            HapticsManager.shared.error()
                        }
                    }) {
                        HStack {
                            Text(store.t(opt))
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundColor(SciTheme.inkPrimary)
                            Spacer()
                            if reveal && correct {
                                Image(systemName: "checkmark.circle.fill").foregroundColor(SciTheme.emerald)
                            } else if reveal && picked {
                                Image(systemName: "xmark.circle.fill").foregroundColor(SciTheme.coral)
                            }
                        }
                        .padding(11)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(reveal && correct ? SciTheme.emerald.opacity(0.14) : (reveal && picked ? SciTheme.coral.opacity(0.12) : SciTheme.canvas))
                                .overlay(RoundedRectangle(cornerRadius: 12).stroke(reveal && correct ? SciTheme.emerald : SciTheme.border, lineWidth: 1.3))
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .labCard()
    }

    private var lightningSprintCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: "bolt.fill")
                        .font(.title2)
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(RoundedRectangle(cornerRadius: 14).fill(SciTheme.amber))
                    VStack(alignment: .leading, spacing: 2) {
                        Text(store.t("60-Second Science Sprint", "60 秒科学闪电冲刺"))
                            .font(.system(size: 17, weight: .heavy, design: .rounded))
                            .foregroundColor(SciTheme.inkPrimary)
                        Text(store.t("Best Score: \(store.progress.sprintBestScore) right", "历史最高纪录：答对 \(store.progress.sprintBestScore) 题"))
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundColor(SciTheme.amberDeep)
                    }
                }
                Spacer()
            }

            Button(action: {
                SoundManager.shared.playTap()
                HapticsManager.shared.impact()
                showSprintSheet = true
            }) {
                Text(store.t("Start 60s Sprint", "开始 60 秒挑战"))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(ChunkyLabButtonStyle(fill: SciTheme.amber, shadow: SciTheme.amberDeep))
        }
        .labCard()
    }

    private var mistakeRecoveryCard: some View {
        let count = store.progress.mistakeQuestionIDs.count
        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: "cross.case.fill")
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(RoundedRectangle(cornerRadius: 14).fill(SciTheme.teal))
                    VStack(alignment: .leading, spacing: 2) {
                        Text(store.t("Mistake Recovery Clinic", "智能错题消除营"))
                            .font(.system(size: 17, weight: .heavy, design: .rounded))
                            .foregroundColor(SciTheme.inkPrimary)
                        Text(count == 0
                             ? store.t("Zero mistakes right now — spotless record!", "目前零错题，科学小博士保持得太棒啦！")
                             : store.t("\(count) tricky questions waiting — fix to restore Hearts!", "共有 \(count) 道待消除错题，答对可恢复红心体力！"))
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(SciTheme.inkSecondary)
                    }
                }
                Spacer()
            }

            if count > 0 {
                Button(action: {
                    let ids = Array(store.progress.mistakeQuestionIDs.prefix(4))
                    mistakeMission = ScienceMission(
                        id: "mistake_clinic",
                        grade: store.progress.selectedGrade,
                        unitIndex: 0,
                        missionIndex: 0,
                        role: .labCheck,
                        domain: .physics,
                        title: LText("Mistake Clinic", "错题消除营"),
                        subtitle: LText("Fix to restore Hearts", "消除错题恢复体力"),
                        questionIDs: ids
                    )
                }) {
                    Text(store.t("Fix Mistakes & Restore Hearts", "开始消除错题（恢复红心）"))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(ChunkyLabButtonStyle(fill: SciTheme.teal, shadow: SciTheme.tealDeep))
            }
        }
        .labCard()
    }
}

struct ScienceSprintView: View {
    @EnvironmentObject var store: AppStore
    @Environment(\.dismiss) private var dismiss

    @State private var pool: [ScienceQuestion] = QuestionBank.allQuestions.shuffled()
    @State private var index: Int = 0
    @State private var secondsLeft: Int = 60
    @State private var score: Int = 0
    @State private var combo: Int = 0
    @State private var finished: Bool = false

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var current: ScienceQuestion {
        pool[index % max(1, pool.count)]
    }

    var body: some View {
        ZStack {
            LabBackgroundView(accentHex: 0xF59E0B)

            if finished {
                VStack(spacing: 18) {
                    Spacer()
                    OwlMascotView(stageIndex: store.progress.owlStageIndex, equipped: store.progress.equippedAccessories, size: 132, isExcited: true)
                    Text(store.t("Time's Up!", "时间到！挑战完成"))
                        .font(.system(size: 28, weight: .heavy, design: .rounded))
                        .foregroundColor(SciTheme.inkPrimary)
                    Text("\(score) \(store.t("Correct Answers", "题答对"))")
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .foregroundColor(SciTheme.amberDeep)
                    Text("+\(score * 3) \(store.t("Star Coins Earned", "星币入账"))")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundColor(SciTheme.tealDeep)
                    Spacer()
                    Button(action: { dismiss() }) {
                        Text(store.t("Finish Sprint", "返回擂台"))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(ChunkyLabButtonStyle(fill: SciTheme.amber, shadow: SciTheme.amberDeep))
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
                }
            } else {
                VStack(spacing: 14) {
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "xmark")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(SciTheme.inkSecondary)
                                .frame(width: 36, height: 36)
                                .background(Circle().fill(Color.white))
                        }
                        Spacer()
                        HStack(spacing: 6) {
                            Image(systemName: "timer").foregroundColor(secondsLeft <= 10 ? SciTheme.coral : SciTheme.amberDeep)
                            Text("\(secondsLeft)s")
                                .font(.system(size: 20, weight: .heavy, design: .monospaced))
                                .foregroundColor(secondsLeft <= 10 ? SciTheme.coral : SciTheme.inkPrimary)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(Color.white))
                        Spacer()
                        LabTagView(text: "🔥 \(score)", color: SciTheme.amberDeep)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)

                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 14) {
                            ScienceVisualAidView(kind: current.visualAid, param: current.visualParam, lang: store.lang)

                            Text(store.t(current.prompt))
                                .font(.system(size: 19, weight: .heavy, design: .rounded))
                                .foregroundColor(SciTheme.inkPrimary)
                                .frame(maxWidth: .infinity, alignment: .leading)

                            VStack(spacing: 10) {
                                ForEach(Array(current.options.enumerated()), id: \.offset) { idx, opt in
                                    Button(action: { answer(idx) }) {
                                        HStack {
                                            Text(store.t(opt))
                                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                                .foregroundColor(SciTheme.inkPrimary)
                                                .multilineTextAlignment(.leading)
                                            Spacer()
                                        }
                                        .padding(14)
                                        .background(
                                            RoundedRectangle(cornerRadius: 15)
                                                .fill(Color.white)
                                                .overlay(RoundedRectangle(cornerRadius: 15).stroke(SciTheme.border, lineWidth: 1.5))
                                        )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }
            }
        }
        .onReceive(timer) { _ in
            guard !finished else { return }
            if secondsLeft > 1 {
                secondsLeft -= 1
            } else {
                secondsLeft = 0
                finished = true
                store.recordSprintScore(score)
                SoundManager.shared.playVictory()
            }
        }
    }

    private func answer(_ idx: Int) {
        let isCorrect = idx == current.correctIndex
        if isCorrect {
            score += 1
            combo += 1
            SoundManager.shared.playCorrect(combo: combo)
            HapticsManager.shared.success()
        } else {
            combo = 0
            SoundManager.shared.playError()
            HapticsManager.shared.error()
        }
        store.recordQuestionResult(question: current, isCorrect: isCorrect)
        index += 1
    }
}
