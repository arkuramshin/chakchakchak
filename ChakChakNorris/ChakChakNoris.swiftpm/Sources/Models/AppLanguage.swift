import Foundation

/// The two languages of the app. Russian is the default; the guest switches in the profile or on the sign-in screen.
enum AppLanguage: String, CaseIterable, Identifiable {
    case ru, en

    /// The `UserDefaults` / `@AppStorage` key that holds the choice.
    static let storageKey = "appLanguage"

    /// The language chosen now (Russian while nothing is saved).
    static var current: AppLanguage {
        UserDefaults.standard.string(forKey: storageKey).flatMap(AppLanguage.init(rawValue:)) ?? .ru
    }

    var id: String { rawValue }

    var title: String {
        switch self {
        case .ru: "Русский"
        case .en: "English"
        }
    }

    var locale: Locale {
        switch self {
        case .ru: Locale(identifier: "ru_RU")
        case .en: Locale(identifier: "en_US")
        }
    }
}

/// Picks the text for the current app language.
func L(_ ru: String, _ en: String) -> String {
    AppLanguage.current == .ru ? ru : en
}
