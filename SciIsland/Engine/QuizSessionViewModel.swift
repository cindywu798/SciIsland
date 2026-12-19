import Foundation

@MainActor
final class QuizSessionViewModel: ObservableObject {
    let mission: ScienceMission
    let questions: [ScienceQuestion]
    let isMistakeRecovery: Bool

    @Published var currentIndex: Int = 0
    @Published var selectedOptionIndex: Int? = nil
    @Published var isSubmitted: Bool = false
    @Published var showHint: Bool = false
    @Published var correctCount: Int = 0
    @Published var combo: Int = 0
    @Published var isFinished: Bool = false

    init(mission: ScienceMission, isMistakeRecovery: Bool = false) {
        self.mission = mission
        self.isMistakeRecovery = isMistakeRecovery
        let resolved = mission.questionIDs.compactMap { QuestionBank.questionByID[$0] }
        self.questions = resolved.isEmpty ? Array(QuestionBank.grade1Questions.prefix(3)) : resolved
    }

    var currentQuestion: ScienceQuestion {
        questions[min(currentIndex, max(0, questions.count - 1))]
    }

    var progressFraction: Double {
        guard !questions.isEmpty else { return 0 }
        return Double(currentIndex + (isSubmitted ? 1 : 0)) / Double(questions.count)
    }

    var earnedStars: Int {
        guard !questions.isEmpty else { return 1 }
        let ratio = Double(correctCount) / Double(questions.count)
        if ratio >= 0.99 { return 3 }
        if ratio >= 0.65 { return 2 }
        return 1
    }

    func selectOption(_ index: Int, store: AppStore) {
        guard !isSubmitted else { return }
        selectedOptionIndex = index
        isSubmitted = true
        let correct = (index == currentQuestion.correctIndex)
        if correct {
            correctCount += 1
            combo += 1
            SoundManager.shared.playCorrect(combo: combo)
            HapticsManager.shared.success()
            if isMistakeRecovery {
                store.restoreHeartFromMistakeFix()
            }
        } else {
            combo = 0
            SoundManager.shared.playError()
            HapticsManager.shared.error()
        }
        store.recordQuestionResult(question: currentQuestion, isCorrect: correct)
    }

    func advance(store: AppStore) {
        if currentIndex + 1 < questions.count {
            currentIndex += 1
            selectedOptionIndex = nil
            isSubmitted = false
            showHint = false
            HapticsManager.shared.tap()
        } else {
            isFinished = true
            let bonus = earnedStars * 10
            if !isMistakeRecovery {
                store.completeMission(missionID: mission.id, stars: earnedStars, bonusCoins: bonus)
            }
            SoundManager.shared.playVictory()
            HapticsManager.shared.success()
        }
    }
}
