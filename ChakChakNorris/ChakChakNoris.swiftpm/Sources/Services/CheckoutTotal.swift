import Foundation

enum CheckoutTotal {
    static func calculate(itemsTotal: Int, promoCode: PromoCode?, deliveryCost: Decimal = 0) -> Decimal {
        let discountPercent = Decimal(promoCode?.discountPercent ?? 0)
        var total = Decimal(itemsTotal) * (Decimal(100) - discountPercent) / Decimal(100) + deliveryCost
        var rounded = Decimal()
        NSDecimalRound(&rounded, &total, 2, .plain)
        return rounded
    }
}
