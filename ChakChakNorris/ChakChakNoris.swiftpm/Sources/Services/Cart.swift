import Foundation
import Observation

/// The cart and a mock checkout.
@MainActor
@Observable
final class Cart {
    private(set) var lines: [CartLine] = []

    private let latency: Duration
    private var nextOrderNumber = 1001

    init(latency: Duration = .milliseconds(700)) {
        self.latency = latency
    }

    var count: Int { lines.reduce(0) { $0 + $1.quantity } }
    var total: Int { lines.reduce(0) { $0 + $1.total } }
    var isEmpty: Bool { lines.isEmpty }

    func add(_ pastry: Pastry) {
        if let index = lines.firstIndex(where: { $0.id == pastry.id }) {
            lines[index].quantity += 1
        } else {
            lines.append(CartLine(pastry: pastry, quantity: 1))
        }
    }

    /// Takes one away; the line goes when none is left.
    func remove(_ pastry: Pastry) {
        guard let index = lines.firstIndex(where: { $0.id == pastry.id }) else { return }
        lines[index].quantity -= 1
        if lines[index].quantity == 0 {
            lines.remove(at: index)
        }
    }

    func quantity(of pastry: Pastry) -> Int {
        lines.first { $0.id == pastry.id }?.quantity ?? 0
    }

    /// Places the order with the mock backend and empties the cart.
    func checkout(_ contact: OrderContact, promoCode: PromoCode? = nil) async throws -> Order {
        guard !lines.isEmpty else { throw CheckoutError.emptyCart }
        guard !contact.name.trimmingCharacters(in: .whitespaces).isEmpty else { throw CheckoutError.noName }
        guard contact.phone.filter(\.isNumber).count >= 10 else { throw CheckoutError.badPhone }
        if contact.delivery == .courier, contact.address.trimmingCharacters(in: .whitespaces).isEmpty {
            throw CheckoutError.noAddress
        }
        try await Task.sleep(for: latency)
        let orderLines = lines
        let itemsTotal = orderLines.reduce(0) { $0 + $1.total }
        let totalAmount = CheckoutTotal.calculate(itemsTotal: itemsTotal, promoCode: promoCode)
        let order = Order(id: nextOrderNumber, lines: orderLines, totalAmount: totalAmount, contact: contact)
        nextOrderNumber += 1
        lines = []
        return order
    }
}

enum CheckoutError: LocalizedError, Equatable {
    case emptyCart
    case noName
    case badPhone
    case noAddress

    var errorDescription: String? {
        switch self {
        case .emptyCart: L("Корзина пуста", "The cart is empty")
        case .noName: L("Укажите имя", "Enter your name")
        case .badPhone: L("Проверьте номер телефона", "Check the phone number")
        case .noAddress: L("Укажите адрес доставки", "Enter the delivery address")
        }
    }
}
