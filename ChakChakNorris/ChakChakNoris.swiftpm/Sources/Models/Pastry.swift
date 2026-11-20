import Foundation

/// One item of the menu.
struct Pastry: Identifiable, Hashable {
    let id: String
    let nameRU: String
    let nameEN: String
    let summaryRU: String
    let summaryEN: String
    /// Price in rubles.
    let price: Int
    /// Weight in grams.
    let weight: Int
    let category: Category

    /// The name in the current app language.
    var name: String { L(nameRU, nameEN) }
    /// The description in the current app language.
    var summary: String { L(summaryRU, summaryEN) }
}

extension Pastry {
    /// The kind of pastry the menu filter groups by.
    enum Category: String, CaseIterable, Identifiable {
        case smallPies
        case bigPies
        case sweets
        case cakes
        case pancakes

        var id: String { rawValue }

        var title: String {
            switch self {
            case .smallPies: L("Пирожки", "Hand pies")
            case .bigPies: L("Пироги", "Pies")
            case .sweets: L("Сладости", "Sweets")
            case .cakes: L("Торты", "Cakes")
            case .pancakes: L("Блины и сырники", "Pancakes")
            }
        }
    }
}

extension Int {
    /// The price as the menu prints it: «1 290 ₽».
    var rubles: String {
        "\(formatted(.number.locale(Locale(identifier: "ru_RU")))) ₽"
    }
}
