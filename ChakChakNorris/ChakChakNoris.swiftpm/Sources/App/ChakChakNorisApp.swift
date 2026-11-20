import SwiftUI

/// «Бәлеш», a Tatar bakery. The services live here and reach every screen through the environment.
@main
struct ChakChakNorisApp: App {
    @State private var auth = AuthService()
    @State private var menu = MenuStore()
    @State private var likes = LikeStore()
    @State private var reviews = ReviewService()
    @State private var cart = Cart()
    @State private var showsSplash = true
    @AppStorage(AppLanguage.storageKey) private var language = AppLanguage.ru

    init() {
        Typography.registerFonts()
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                if showsSplash {
                    SplashView { showsSplash = false }
                        .transition(.opacity)
                } else {
                    RootView()
                        .transition(.opacity)
                }
            }
            .animation(Motion.nav, value: showsSplash)
            .environment(auth)
            .environment(menu)
            .environment(likes)
            .environment(reviews)
            .environment(cart)
            .environment(\.locale, language.locale)
            .id(language)
            .tint(Palette.primary)
            .preferredColorScheme(.light)
        }
    }
}
