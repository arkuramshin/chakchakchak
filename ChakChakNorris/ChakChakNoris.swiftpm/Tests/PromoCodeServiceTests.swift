import XCTest
@testable import ChakChakNoris

final class PromoCodeServiceTests: XCTestCase {
    private let date = Date(timeIntervalSince1970: 1_767_225_600)

    func testValidCodeIsAccepted() throws {
        let promo = try XCTUnwrap(PromoCodeService.validate("BAKERY10", at: date))
        XCTAssertEqual(promo.code, "BAKERY10")
        XCTAssertEqual(promo.discountPercent, 10)
    }

    func testUnknownCodeIsRejected() {
        XCTAssertNil(PromoCodeService.validate("UNKNOWN", at: date))
    }

    func testExpiredCodeIsRejected() {
        XCTAssertNil(PromoCodeService.validate("EXPIRED10", at: date))
    }

    func testCodeExpiresAtItsDeadline() throws {
        let promo = try XCTUnwrap(PromoCodeService.validate("BAKERY10", at: date))
        XCTAssertNotNil(PromoCodeService.validate(promo.code, at: promo.expiresAt.addingTimeInterval(-1)))
        XCTAssertNil(PromoCodeService.validate(promo.code, at: promo.expiresAt))
    }
}
