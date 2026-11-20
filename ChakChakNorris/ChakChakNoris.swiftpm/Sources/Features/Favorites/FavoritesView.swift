import SwiftUI

/// Liked items from the full menu, independent of its search and category.
struct FavoritesView: View {
    @Environment(MenuStore.self) private var menu
    @Environment(LikeStore.self) private var likes

    private let columns = [GridItem(.adaptive(minimum: 150), spacing: Spacing.md)]

    var body: some View {
        let favorites = likes.favorites(in: menu.pastries)
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.md) {
                    if menu.isLoading || !menu.hasLoaded {
                        LoadingView(L("Загружаем избранное…", "Loading favorites…"))
                    } else if favorites.isEmpty {
                        EmptyState(
                            title: L("Пока нет избранного", "No favorites yet"),
                            message: L("Отмечайте изделия сердечком в меню", "Like pastries in the menu to find them here"),
                            symbol: "heart"
                        )
                    } else {
                        LazyVGrid(columns: columns, spacing: Spacing.md) {
                            ForEach(favorites) { pastry in
                                PastryCard(pastry: pastry)
                            }
                        }
                        .transaction { $0.animation = nil }
                    }
                }
                .padding(Spacing.md)
            }
            .background(Palette.background)
            .dsNavigationTitle(L("Избранное", "Favorites"))
            .navigationDestination(for: Pastry.self) { pastry in
                PastryDetailView(pastry: pastry)
            }
            .task { await menu.load() }
        }
    }
}
