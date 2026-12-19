import Foundation
import SwiftUI

@MainActor
final class AppStore: ObservableObject {
    @Published var progress: PlayerProgress
    @Published var toastMessage: String?

    private let storageKey = "SciIsland.PlayerProgress.v1"

    init() {
        if let data = UserDefaults.standard.data(forKey: "SciIsland.PlayerProgress.v1"),
           let decoded = try? JSONDecoder().decode(PlayerProgress.self, from: data) {
            self.progress = decoded
        } else {
            var fresh = PlayerProgress()
            let preferred = Locale.preferredLanguages.first ?? "en"
            fresh.language = preferred.lowercased().hasPrefix("zh") ? .zhHans : .en
            self.progress = fresh
        }
        refreshStreakIfNeeded()
    }

    var lang: AppLanguage {
        progress.language
    }

    func t(_ text: LText) -> String {
        text.value(progress.language)
    }

    func t(_ en: String, _ zh: String) -> String {
        progress.language == .zhHans ? zh : en
    }

    func toggleLanguage() {
        progress.language = progress.language.toggled
        HapticsManager.shared.tap()
        SoundManager.shared.playTap()
        save()
    }

    func selectGrade(_ grade: Int) {
        guard (1...6).contains(grade) else { return }
        progress.selectedGrade = grade
        HapticsManager.shared.tap()
        SoundManager.shared.playTap()
        save()
    }

    var todayDateKey: String {
        Self.dateKey(for: Date())
    }

