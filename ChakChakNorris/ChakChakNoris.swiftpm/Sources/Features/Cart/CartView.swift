import SwiftUI

/// The cart: its lines, the total and the way to checkout.
struct CartView: View {
    @Environment(Cart.self) private var cart

    @State private var showsCheckout = false

    var body: some View {
        NavigationStack {
            Group {
                if cart.isEmpty {
                    EmptyState(title: L("Корзина пуста", "Your cart is empty"), message: L("Загляните в меню — чак-чак уже ждёт", "Look at the menu — chak-chak is waiting"), symbol: "bag")
                } else {
                    ScrollView {
                        VStack(spacing: Spacing.md) {
                            ForEach(cart.lines) { line in
                                CartLineRow(line: line)
                            }
                            HStack {
                                Text(L("Итого", "Total"))
                                    .font(.ds(.base, .medium))
                                Spacer()
                                Text(cart.total.rubles)
                                    .font(.ds(.lg, .medium))
                            }
                            .foregroundStyle(Palette.foreground)
                            DSButton(L("Оформить", "Check out"), systemImage: "checkmark.circle", fillsWidth: true) {
                                showsCheckout = true
                            }
                        }
                        .padding(Spacing.md)
                        .animation(Motion.live, value: cart.lines)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Palette.background)
            .dsNavigationTitle(L("Корзина", "Cart"))
            .navigationDestination(isPresented: $showsCheckout) {
                CheckoutView()
            }
        }
    }
}

/// One line: the pastry, its price and the stepper.
struct CartLineRow: View {
    let line: CartLine

    var body: some View {
        HStack(spacing: Spacing.md) {
            PastryPhoto(pastryID: line.pastry.id)
                .frame(width: 56)
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text(line.pastry.name)
                    .font(.ds(.sm, .medium))
                    .foregroundStyle(Palette.foreground)
                Text(line.total.rubles)
                    .font(.ds(.sm))
                    .foregroundStyle(Palette.mutedForeground)
            }
            Spacer()
            QuantityStepper(pastry: line.pastry)
        }
        .dsCard()
    }
}
