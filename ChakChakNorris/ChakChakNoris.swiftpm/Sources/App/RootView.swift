import SwiftUI

/// Sign-in first; the bakery once the guest is in.
struct RootView: View {
    @Environment(AuthService.self) private var auth

    var body: some View {
        ZStack {
            if auth.isSignedIn {
                MainTabView()
                    .transition(.opacity)
            } else {
                LoginView()
                    .transition(.opacity)
            }
        }
        .animation(Motion.nav, value: auth.isSignedIn)
    }
}

/// The four tabs of the bakery.
struct MainTabView: View {
    enum Tab: String {
        case menu, favorites, cart, profile
    }

    @Environment(Cart.self) private var cart
    /// Kept in the scene, so a language switch, which rebuilds the whole tree, leaves the guest on the same tab.
    @SceneStorage("selectedTab") private var selection = Tab.menu

    var body: some View {
        TabView(selection: $selection) {
            MenuView()
                .tabItem { Label(L("Меню", "Menu"), systemImage: "square.grid.2x2") }
                .tag(Tab.menu)
            FavoritesView()
                .tabItem { Label(L("Избранное", "Favorites"), systemImage: "heart") }
                .tag(Tab.favorites)
            CartView()
                .tabItem { Label(L("Корзина", "Cart"), systemImage: "bag") }
                .badge(cart.count)
                .tag(Tab.cart)
            ProfileView()
                .tabItem { Label(L("Профиль", "Profile"), systemImage: "person.crop.circle") }
                .tag(Tab.profile)
        }
    }
}
