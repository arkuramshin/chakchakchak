import XCTest
@testable import ChakChakNoris

final class CheckoutTotalTests: XCTestCase {
    private func promo(_ percent: Int) -> PromoCode {
        PromoCode(code: "TEST", discountPercent: percent, expiresAt: .distantFuture)
    }

    func testWithoutPromoCode() {
        XCTAssertEqual(CheckoutTotal.calculate(itemsTotal: 125, promoCode: nil), Decimal(125))
    }

    func testDiscountAppliesOnlyToItems() {
        XCTAssertEqual(CheckoutTotal.calculate(itemsTotal: 200, promoCode: promo(10), deliveryCost: 50), Decimal(230))
    }

    func testHalfKopeckRoundsUpAfterAddingDelivery() {
        let deliveryCost = Decimal(string: "0.005")!
        let expected = Decimal(string: "0.91")!
        XCTAssertEqual(CheckoutTotal.calculate(itemsTotal: 1, promoCode: promo(10), deliveryCost: deliveryCost), expected)
    }

    func testDeliveryWithoutPromoCode() {
        XCTAssertEqual(CheckoutTotal.calculate(itemsTotal: 125, promoCode: nil, deliveryCost: 50), Decimal(175))
    }
}
