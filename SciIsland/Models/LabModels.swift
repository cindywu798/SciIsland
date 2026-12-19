import Foundation

enum VirtualLabKind: String, Codable, CaseIterable, Identifiable {
    case circuit
    case matterPh
    case lever
    case cosmos
    case optics

    var id: String { rawValue }

    var title: LText {
        switch self {
        case .circuit: return LText("Circuit Lab", "电路实验室")
        case .matterPh: return LText("Matter & pH Lab", "物态与酸碱")
        case .lever: return LText("Lever Balance", "杠杆天平")
        case .cosmos: return LText("Cosmos & Moon", "星空与月相")
        case .optics: return LText("Prism Optics", "三棱镜光学")
        }
    }

    var subtitle: LText {
        switch self {
        case .circuit: return LText("Conductors, voltage & bulb brightness", "导体测试、串联电压与灯泡亮度")
        case .matterPh: return LText("Molecular states & pH indicator beaker", "水分子三态热运动与酸碱指示剂")
        case .lever: return LText("Torque equilibrium & mechanical advantage", "力臂力矩平衡与省力杠杆挑战")
        case .cosmos: return LText("8 planets & interactive lunar phases", "太阳系八大行星与 360° 月相模拟")
        case .optics: return LText("Rainbow dispersion & RGB light mixing", "三棱镜色散彩虹与光的三原色混合")
        }
    }

    var domain: ScienceDomain {
        switch self {
        case .circuit, .lever, .optics: return .physics
        case .matterPh: return .chemistry
        case .cosmos: return .earthSpace
        }
    }

    var icon: String {
        switch self {
        case .circuit: return "bolt.circle.fill"
        case .matterPh: return "flask.fill"
        case .lever: return "scalemass.fill"
        case .cosmos: return "moon.stars.fill"
        case .optics: return "sun.max.fill"
        }
    }

    var accentHex: UInt {
        switch self {
        case .circuit: return 0xF59E0B
        case .matterPh: return 0x0D9488
        case .lever: return 0x10B981
        case .cosmos: return 0x4F46E5
        case .optics: return 0xEC4899
        }
    }
}

enum CircuitMaterial: String, CaseIterable, Identifiable {
    case copperWire
    case ironNail
    case graphiteLead
    case saltwater
    case rubberEraser
    case woodStick

    var id: String { rawValue }

    var name: LText {
        switch self {
        case .copperWire: return LText("Copper Wire", "铜导线")
        case .ironNail: return LText("Iron Nail", "铁钉")
        case .graphiteLead: return LText("Graphite Lead", "铅笔芯(石墨)")
        case .saltwater: return LText("Saltwater", "浓盐水")
        case .rubberEraser: return LText("Rubber Eraser", "橡皮擦")
        case .woodStick: return LText("Dry Wood", "干木棒")
        }
    }

    /// Relative conductance 0.0 (insulator) ... 1.0 (ideal conductor)
    var conductance: Double {
        switch self {
        case .copperWire: return 1.0
        case .ironNail: return 0.88
        case .graphiteLead: return 0.62
        case .saltwater: return 0.48
        case .rubberEraser: return 0.0
        case .woodStick: return 0.0
        }
    }

    var isConductor: Bool { conductance > 0 }

    var badgeColorHex: UInt {
        switch self {
        case .copperWire: return 0xD97706
        case .ironNail: return 0x64748B
        case .graphiteLead: return 0x334155
        case .saltwater: return 0x0284C7
        case .rubberEraser: return 0xF43F5E
        case .woodStick: return 0x92400E
        }
    }
}

struct PhSubstance: Identifiable, Hashable {
    let id: String
    let name: LText
    let ph: Double
    let colorHex: UInt
    let note: LText
}

struct PlanetFact: Identifiable, Hashable {
    let id: String
    let name: LText
    let orbitRadiusFraction: Double
    let size: Double
    let angularSpeed: Double
    let colorHex: UInt
    let hasRings: Bool
    let distanceAU: String
    let gravityRatio: String
    let funFact: LText
}
