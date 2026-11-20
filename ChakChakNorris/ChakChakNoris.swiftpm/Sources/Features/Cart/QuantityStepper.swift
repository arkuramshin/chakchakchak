import SwiftUI

/// Minus, the count, plus: how many of a pastry the cart holds.
struct QuantityStepper: View {
    let pastry: Pastry

    @Environment(Cart.self) private var cart

    var body: some View {
        HStack(spacing: Spacing.sm) {
            DSIconButton(L("Убрать одну", "Remove one"), systemImage: "minus") {
                cart.remove(pastry)
            }
            Text("\(cart.quantity(of: pastry))")
                .font(.ds(.sm, .medium))
                .monospacedDigit()
                .foregroundStyle(Palette.foreground)
                .frame(minWidth: Spacing.lg)
            DSIconButton(L("Добавить ещё", "Add one more"), systemImage: "plus") {
                cart.add(pastry)
            }
        }
    }
}
