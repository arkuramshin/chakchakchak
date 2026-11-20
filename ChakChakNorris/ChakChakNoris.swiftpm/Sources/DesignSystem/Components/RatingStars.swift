import SwiftUI

/// Five stars in the Hive's gold, filled up to the rating.
struct RatingStars: View {
    let rating: Double

    var body: some View {
        HStack(spacing: Spacing.xs) {
            ForEach(1...5, id: \.self) { star in
                DSIcon(symbol(for: star))
            }
        }
        .foregroundStyle(Palette.hiveGold)
        .accessibilityElement()
        .accessibilityLabel(L("Оценка \(rating.formatted(.number.precision(.fractionLength(0...1)).locale(AppLanguage.current.locale))) из 5", "Rating \(rating.formatted(.number.precision(.fractionLength(0...1)).locale(AppLanguage.current.locale))) out of 5"))
    }

    private func symbol(for star: Int) -> String {
        if rating >= Double(star) { return "star.fill" }
        if rating >= Double(star) - 0.5 { return "star.leadinghalf.filled" }
        return "star"
    }
}

/// Five stars to press: the guest's rating, 1 to 5 (0 while none is chosen).
struct RatingPicker: View {
    @Binding var rating: Int

    var body: some View {
        HStack(spacing: Spacing.xs) {
            ForEach(1...5, id: \.self) { star in
                Button {
                    rating = star
                } label: {
                    DSIcon(star <= rating ? "star.fill" : "star")
                        .frame(width: ControlHeight.default, height: ControlHeight.default)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .foregroundStyle(Palette.hiveGold)
                .accessibilityLabel(L("\(star) из 5", "\(star) out of 5"))
            }
        }
    }
}
