import Foundation

struct PromoCode: Equatable {
    let code: String
    let discountPercent: Int
    let expiresAt: Date
}

/// A local catalog of test promo codes.
enum PromoCodeService {
    private static let codes = [
        PromoCode(code: "BAKERY10", discountPercent: 10, expiresAt: Date(timeIntervalSince1970: 4_102_444_800)),
        PromoCode(code: "EXPIRED10", discountPercent: 10, expiresAt: Date(timeIntervalSince1970: 1_577_836_800))
    ]

    static func validate(_ code: String, at date: Date) -> PromoCode? {
        codes.first { $0.code == code && date < $0.expiresAt }
    }
}
