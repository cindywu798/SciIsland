import Foundation

enum AppLanguage: String, Codable, CaseIterable, Identifiable {
    case en = "en"
    case zhHans = "zh-Hans"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .en: return "English"
        case .zhHans: return "简体中文"
        }
    }

    var shortBadge: String {
        switch self {
        case .en: return "EN"
        case .zhHans: return "中"
        }
    }

    var speechCode: String {
        switch self {
        case .en: return "en-US"
        case .zhHans: return "zh-CN"
        }
    }

    var toggled: AppLanguage {
        self == .en ? .zhHans : .en
    }
}

struct LText: Codable, Hashable {
    let en: String
    let zh: String

    init(_ en: String, _ zh: String) {
        self.en = en
        self.zh = zh
    }

    func value(_ lang: AppLanguage) -> String {
        lang == .zhHans ? zh : en
    }
}
