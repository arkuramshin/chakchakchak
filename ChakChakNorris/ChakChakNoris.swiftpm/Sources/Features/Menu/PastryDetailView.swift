import SwiftUI

/// One pastry: the picture, what it is, the price, the cart and the way to its reviews.
struct PastryDetailView: View {
    let pastry: Pastry

    @Environment(Cart.self) private var cart
    @Environment(ReviewService.self) private var reviewService

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                PastryPhoto(pastryID: pastry.id)
                    .frame(maxWidth: 280)
                    .frame(maxWidth: .infinity)

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionTitle(pastry.name, subtitle: L("\(pastry.category.title) · \(pastry.weight) г", "\(pastry.category.title) · \(pastry.weight) g"))
                    Text(pastry.summary)
                        .font(.ds(.sm))
                        .foregroundStyle(Palette.foreground)
                        .fixedSize(horizontal: false, vertical: true)
                }

                HStack {
                    Text(pastry.price.rubles)
                        .font(.ds(.lg, .medium))
                        .foregroundStyle(Palette.primary)
                    Spacer()
                    LikeButton(pastry: pastry)
                    if cart.quantity(of: pastry) > 0 {
                        QuantityStepper(pastry: pastry)
                    } else {
                        DSButton(L("Добавить", "Add"), systemImage: "bag.badge.plus") {
                            cart.add(pastry)
                        }
                    }
                }
                .animation(Motion.live, value: cart.quantity(of: pastry))

                NavigationLink {
                    ReviewsView(pastry: pastry)
                } label: {
                    ReviewsSummary(
                        average: reviewService.averageRating(for: pastry.id),
                        count: reviewService.reviews(for: pastry.id).count
                    )
                }
                .buttonStyle(.plain)
            }
            .padding(Spacing.md)
        }
        .background(Palette.background)
        .dsNavigationTitle(pastry.name)
    }
}

/// The row that leads to the reviews: the stars and how many there are.
private struct ReviewsSummary: View {
    let average: Double?
    let count: Int

    var body: some View {
        HStack(spacing: Spacing.sm) {
            if let average {
                RatingStars(rating: average)
                Text(average.formatted(.number.precision(.fractionLength(1)).locale(AppLanguage.current.locale)))
                    .font(.ds(.sm, .medium))
                    .foregroundStyle(Palette.foreground)
            } else {
                Text(L("Пока без оценок", "No ratings yet"))
                    .font(.ds(.sm))
                    .foregroundStyle(Palette.mutedForeground)
            }
            Spacer()
            Text(L("Отзывы · \(count)", "Reviews · \(count)"))
                .font(.ds(.sm, .medium))
                .foregroundStyle(Palette.primary)
            DSIcon("chevron.right")
                .foregroundStyle(Palette.mutedForeground)
        }
        .dsCard()
        .contentShape(Rectangle())
    }
}
