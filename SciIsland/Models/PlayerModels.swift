import Foundation

enum OwlAccessory: String, Codable, CaseIterable, Identifiable {
    case goggles
    case telescope
    case leafCape
    case teslaCrown
    case labCoat
    case atomHalo

    var id: String { rawValue }

    var name: LText {
        switch self {
        case .goggles: return LText("Brass Goggles", "黄铜护目镜")
        case .telescope: return LText("Pocket Telescope", "星空望远镜")
        case .leafCape: return LText("Botanist Cape", "翡翠自然披风")
        case .teslaCrown: return LText("Spark Antenna", "闪电科学冠")
        case .labCoat: return LText("Starry Lab Coat", "星辰实验袍")
        case .atomHalo: return LText("Golden Atom Halo", "黄金原子光环")
        }
    }

    var icon: String {
        switch self {
        case .goggles: return "eyeglasses"
        case .telescope: return "binoculars.fill"
        case .leafCape: return "leaf.fill"
        case .teslaCrown: return "bolt.fill"
        case .labCoat: return "sparkles"
        case .atomHalo: return "atom"
        }
    }

    var cost: Int {
        switch self {
        case .goggles: return 0
        case .telescope: return 35
        case .leafCape: return 55
        case .teslaCrown: return 80
        case .labCoat: return 110
        case .atomHalo: return 150
        }
    }
}

struct ScienceBadge: Identifiable, Hashable {
    let id: String
    let title: LText
    let subtitle: LText
    let icon: String
    let colorHex: UInt
}

struct DailyActivityRecord: Codable, Hashable {
    let dateKey: String
    var questionsAnswered: Int
    var labsCompleted: Int
}

struct PlayerProgress: Codable {
    var language: AppLanguage = .en
    var selectedGrade: Int = 1
    var xp: Int = 0
    var starCoins: Int = 45
    var energyBerries: Int = 3
    var hearts: Int = 5
    var maxHearts: Int = 5
    var streakDays: Int = 1
    var lastActiveDateKey: String = ""
    var completedMissionStars: [String: Int] = [:]
    var completedLabs: Set<String> = []
    var mistakeQuestionIDs: [String] = []
    var domainCorrectCounts: [String: Int] = [:]
    var domainTotalCounts: [String: Int] = [:]
    var dailyHistory: [DailyActivityRecord] = []
    var sprintBestScore: Int = 0
    var completedDailyWonderKeys: Set<String> = []
    var owlXP: Int = 20
    var ownedAccessories: Set<String> = [OwlAccessory.goggles.rawValue]
    var equippedAccessories: Set<String> = [OwlAccessory.goggles.rawValue]
    var voiceReadAloud: Bool = false

    var owlStageIndex: Int {
        switch owlXP {
        case ..<60: return 0
        case ..<150: return 1
        case ..<300: return 2
        case ..<520: return 3
        default: return 4
        }
    }

    var owlStageTitle: LText {
        switch owlStageIndex {
        case 0: return LText("Curious Hatchling", "好奇雏枭")
        case 1: return LText("Lab Apprentice", "实验小学徒")
        case 2: return LText("Field Naturalist", "野外博物家")
        case 3: return LText("Prism Alchemist", "棱镜炼金师")
        default: return LText("Galactic Polymath", "银河科学王")
        }
    }

    var nextStageThreshold: Int {
        switch owlStageIndex {
        case 0: return 60
        case 1: return 150
        case 2: return 300
        case 3: return 520
        default: return 800
        }
    }

    var totalStars: Int {
        completedMissionStars.values.reduce(0, +)
    }

    var totalAnswered: Int {
        domainTotalCounts.values.reduce(0, +)
    }

    var totalCorrect: Int {
        domainCorrectCounts.values.reduce(0, +)
    }
}
