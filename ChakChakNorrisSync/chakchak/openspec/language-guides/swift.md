---
name: feature-list-swift
description: Finding the features of a Swift repository for the Feature list step.
---

# Feature list: Swift

Walk the repository from the top down with search and read. Name its features: what a user, a calling system or a test can do with this code. For each feature give a short name, one sentence and a few start files that surely belong to it. Do not place every file; the rest is placed by code links.

## Look first
- Manifests: `*.xcodeproj`/`*.xcworkspace` (targets), `Package.swift` (products, targets), `Podfile`, `Cartfile`, `project.yml` (XcodeGen), `Project.swift` (Tuist).
- Each app, extension, framework or package target is its own area; read its folder names before opening files.
- Local packages or modules named per feature (`Features/X`, `Modules/X`) usually hold one feature each; `Core`, `Common`, `Shared`, `Networking`, `DesignSystem` modules hold none.
- No manifest and no `@main` (SDK module inside a host app): read the top folders, then the `public`/`open` types and the facade the host calls (`start`, `configure`, `makeViewController`).
- Binary frameworks (`*.xcframework`) and imports with no source here are outside; name only features whose source is in scope.

## Where features show up
- App entry: `@main` `App`, `UIApplicationDelegate`, `SceneDelegate`, `Info.plist` (URL schemes, scenes, extensions); follow them to the first screens; the entry itself is not a feature.
- UIKit: `UIViewController` subclasses, `*.storyboard`/`*.xib` scenes and segues, coordinators that push or present them. Objective-C `*.m` controllers in mixed projects count the same.
- SwiftUI: screen-level `View`s reached from `WindowGroup`, `TabView`, `NavigationStack`/`navigationDestination`, `.sheet`, `.fullScreenCover`.
- Architecture units (VIPER, VIP, MVVM+Coordinator, TCA `@Reducer`): a module's View, ViewModel/Presenter/Interactor/Reducer, Router and Builder go together in one feature.
- A flow of several screens with one goal (onboarding, checkout) is one feature; a screen with its own goal reached from many places is its own feature.
- System entries: `onOpenURL`/`application(_:open:options:)` deep links, push handlers, `AppIntent`, widgets (`Widget`, `TimelineProvider`), app extensions, App Clips, watchOS/macOS targets.
- macOS: `NSWindowController`, `NSViewController`, `CommandMenu`/`NSMenuItem` actions, `Settings` scene, status-bar items.
- Libraries and SDK modules: the public API a caller uses; each public entry type or group of facade methods is a feature.
- Server-side Swift (Vapor, Hummingbird): `routes.swift`, `app.get/post`, `RouteCollection.boot`; each resource or endpoint group is a feature. CLI: each `ParsableCommand` and subcommand.

## Project-specific wiring
- Find maps and registries: dictionaries from a string or enum key to a type or builder, `switch route { case .x: XViewController() }`, `NSClassFromString`, storyboard identifiers.
- DI and module registration: `container.register`, `Assembly` classes, `register { }` blocks, module or plugin lists, router and deep-link tables.
- Server-driven UI: a factory from a server type key to a screen, block or action handler; a block with its own logic is a feature, a plain visual component is not.
- Each registered item is a candidate entry: open it and decide.
- Search a registry key across the repo; the same string often names the screen in JSON, plist or server keys.

## Not a feature
- Helpers, utilities, formatters, `extension` files (`UIView+X.swift`, `String+Extensions.swift`).
- Base classes (`BaseViewController`, `BaseViewModel`) and protocols with no flow of their own.
- Models, DTOs, `Codable` structs, Core Data and SwiftData entities, mappers.
- Network clients, API layers, storage, keychain, shared services and managers.
- Generated code: R.swift, SwiftGen (`L10n`, `Asset`), Sourcery, `*.generated.swift`, protobuf/GraphQL/OpenAPI output, `Pods/`, `Carthage/`, `.build/`.
- Mocks, fakes, stubs, `#Preview`/`PreviewProvider`, sample data.
- DI glue: assemblies, containers, composition roots, app setup code.
- Analytics, logging, crash-reporting and feature-flag wrappers.
- Design system: reusable buttons, cells, colors, fonts, theme, UI components.
- Child views, cells and child view controllers of one screen belong to that screen.
- Versions and toggle variants of one screen (`ProfileViewControllerV2`, a new checkout behind a flag) are one feature.

## Tests
- App repository: `*Tests`, `*UITests` and snapshot tests go with the feature they test; never name a test target as a feature.
- Test-automation repository (XCUITest, API test suites): the features are what is tested, each `XCTestCase` class, `@Suite` or flow area.
- There, page or screen objects, robots, API clients, fixtures, base test cases and helpers are shared, not features.

## Start files
- The screen, endpoint or command handler and its own logic: View or ViewController, its ViewModel/Presenter/Interactor/Reducer, its Router or Builder.
- For a library: the public entry type and its own implementation.
- A few files that only this feature uses; when unsure, give fewer.
- Never a shared service, network client, model, base class or design-system file.
