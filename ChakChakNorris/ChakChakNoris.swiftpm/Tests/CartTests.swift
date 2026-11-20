import XCTest
@testable import ChakChakNoris

@MainActor
final class CartTests: XCTestCase {
    private let chakChak = MockMenu.pastries[0]
    private let echpochmak = MockMenu.pastries[1]
    private let contact = OrderContact(name: "Алсу", phone: "+7 900 123-45-67", delivery: .pickup)

    func testAddAndRemove() async {
        let cart = Cart(latency: .zero)
        cart.add(chakChak)
        cart.add(chakChak)
        cart.add(echpochmak)
        XCTAssertEqual(cart.count, 3)
        XCTAssertEqual(cart.total, chakChak.price * 2 + echpochmak.price)

        cart.remove(echpochmak)
        XCTAssertEqual(cart.quantity(of: echpochmak), 0)
        XCTAssertEqual(cart.lines.count, 1)
    }

    func testCheckoutEmptiesTheCart() async throws {
        let cart = Cart(latency: .zero)
        cart.add(chakChak)
        let order = try await cart.checkout(contact)
        XCTAssertEqual(order.totalAmount, Decimal(chakChak.price))
        XCTAssertTrue(cart.isEmpty)
    }

    func testCheckoutNeedsAPhone() async {
        let cart = Cart(latency: .zero)
        cart.add(chakChak)
        var contact = contact
        contact.phone = "12"
        await XCTAssertThrows(CheckoutError.badPhone) { _ = try await cart.checkout(contact) }
        XCTAssertEqual(cart.quantity(of: chakChak), 1)
    }

    func testDeliveryNeedsAnAddress() async {
        let cart = Cart(latency: .zero)
        cart.add(chakChak)
        var contact = contact
        contact.delivery = .courier
        await XCTAssertThrows(CheckoutError.noAddress) { _ = try await cart.checkout(contact) }
        XCTAssertEqual(cart.quantity(of: chakChak), 1)
    }

    func testCheckoutPreservesKopecks() async throws {
        let cart = Cart(latency: .zero)
        let pastry = try XCTUnwrap(MockMenu.pastries.first { $0.price == 95 })
        let promo = try XCTUnwrap(PromoCodeService.validate("BAKERY10", at: Date(timeIntervalSince1970: 1_700_000_000)))
        cart.add(pastry)

        let order = try await cart.checkout(contact, promoCode: promo)

        XCTAssertEqual(order.totalAmount, Decimal(string: "85.50"))
        XCTAssertEqual(order.lines, [CartLine(pastry: pastry, quantity: 1)])
        XCTAssertTrue(cart.isEmpty)
    }

    func testCheckoutUsesLinesChangedDuringWait() async throws {
        let cart = Cart(latency: .milliseconds(200))
        let promo = try XCTUnwrap(PromoCodeService.validate("BAKERY10", at: Date(timeIntervalSince1970: 1_700_000_000)))
        cart.add(chakChak)
        let checkout = Task { try await cart.checkout(contact, promoCode: promo) }
        try await Task.sleep(for: .milliseconds(30))
        cart.add(echpochmak)
        cart.remove(chakChak)

        let order = try await checkout.value

        XCTAssertEqual(order.lines, [CartLine(pastry: echpochmak, quantity: 1)])
        XCTAssertEqual(order.totalAmount, Decimal(108))
        XCTAssertTrue(cart.isEmpty)
    }

    func testCancellationLeavesCartUnchanged() async throws {
        let cart = Cart(latency: .seconds(1))
        cart.add(chakChak)
        let checkout = Task { try await cart.checkout(contact) }
        try await Task.sleep(for: .milliseconds(30))
        checkout.cancel()
        do {
            _ = try await checkout.value
            XCTFail("Expected cancellation")
        } catch is CancellationError {
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
        XCTAssertEqual(cart.quantity(of: chakChak), 1)
        let order = try await cart.checkout(contact)
        XCTAssertEqual(order.id, 1001)
    }

    func testCheckoutNeedsAName() async {
        let cart = Cart(latency: .zero)
        cart.add(chakChak)
        var contact = contact
        contact.name = "  "
        await XCTAssertThrows(CheckoutError.noName) { _ = try await cart.checkout(contact) }
        XCTAssertEqual(cart.quantity(of: chakChak), 1)
    }

    func testCheckoutRejectsEmptyCart() async {
        let cart = Cart(latency: .zero)
        await XCTAssertThrows(CheckoutError.emptyCart) { _ = try await cart.checkout(contact) }
        XCTAssertTrue(cart.isEmpty)
    }

}
