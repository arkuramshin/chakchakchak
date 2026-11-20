import XCTest
@testable import ChakChakNoris

@MainActor
final class MenuStoreTests: XCTestCase {
    func testLoadFillsTheMenu() async {
        let menu = MenuStore(latency: .zero)
        XCTAssertFalse(menu.hasLoaded)
        await menu.load()
        XCTAssertEqual(menu.pastries.count, MockMenu.pastries.count)
        XCTAssertFalse(menu.isLoading)
        XCTAssertTrue(menu.hasLoaded)
    }

    func testEmptyMenuHasFinishedLoading() async {
        let menu = MenuStore(source: [], latency: .zero)
        XCTAssertFalse(menu.hasLoaded)

        await menu.load()

        XCTAssertTrue(menu.hasLoaded)
        XCTAssertFalse(menu.isLoading)
        XCTAssertTrue(menu.pastries.isEmpty)
    }

    func testCategoryFilter() async {
        let menu = MenuStore(latency: .zero)
        await menu.load()
        menu.category = .sweets
        XCTAssertFalse(menu.visible.isEmpty)
        XCTAssertTrue(menu.visible.allSatisfy { $0.category == .sweets })
        menu.category = nil
        XCTAssertEqual(menu.visible.count, menu.pastries.count)
    }

    func testSearchMatchesNameInCurrentLanguage() async {
        let menu = MenuStore(latency: .zero)
        await menu.load()
        let pastry = MockMenu.pastries[0]
        menu.query = pastry.name
        XCTAssertTrue(menu.visible.contains(pastry))
        menu.query = "\u{1}no such pastry"
        XCTAssertTrue(menu.visible.isEmpty)
    }

    func testEveryCategoryHasItems() async {
        for category in Pastry.Category.allCases {
            XCTAssertTrue(MockMenu.pastries.contains { $0.category == category }, "\(category) is empty")
        }
    }

    func testIDsAreUnique() async {
        let ids = MockMenu.pastries.map(\.id)
        XCTAssertEqual(Set(ids).count, ids.count)
    }
}
