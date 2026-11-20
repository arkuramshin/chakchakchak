import XCTest
import Observation
@testable import ChakChakNoris

@MainActor
final class LikeStoreTests: XCTestCase {
    private func makeDefaults() -> UserDefaults {
        let suiteName = "LikeStoreTests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        addTeardownBlock { defaults.removePersistentDomain(forName: suiteName) }
        return defaults
    }

    func testMissingValueIsUnlikedWithoutWritingADefault() async {
        let defaults = makeDefaults()
        let likes = LikeStore(defaults: defaults)

        XCTAssertFalse(likes.isLiked("chak-chak"))
        XCTAssertNil(defaults.object(forKey: "pastryLike.chak-chak"))
    }

    func testExistingBooleanChoicesArePreserved() async {
        let defaults = makeDefaults()
        defaults.set(true, forKey: "pastryLike.chak-chak")
        defaults.set(false, forKey: "pastryLike.echpochmak")
        let likes = LikeStore(defaults: defaults)

        XCTAssertTrue(likes.isLiked("chak-chak"))
        XCTAssertFalse(likes.isLiked("echpochmak"))
        XCTAssertEqual(defaults.object(forKey: "pastryLike.chak-chak") as? Bool, true)
        XCTAssertEqual(defaults.object(forKey: "pastryLike.echpochmak") as? Bool, false)
    }

    func testTogglesWriteBooleanChoicesToTheExistingKeys() async {
        let defaults = makeDefaults()
        let likes = LikeStore(defaults: defaults)

        likes.toggle("chak-chak")
        XCTAssertTrue(likes.isLiked("chak-chak"))
        XCTAssertEqual(defaults.object(forKey: "pastryLike.chak-chak") as? Bool, true)

        likes.toggle("chak-chak")
        XCTAssertFalse(likes.isLiked("chak-chak"))
        XCTAssertEqual(defaults.object(forKey: "pastryLike.chak-chak") as? Bool, false)
    }

    func testNewStoreRestoresSavedChoices() async {
        let defaults = makeDefaults()
        let likes = LikeStore(defaults: defaults)
        likes.toggle("chak-chak")
        likes.toggle("echpochmak")
        likes.toggle("echpochmak")

        let restored = LikeStore(defaults: defaults)
        XCTAssertTrue(restored.isLiked("chak-chak"))
        XCTAssertFalse(restored.isLiked("echpochmak"))
        XCTAssertEqual(defaults.object(forKey: "pastryLike.echpochmak") as? Bool, false)
    }

    func testStoreTogglesNotifyObservers() async {
        let likes = LikeStore(defaults: makeDefaults())

        for expected in [true, false] {
            let changed = expectation(description: "Observed store toggle to \(expected)")
            withObservationTracking {
                _ = likes.isLiked("chak-chak")
            } onChange: {
                changed.fulfill()
            }

            likes.toggle("chak-chak")
            await fulfillment(of: [changed], timeout: 2)
            XCTAssertEqual(likes.isLiked("chak-chak"), expected)
        }
    }

    func testDirectDefaultsWritesRefreshObservedLikes() async {
        let defaults = makeDefaults()
        let likes = LikeStore(defaults: defaults)

        for expected in [true, false] {
            let changed = expectation(description: "Observed defaults write of \(expected)")
            withObservationTracking {
                _ = likes.isLiked("chak-chak")
            } onChange: {
                changed.fulfill()
            }

            defaults.set(expected, forKey: "pastryLike.chak-chak")
            await fulfillment(of: [changed], timeout: 2)
            XCTAssertEqual(likes.isLiked("chak-chak"), expected)
        }
    }

    func testRemovingADefaultRefreshesTheObservedLike() async {
        let defaults = makeDefaults()
        defaults.set(true, forKey: "pastryLike.chak-chak")
        let likes = LikeStore(defaults: defaults)
        let changed = expectation(description: "Observed removed default")
        withObservationTracking {
            _ = likes.isLiked("chak-chak")
        } onChange: {
            changed.fulfill()
        }

        defaults.removeObject(forKey: "pastryLike.chak-chak")
        await fulfillment(of: [changed], timeout: 2)
        XCTAssertFalse(likes.isLiked("chak-chak"))
    }

    func testFavoritesIncludeOnlyLikedMenuItemsInMenuOrder() async {
        let menu = MenuStore(latency: .zero)
        await menu.load()
        let likes = LikeStore(defaults: makeDefaults())
        likes.toggle(menu.pastries[2].id)
        likes.toggle(menu.pastries[0].id)

        XCTAssertEqual(likes.favorites(in: menu.pastries), [menu.pastries[0], menu.pastries[2]])
    }

    func testMenuFiltersDoNotChangeFavorites() async {
        let menu = MenuStore(latency: .zero)
        await menu.load()
        let likes = LikeStore(defaults: makeDefaults())
        let pastry = menu.pastries[0]
        likes.toggle(pastry.id)

        menu.category = Pastry.Category.allCases.first { $0 != pastry.category }
        menu.query = "\u{1}no such pastry"
        XCTAssertTrue(menu.visible.isEmpty)
        XCTAssertEqual(likes.favorites(in: menu.pastries), [pastry])

        menu.category = nil
        menu.query = ""
        XCTAssertEqual(likes.favorites(in: menu.pastries), [pastry])
    }

    func testLikesAbsentFromTheMenuStaySavedWithoutFavorites() async {
        let defaults = makeDefaults()
        defaults.set(true, forKey: "pastryLike.absent-from-menu")
        let likes = LikeStore(defaults: defaults)
        let menu = MenuStore(latency: .zero)
        await menu.load()

        XCTAssertTrue(likes.favorites(in: menu.pastries).isEmpty)
        XCTAssertEqual(defaults.object(forKey: "pastryLike.absent-from-menu") as? Bool, true)
        XCTAssertTrue(LikeStore(defaults: defaults).isLiked("absent-from-menu"))
    }

    func testRemovingTheLastLikeUpdatesObservedFavorites() async {
        let menu = MenuStore(latency: .zero)
        await menu.load()
        let likes = LikeStore(defaults: makeDefaults())
        likes.toggle(menu.pastries[0].id)
        let changed = expectation(description: "Observed favorites removal")
        withObservationTracking {
            _ = likes.favorites(in: menu.pastries)
        } onChange: {
            changed.fulfill()
        }

        likes.toggle(menu.pastries[0].id)
        await fulfillment(of: [changed], timeout: 2)
        XCTAssertTrue(likes.favorites(in: menu.pastries).isEmpty)
    }
}
