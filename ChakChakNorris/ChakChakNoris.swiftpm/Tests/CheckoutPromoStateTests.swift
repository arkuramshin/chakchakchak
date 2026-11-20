import XCTest
@testable import ChakChakNoris

final class CheckoutPromoStateTests: XCTestCase {
    private let date = Date(timeIntervalSince1970: 1_767_225_600)

    func testApplyingAnotherValidCodeReplacesTheFirst() {
        let first = PromoCode(code: "FIRST", discountPercent: 10, expiresAt: .distantFuture)
        let second = PromoCode(code: "SECOND", discountPercent: 20, expiresAt: .distantFuture)
        let validate: (String, Date) -> PromoCode? = { code, _ in
            [first, second].first { $0.code == code }
        }
        var state = CheckoutPromoState()
        state.apply(first.code, at: date, validate: validate)
        state.apply(second.code, at: date, validate: validate)

        XCTAssertEqual(state.applied, second)
        XCTAssertNil(state.error)
        XCTAssertEqual(CheckoutTotal.calculate(itemsTotal: 100, promoCode: state.applied), Decimal(80))
    }

    func testRejectedCodesKeepAppliedCodeAndShowError() throws {
        let valid = try XCTUnwrap(PromoCodeService.validate("BAKERY10", at: date))
        for input in ["UNKNOWN", "EXPIRED10"] {
            var state = CheckoutPromoState()
            state.apply(valid.code, at: date)
            state.apply(input, at: date)

            XCTAssertEqual(state.applied, valid)
            XCTAssertEqual(state.error, "This promo code has expired")
            XCTAssertEqual(CheckoutTotal.calculate(itemsTotal: 100, promoCode: state.applied), Decimal(90))
        }
    }

    func testSuccessfulApplicationClearsPreviousError() {
        var state = CheckoutPromoState()
        state.apply("UNKNOWN", at: date)
        state.apply("BAKERY10", at: date)

        XCTAssertEqual(state.applied?.code, "BAKERY10")
        XCTAssertNil(state.error)
    }
}
