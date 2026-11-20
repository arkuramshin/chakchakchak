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
        XCTAssertEqual(order.total, chakChak.price)
        XCTAssertTrue(cart.isEmpty)
    }

    func testCheckoutNeedsAPhone() async {
        let cart = Cart(latency: .zero)
        cart.add(chakChak)
        var contact = contact
        contact.phone = "12"
        await XCTAssertThrows(CheckoutError.badPhone) { _ = try await cart.checkout(contact) }
    }

    func testDeliveryNeedsAnAddress() async {
        let cart = Cart(latency: .zero)
        cart.add(chakChak)
        var contact = contact
        contact.delivery = .courier
        await XCTAssertThrows(CheckoutError.noAddress) { _ = try await cart.checkout(contact) }
    }
}
