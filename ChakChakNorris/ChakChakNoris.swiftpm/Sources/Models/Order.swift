import Foundation

/// One line of the cart: an item and how many of it.
struct CartLine: Identifiable, Hashable {
    let pastry: Pastry
    var quantity: Int

    var id: Pastry.ID { pastry.id }
    var total: Int { pastry.price * quantity }
}

/// What the guest fills in at checkout.
struct OrderContact: Hashable {
    var name: String
    var phone: String
    var delivery: Delivery
    var address: String = ""

    enum Delivery: String, CaseIterable, Identifiable {
        case pickup = "Самовывоз"
        case courier = "Доставка"

        var id: String { rawValue }

        var title: String {
            switch self {
            case .pickup: L("Самовывоз", "Pickup")
            case .courier: L("Доставка", "Delivery")
            }
        }
    }
}

/// A placed order, as the mock backend confirms it.
struct Order: Identifiable, Hashable {
    let id: Int
    let lines: [CartLine]
    let totalAmount: Decimal
    let contact: OrderContact

    var total: Int { NSDecimalNumber(decimal: totalAmount).intValue }
}
