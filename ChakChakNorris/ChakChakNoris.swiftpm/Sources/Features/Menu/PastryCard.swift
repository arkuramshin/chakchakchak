import SwiftUI

/// One pastry in the menu grid: the picture and name open the detail, the plus adds it to the cart.
struct PastryCard: View {
    let pastry: Pastry

    @Environment(Cart.self) private var cart

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            NavigationLink(value: pastry) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    PastryPhoto(pastryID: pastry.id)
                        .frame(maxWidth: .infinity)
                    Text(pastry.name)
                        .font(.ds(.base, .medium))
                        .foregroundStyle(Palette.foreground)
                        .lineLimit(1)
                    Text(L("\(pastry.weight) г", "\(pastry.weight) g"))
                        .font(.ds(.xs))
                        .foregroundStyle(Palette.mutedForeground)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            HStack {
                Text(pastry.price.rubles)
                    .font(.ds(.sm, .medium))
                    .foregroundStyle(Palette.primary)
                Spacer()
                LikeButton(pastry: pastry)
                DSIconButton(L("Добавить \(pastry.name) в корзину", "Add \(pastry.name) to the cart"), systemImage: "plus") {
                    cart.add(pastry)
                }
            }
        }
        .dsCard(cornerRadius: 18)
    }
}
