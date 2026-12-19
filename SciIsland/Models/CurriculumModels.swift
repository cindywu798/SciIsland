import Foundation

enum ScienceDomain: String, Codable, CaseIterable, Identifiable {
    case physics = "physics"
    case chemistry = "chemistry"
    case biology = "biology"
    case earthSpace = "earthSpace"

    var id: String { rawValue }

    var title: LText {
        switch self {
        case .physics: return LText("Physics & Forces", "物质与力学")
        case .chemistry: return LText("Matter & Chem", "变化与化学")
        case .biology: return LText("Life & Biology", "生命科学")
        case .earthSpace: return LText("Earth & Cosmos", "地球与宇宙")
        }
    }

    var shortTitle: LText {
        switch self {
        case .physics: return LText("Physics", "物理")
        case .chemistry: return LText("Chemistry", "化学")
        case .biology: return LText("Biology", "生物")
        case .earthSpace: return LText("Cosmos", "天文")
        }
    }

    var icon: String {
        switch self {
        case .physics: return "bolt.fill"
        case .chemistry: return "flask.fill"
        case .biology: return "leaf.fill"
        case .earthSpace: return "globe.americas.fill"
        }
    }

    var hex: UInt {
        switch self {
        case .physics: return 0xF59E0B
        case .chemistry: return 0x0D9488
        case .biology: return 0x10B981
        case .earthSpace: return 0x4F46E5
        }
    }
}

enum VisualAidKind: String, Codable, Hashable {
    case seedSprout
    case magnetPoles
    case statesOfMatter
    case waterCycle
    case leverBalance
    case electricCircuit
    case prismLight
    case foodChain
    case photosynthesis
    case earthLayers
    case moonPhases
    case solarOrbit
    case soundWave
    case phScale
}

enum MissionRole: String, Codable, Hashable {
    case explore
    case labCheck
    case boss

    var badge: LText {
        switch self {
        case .explore: return LText("Explore", "探索")
        case .labCheck: return LText("Lab Trial", "实验")
        case .boss: return LText("Boss Quiz", "试炼")
        }
    }

    var sfSymbol: String {
        switch self {
        case .explore: return "magnifyingglass"
        case .labCheck: return "flask.fill"
        case .boss: return "crown.fill"
        }
    }
}

struct ScienceQuestion: Identifiable, Codable, Hashable {
    let id: String
    let grade: Int
    let unitIndex: Int
    let domain: ScienceDomain
    let prompt: LText
    let options: [LText]
    let correctIndex: Int
    let hint: LText
    let explanation: LText
    let visualAid: VisualAidKind
    let visualParam: Int
}

struct ScienceMission: Identifiable, Hashable {
    let id: String
    let grade: Int
    let unitIndex: Int
    let missionIndex: Int
    let role: MissionRole
    let domain: ScienceDomain
    let title: LText
    let subtitle: LText
    let questionIDs: [String]
}

struct ScienceUnit: Identifiable, Hashable {
    let id: String
    let grade: Int
    let unitIndex: Int
    let domain: ScienceDomain
    let title: LText
    let subtitle: LText
    let missions: [ScienceMission]
}

struct ScienceGradeInfo: Identifiable, Hashable {
    let id: Int
    let gradeLabel: LText
    let islandName: LText
    let summary: LText
    let icon: String
    let primaryHex: UInt
    let deepHex: UInt
    let softHex: UInt
}

struct DailyWonder: Identifiable, Hashable {
    let id: String
    let domain: ScienceDomain
    let title: LText
    let fact: LText
    let question: ScienceQuestion
}
