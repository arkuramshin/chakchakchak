import Foundation
import Observation

/// The menu: loads the items and filters them by kind.
@MainActor
@Observable
final class MenuStore {
    private(set) var pastries: [Pastry] = []
    private(set) var isLoading = false
    private(set) var hasLoaded = false
    /// nil shows every kind.
    var category: Pastry.Category?
    /// Text to look for in the name or description; empty matches everything.
    var query = ""

    private let source: [Pastry]
    private let latency: Duration

    init(source: [Pastry] = MockMenu.pastries, latency: Duration = .milliseconds(600)) {
        self.source = source
        self.latency = latency
    }

    /// The items the chosen kind and search text show.
    var visible: [Pastry] {
        let needle = query.trimmingCharacters(in: .whitespaces)
        return pastries.filter { pastry in
            (category == nil || pastry.category == category)
                && (needle.isEmpty
                    || pastry.name.localizedCaseInsensitiveContains(needle)
                    || pastry.summary.localizedCaseInsensitiveContains(needle))
        }
    }

    func load() async {
        guard !hasLoaded, !isLoading else { return }
        isLoading = true
        defer { isLoading = false }
        try? await Task.sleep(for: latency)
        pastries = source
        hasLoaded = true
    }

    func pastry(id: Pastry.ID) -> Pastry? {
        pastries.first { $0.id == id }
    }
}
