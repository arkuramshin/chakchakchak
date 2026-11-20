import XCTest
@testable import ChakChakNoris

@MainActor
final class ReviewServiceTests: XCTestCase {
    func testPostAddsReview() async throws {
        let service = ReviewService(reviews: [], latency: .zero)
        try await service.post(Review(pastryID: "chak-chak", author: "Алсу", rating: 5, text: "Чудесно"))
        XCTAssertEqual(service.reviews(for: "chak-chak").count, 1)
        XCTAssertEqual(service.averageRating(for: "chak-chak"), 5)
    }

    func testAverageRating() async throws {
        let service = ReviewService(reviews: [], latency: .zero)
        try await service.post(Review(pastryID: "medovik", author: "А", rating: 5, text: "Да"))
        try await service.post(Review(pastryID: "medovik", author: "Б", rating: 2, text: "Сладко"))
        XCTAssertEqual(service.averageRating(for: "medovik"), 3.5)
        XCTAssertNil(service.averageRating(for: "napoleon"))
    }

    func testEmptyTextIsRefused() async {
        let service = ReviewService(reviews: [], latency: .zero)
        await XCTAssertThrows(ReviewError.emptyText) {
            try await service.post(Review(pastryID: "chak-chak", author: "Алсу", rating: 4, text: "  "))
        }
    }

    func testRatingOutOfRangeIsRefused() async {
        let service = ReviewService(reviews: [], latency: .zero)
        await XCTAssertThrows(ReviewError.noRating) {
            try await service.post(Review(pastryID: "chak-chak", author: "Алсу", rating: 0, text: "Вкусно"))
        }
    }
}
