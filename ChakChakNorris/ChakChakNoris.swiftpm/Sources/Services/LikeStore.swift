import Foundation
import Observation

/// Likes saved on this device, shared by cards, details and favorites.
@MainActor
@Observable
final class LikeStore {
    private var likedIDs: Set<Pastry.ID>
    private let defaults: UserDefaults
    private static let keyPrefix = "pastryLike."
    @ObservationIgnored private var defaultsObserver: NSObjectProtocol?

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.likedIDs = Self.savedIDs(in: defaults)
        // Another defaults instance can write to the same suite.
        defaultsObserver = NotificationCenter.default.addObserver(
            forName: UserDefaults.didChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in self?.refresh() }
        }
    }

    deinit {
        if let defaultsObserver {
            NotificationCenter.default.removeObserver(defaultsObserver)
        }
    }

    func isLiked(_ pastryID: Pastry.ID) -> Bool {
        likedIDs.contains(pastryID)
    }

    func favorites(in pastries: [Pastry]) -> [Pastry] {
        pastries.filter { isLiked($0.id) }
    }

    func toggle(_ pastryID: Pastry.ID) {
        let key = Self.keyPrefix + pastryID
        defaults.set(!defaults.bool(forKey: key), forKey: key)
        refresh()
    }

    private func refresh() {
        let saved = Self.savedIDs(in: defaults)
        guard saved != likedIDs else { return }
        likedIDs = saved
    }

    private static func savedIDs(in defaults: UserDefaults) -> Set<Pastry.ID> {
        Set(defaults.dictionaryRepresentation().keys.compactMap { key in
            guard key.hasPrefix(keyPrefix), defaults.bool(forKey: key) else { return nil }
            return String(key.dropFirst(keyPrefix.count))
        })
    }
}