    static func dateKey(for date: Date) -> String {
        let f = DateFormatter()
        f.calendar = Calendar(identifier: .gregorian)
        f.locale = Locale(identifier: "en_US_POSIX")
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: date)
    }

    private func refreshStreakIfNeeded() {
        let today = todayDateKey
        if progress.lastActiveDateKey.isEmpty {
            progress.lastActiveDateKey = today
            progress.streakDays = 1
            save()
            return
        }
        if progress.lastActiveDateKey == today { return }
        let yesterday = Self.dateKey(for: Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date())
        if progress.lastActiveDateKey == yesterday {
            progress.streakDays += 1
        } else {
            progress.streakDays = 1
        }
        progress.lastActiveDateKey = today
        progress.hearts = progress.maxHearts
        save()
    }

    func recordQuestionResult(question: ScienceQuestion, isCorrect: Bool) {
        let dKey = question.domain.rawValue
        progress.domainTotalCounts[dKey, default: 0] += 1
        if isCorrect {
            progress.domainCorrectCounts[dKey, default: 0] += 1
            progress.xp += 12
            progress.starCoins += 4
            progress.owlXP += 5
            progress.mistakeQuestionIDs.removeAll { $0 == question.id }
        } else {
            if !progress.mistakeQuestionIDs.contains(question.id) {
                progress.mistakeQuestionIDs.append(question.id)
            }
            if progress.hearts > 0 {
                progress.hearts -= 1
            }
        }
        bumpTodayHistory(questionsDelta: 1, labsDelta: 0)
        save()
    }

    func completeMission(missionID: String, stars: Int, bonusCoins: Int) {
        let existing = progress.completedMissionStars[missionID] ?? 0
        progress.completedMissionStars[missionID] = max(existing, stars)
        progress.starCoins += bonusCoins
        progress.xp += stars * 20
        progress.owlXP += stars * 8
        if stars >= 2 {
            progress.energyBerries += 1
        }
        save()
    }

    func completeLab(_ lab: VirtualLabKind) {
        let isFirstTime = !progress.completedLabs.contains(lab.rawValue)
        progress.completedLabs.insert(lab.rawValue)
        let coinReward = isFirstTime ? 25 : 8
        progress.starCoins += coinReward
        progress.xp += isFirstTime ? 35 : 10
        progress.owlXP += isFirstTime ? 15 : 5
        if isFirstTime {
            progress.energyBerries += 1
        }
        bumpTodayHistory(questionsDelta: 0, labsDelta: 1)
        SoundManager.shared.playVictory()
        HapticsManager.shared.success()
        showToast(
            isFirstTime
                ? t("Lab Discovery! +\(coinReward) Coins & +1 Berry", "实验达成！+\(coinReward) 星币 & +1 能量果")
                : t("Great experiment! +\(coinReward) Coins", "实验复现成功！+\(coinReward) 星币")
        )
        save()
    }

    func recordSprintScore(_ score: Int) {
        if score > progress.sprintBestScore {
            progress.sprintBestScore = score
        }
        let coins = score * 3
        progress.starCoins += coins
        progress.xp += score * 8
        progress.owlXP += max(4, score * 2)
        save()
    }

    func completeDailyWonder() {
        let key = todayDateKey
        guard !progress.completedDailyWonderKeys.contains(key) else { return }
        progress.completedDailyWonderKeys.insert(key)
        progress.starCoins += 20
        progress.energyBerries += 1
        progress.xp += 30
        progress.owlXP += 12
        save()
    }

    func restoreHeartFromMistakeFix() {
        if progress.hearts < progress.maxHearts {
            progress.hearts += 1
        }
        progress.starCoins += 6
        save()
    }

    func refillHeartsForFree() {
        progress.hearts = progress.maxHearts
        HapticsManager.shared.success()
        SoundManager.shared.playCoin()
        showToast(t("Hearts refilled! Ready to explore!", "体力红心已充满，继续探索奇科岛！"))
        save()
    }

    func feedOwl() {
        guard progress.energyBerries > 0 else {
            showToast(t("Earn berries by completing missions & labs!", "通关科学冒险或虚拟实验即可获得能量果！"))
            HapticsManager.shared.error()
            return
        }
        progress.energyBerries -= 1
        progress.owlXP += 22
        SoundManager.shared.playOwlHoot()
        HapticsManager.shared.success()
        showToast(t("Nova loved the berry! +22 Buddy XP", "奇奇吃得好开心！伙伴成长 +22 XP"))
        save()
    }

    func buyOrToggleAccessory(_ item: OwlAccessory) {
        if progress.ownedAccessories.contains(item.rawValue) {
            if progress.equippedAccessories.contains(item.rawValue) {
                progress.equippedAccessories.remove(item.rawValue)
            } else {
                progress.equippedAccessories.insert(item.rawValue)
            }
            SoundManager.shared.playTap()
            HapticsManager.shared.tap()
            save()
            return
        }
        guard progress.starCoins >= item.cost else {
            HapticsManager.shared.error()
            SoundManager.shared.playError()
            showToast(t("Need \(item.cost) Star Coins!", "还需要 \(item.cost) 颗星币才能解锁哦！"))
            return
        }
        progress.starCoins -= item.cost
        progress.ownedAccessories.insert(item.rawValue)
        progress.equippedAccessories.insert(item.rawValue)
        SoundManager.shared.playCoin()
        HapticsManager.shared.success()
        showToast(t("Equipped \(item.name.en)!", "已解锁并穿戴「\(item.name.zh)」！"))
        save()
    }

    func isBadgeUnlocked(_ badge: ScienceBadge) -> Bool {
        switch badge.id {
        case "first_step": return !progress.completedMissionStars.isEmpty
        case "lab_starter": return progress.completedLabs.count >= 2
        case "lab_master": return progress.completedLabs.count >= VirtualLabKind.allCases.count
        case "star_15": return progress.totalStars >= 15
        case "star_45": return progress.totalStars >= 45
        case "sprint_10": return progress.sprintBestScore >= 10
        case "streak_3": return progress.streakDays >= 3
        case "owl_evolve": return progress.owlStageIndex >= 2
        case "physics_pro": return (progress.domainCorrectCounts[ScienceDomain.physics.rawValue] ?? 0) >= 10
        case "chem_pro": return (progress.domainCorrectCounts[ScienceDomain.chemistry.rawValue] ?? 0) >= 8
        case "bio_pro": return (progress.domainCorrectCounts[ScienceDomain.biology.rawValue] ?? 0) >= 8
        case "cosmos_pro": return (progress.domainCorrectCounts[ScienceDomain.earthSpace.rawValue] ?? 0) >= 8
        default: return false
        }
    }

    func domainMastery(_ domain: ScienceDomain) -> Double {
        let total = progress.domainTotalCounts[domain.rawValue] ?? 0
        let correct = progress.domainCorrectCounts[domain.rawValue] ?? 0
        guard total > 0 else { return 0.0 }
        return min(1.0, Double(correct) / Double(max(total, 6)))
    }

    func gradeProgress(_ grade: Int) -> Double {
        let units = QuestionBank.units(for: grade)
        let missions = units.flatMap { $0.missions }
        guard !missions.isEmpty else { return 0 }
        let completed = missions.filter { (progress.completedMissionStars[$0.id] ?? 0) > 0 }.count
        return Double(completed) / Double(missions.count)
    }

    func lastSevenDaysActivity() -> [(label: String, count: Int)] {
        let cal = Calendar.current
        let map = Dictionary(uniqueKeysWithValues: progress.dailyHistory.map { ($0.dateKey, $0.questionsAnswered + $0.labsCompleted * 3) })
        let shortFormatter = DateFormatter()
        shortFormatter.dateFormat = "E"
        return (0..<7).reversed().map { offset in
            let day = cal.date(byAdding: .day, value: -offset, to: Date()) ?? Date()
            let key = Self.dateKey(for: day)
            return (shortFormatter.string(from: day), map[key] ?? 0)
        }
    }

    func resetAllProgress() {
        let lang = progress.language
        progress = PlayerProgress()
        progress.language = lang
        progress.lastActiveDateKey = todayDateKey
        save()
        showToast(t("Progress reset cleanly.", "已重置学习档案。"))
    }

    func showToast(_ message: String) {
        toastMessage = message
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.4) { [weak self] in
            if self?.toastMessage == message {
                self?.toastMessage = nil
            }
        }
    }

    private func bumpTodayHistory(questionsDelta: Int, labsDelta: Int) {
        let key = todayDateKey
        if let idx = progress.dailyHistory.firstIndex(where: { $0.dateKey == key }) {
            progress.dailyHistory[idx].questionsAnswered += questionsDelta
            progress.dailyHistory[idx].labsCompleted += labsDelta
        } else {
            progress.dailyHistory.append(
                DailyActivityRecord(dateKey: key, questionsAnswered: questionsDelta, labsCompleted: labsDelta)
            )
            if progress.dailyHistory.count > 14 {
                progress.dailyHistory.removeFirst(progress.dailyHistory.count - 14)
            }
        }
    }

    func save() {
        if let data = try? JSONEncoder().encode(progress) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }
}
