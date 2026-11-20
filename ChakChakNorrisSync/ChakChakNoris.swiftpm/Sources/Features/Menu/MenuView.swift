import SwiftUI

/// The menu: category chips over a grid of pastries.
struct MenuView: View {
    @Environment(MenuStore.self) private var menu

    private let columns = [GridItem(.adaptive(minimum: 150), spacing: Spacing.md)]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.md) {
                    CategoryBar(selected: menu.category) { menu.category = $0 }

                    if menu.isLoading {
                        LoadingView(L("Загружаем меню…", "Loading the menu…"))
                    } else if menu.visible.isEmpty {
                        EmptyState(title: L("Здесь пока пусто", "Nothing here yet"), message: L("Загляните в другую категорию", "Try another category"))
                    } else {
                        LazyVGrid(columns: columns, spacing: Spacing.md) {
                            ForEach(menu.visible) { pastry in
                                PastryCard(pastry: pastry)
                            }
                        }
                        // The grid swaps at once: an animated swap slid the cards and made the screen jump.
                        .transaction { $0.animation = nil }
                    }
                }
                .padding(Spacing.md)
            }
            .background(Palette.background)
            .dsNavigationTitle("ChakChakNoris")
            .navigationDestination(for: Pastry.self) { pastry in
                PastryDetailView(pastry: pastry)
            }
            .task { await menu.load() }
        }
    }
}
