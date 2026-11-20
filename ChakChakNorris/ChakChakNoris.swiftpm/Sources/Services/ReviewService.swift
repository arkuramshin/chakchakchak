import Foundation
import Observation

/// Reviews of the pastries, kept in memory.
@MainActor
@Observable
final class ReviewService {
    private(set) var all: [Review]

    private let latency: Duration

    init(reviews: [Review] = MockMenu.reviews, latency: Duration = .milliseconds(400)) {
        self.all = reviews
        self.latency = latency
    }

    /// The reviews of one pastry, newest first.
    func reviews(for pastryID: Pastry.ID) -> [Review] {
        all.filter { $0.pastryID == pastryID }.sorted { $0.date > $1.date }
    }

    /// The average rating, or nil while nobody has rated the pastry.
    func averageRating(for pastryID: Pastry.ID) -> Double? {
        let ratings = reviews(for: pastryID).map(\.rating)
        guard !ratings.isEmpty else { return nil }
        return Double(ratings.reduce(0, +)) / Double(ratings.count)
    }

    func post(_ review: Review) async throws {
        guard (1...5).contains(review.rating) else { throw ReviewError.noRating }
        guard !review.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { throw ReviewError.emptyText }
        try await Task.sleep(for: latency)
        all.append(review)
    }
}

enum ReviewError: LocalizedError, Equatable {
    case noRating
    case emptyText

    var errorDescription: String? {
        switch self {
        case .noRating: L("Поставьте оценку от 1 до 5", "Give a rating from 1 to 5")
        case .emptyText: L("Напишите пару слов о вкусе", "Write a few words about the taste")
        }
    }
}
