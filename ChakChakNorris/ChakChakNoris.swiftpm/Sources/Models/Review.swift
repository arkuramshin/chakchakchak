import Foundation

/// A guest's review of one pastry.
struct Review: Identifiable, Hashable {
    let id: UUID
    let pastryID: Pastry.ID
    let author: String
    /// From 1 to 5.
    let rating: Int
    let text: String
    let date: Date

    init(id: UUID = UUID(), pastryID: Pastry.ID, author: String, rating: Int, text: String, date: Date = .now) {
        self.id = id
        self.pastryID = pastryID
        self.author = author
        self.rating = rating
        self.text = text
        self.date = date
    }
}
