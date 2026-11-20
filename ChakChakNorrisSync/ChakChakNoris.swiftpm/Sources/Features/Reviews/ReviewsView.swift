import SwiftUI

/// The reviews of one pastry and a form to leave one: a rating and a few words.
struct ReviewsView: View {
    let pastry: Pastry

    @Environment(ReviewService.self) private var reviewService
    @Environment(AuthService.self) private var auth

    @State private var rating = 0
    @State private var text = ""
    @State private var isPosting = false
    @State private var errorText: String?

    var body: some View {
        let reviews = reviewService.reviews(for: pastry.id)

        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.md) {
                    SectionTitle(L("Ваш отзыв", "Your review"), subtitle: pastry.name)
                    RatingPicker(rating: $rating)
                    DSTextArea(L("Что понравилось?", "What did you like?"), text: $text)
                    if let errorText {
                        StatusText(.wrong, errorText)
                    }
                    DSButton(L("Отправить", "Send"), systemImage: "paperplane", isBusy: isPosting) {
                        Task { await post() }
                    }
                }
                .dsCard()

                VStack(alignment: .leading, spacing: Spacing.md) {
                    SectionTitle(L("Отзывы", "Reviews"), subtitle: subtitle(for: reviews))
                    if reviews.isEmpty {
                        EmptyState(title: L("Пока нет отзывов", "No reviews yet"), message: L("Расскажите первым, каков он на вкус", "Be the first to tell us how it tastes"), symbol: "text.bubble")
                    } else {
                        ForEach(reviews) { review in
                            ReviewRow(review: review)
                                .transition(.opacity)
                        }
                    }
                }
                .animation(Motion.live, value: reviews)
            }
            .padding(Spacing.md)
        }
        .background(Palette.background)
        .dsNavigationTitle(L("Отзывы", "Reviews"))
    }

    private func subtitle(for reviews: [Review]) -> String? {
        guard let average = reviewService.averageRating(for: pastry.id) else { return nil }
        let value = average.formatted(.number.precision(.fractionLength(1)).locale(AppLanguage.current.locale))
        return L("Средняя оценка \(value) · \(reviews.count)", "Average rating \(value) · \(reviews.count)")
    }

    private func post() async {
        isPosting = true
        defer { isPosting = false }
        let review = Review(pastryID: pastry.id, author: auth.user?.name ?? L("Гость", "Guest"), rating: rating, text: text)
        do {
            try await reviewService.post(review)
            rating = 0
            text = ""
            errorText = nil
        } catch {
            errorText = error.localizedDescription
        }
    }
}

/// One review: who, the stars, when and what they wrote.
struct ReviewRow: View {
    let review: Review

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                Text(review.author)
                    .font(.ds(.sm, .medium))
                    .foregroundStyle(Palette.foreground)
                Spacer()
                Text(review.date.formatted(.dateTime.day().month(.wide).locale(AppLanguage.current.locale)))
                    .font(.ds(.xs))
                    .foregroundStyle(Palette.mutedForeground)
            }
            RatingStars(rating: Double(review.rating))
            Text(review.text)
                .font(.ds(.sm))
                .foregroundStyle(Palette.foreground)
                .fixedSize(horizontal: false, vertical: true)
        }
        .dsCard()
    }
}
