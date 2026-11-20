# ChakChakNoris

ChakChakNoris is an iOS app for a Tatar bakery, in SwiftUI. It is the example app of the ChakChak promo video: real, short Swift that ChakChak maps and writes specs for. The interface is in Russian (default) and English: switch in Profile, or on the sign-in screen (`AppLanguage`, `L(ru, en)`).

## Open and run

The app is a Swift Playgrounds app package, `ChakChakNoris.swiftpm`: `Package.swift` declares an `.iOSApplication` product (`AppleProductTypes`), so it needs no `.xcodeproj`.

- Xcode 16 or later on macOS: open `ChakChakNoris.swiftpm`, pick an iOS 17+ simulator, Run. The unit tests run with Product › Test (target `ChakChakNorisTests`).
- Swift Playgrounds 4.4 or later on iPad or Mac should open the same folder (not tried; Playgrounds does not run XCTest, and if it refuses the `.testTarget`, drop that target from `Package.swift`).
- Demo account: `guest@chakchaknoris.app` / `chakchak`. Password recovery shows the «mailed» code on screen.

It builds and runs on the iOS Simulator with Xcode 26 and its unit tests pass.

## What it does

| Feature | Screens | Service |
|---|---|---|
| Sign in by email and password | `LoginView` | `AuthService.signIn(email:password:)` |
| Password recovery: email, code from the mail, new password | `ResetPasswordView` («Забыли пароль?» in `LoginView`) | `AuthService.requestReset(email:)`, `verifyCode(_:email:)`, `updatePassword(_:email:)` |
| Menu with a category filter and an item page | `MenuView`, `CategoryBar`, `PastryCard`, `PastryDetailView` | `MenuStore.load()`, `MenuStore.category` |
| Device-local likes and a Favorites tab | `LikeButton`, `FavoritesView`, `PastryCard`, `PastryDetailView` | `LikeStore.toggle(_:)`, `LikeStore.favorites(in:)`, shared `MenuStore.load()` |
| Reviews of a pastry: a rating and a text | `ReviewsView` | `ReviewService.post(_:)` |
| Cart and a simple checkout | `CartView`, `CheckoutView` | `Cart.add(_:)`, `remove(_:)`, `checkout(_:)` |

The menu holds 21 pastries in four categories: Татарская (чак-чак, эчпочмак, бәлеш, перемяч, кыстыбый, губадия, талкыш калеве, баурсак, кош теле), Русская (ватрушка, сочник, блины, тульский пряник, сырники), Торты (медовик, наполеон, птичье молоко) and Пироги (расстегай, кулебяка, курник, пирожки). Each has a name, a short description, a price in ₽, a weight and a drawn picture: there are no photos.

The menu, authentication, reviews and checkout are mocked in memory (`MockData/MockMenu.swift` and the services): no network, a short `Task.sleep` stands in for the backend's latency. Every service is an `@Observable` class on the main actor, injected through the SwiftUI environment from `ChakChakNorisApp`; mock backend calls are `async`.

`LikeStore` shares likes throughout the app and saves them on this device in `UserDefaults`, as Boolean values under the existing `pastryLike.<id>` keys. Missing values mean unliked. It reads saved choices without a data migration and keeps open screens up to date when the defaults change. These saved likes are separate from the mocked service data.

The Favorites tab opens `FavoritesView`, which shows liked items from the shared full menu in menu order, independently of the menu's search and category. Saved IDs absent from the current menu stay saved without producing cards. The tab, loading and empty states follow the selected Russian or English language, and cards open the same pastry details as in Menu.

## Layout

```
ChakChakNoris.swiftpm/
  Package.swift
  Sources/
    App/            ChakChakNorisApp (@main), RootView and MainTabView, SplashView
    DesignSystem/   Tokens, Typography, Components/ (buttons, fields, Hexagon, HiveCluster, chips, illustrations)
    Features/       Auth/, Menu/, Favorites/, Reviews/, Cart/, Profile/
    Models/         Pastry, Review, User, Order
    Services/       AuthService, MenuStore, LikeStore, ReviewService, Cart
    MockData/       MockMenu
    ../FontResources/Fonts Inter and JetBrains Mono (OFL), registered at launch
  Tests/            one XCTest file per service
```

## Design system

The app wears ChakChak's web face in its light theme only (`App/packaging/ui/ds/styles/globals.css` `:root`, `/mnt/project-files/STYLES.md`); there is no dark mode. Screens write colours, spacing, radii, sizes and fonts only through `DesignSystem/`:

- `Palette`: the light values (background `#fbf7ef`, foreground `#3d3427`, card `#fffdf7`, primary `#8a5e1f`, muted `#f3e7cf`, hive-gold `#b8863b`, region-border `#d4c09a`, surround `#f4eee3`, code, warning, success, destructive, border, input). A state colour is a fill only as its `/10` tint.
- `Spacing` 0/4/8/16/24, `Radius` 10 pt with md 8, lg 10, xl 14, `ControlHeight` 32/28, `IconSize` 16.
- Type: Inter at xs/sm/base/lg (12/14/16/18 pt, scaling with Dynamic Type), weights normal and medium; JetBrains Mono for code-like text (the recovery code). The static Regular and Medium TTFs are bundled under the SIL Open Font License (texts beside them) and registered with Core Text at launch; if a face does not load, the system font stands in.
- `DSButton` (`default`, `outline`, `destructive`; one icon and one word, 32 pt), `DSIconButton` (32 × 32), `DSTextField`, `StatusText` (the state map's icons and colours), `SectionTitle`, `LoadingView`, `EmptyState`.
- The Hive: `Hexagon` is the flat-topped cell of the Hive's lattice. `HiveCluster` is a seven-cell flower that flips in cell by cell with the Hive's entrance easing (`cubic-bezier(.45,0,.2,1)`, 450 ms, 70 ms apart); it is the splash, the brand mark and the empty states. Category chips are stretched cells (`HexChip`) and every pastry is drawn inside a cell (`PastryIllustration`).

## Notes

- The product and the name inside the app are both ChakChakNoris (bundle id `app.chakchaknoris.ChakChakNoris`); the home-screen icon is a Playgrounds placeholder. «Бәлеш» is only a pastry on the menu.
