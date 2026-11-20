---
name: feature-list-objc
description: Finding the features of a Objective-C repository for the Feature list step.
---

# Feature list: Objective-C

Walk the repository from the top down with search and read. Name its features: what a user, a calling system or a test can do with this code. For each feature give a short name, one sentence and a few start files that surely belong to it. Do not place every file; the rest is placed by code links.

## Look first
- Build and manifest files: `*.xcodeproj/project.pbxproj` (targets: app, extensions, frameworks, test bundles), `*.xcworkspace`, `Podfile`, `*.podspec`, `Cartfile`, `Package.swift`.
- `Info.plist` of each target: `UIMainStoryboardFile`, `NSMainNibFile`, `UIApplicationSceneManifest`, `CFBundleURLTypes`, `NSExtensionPrincipalClass`.
- Then the top folders (`Modules/`, `Features/`, `Screens/`, `Scenes/`, `Flows/`), then the entries below.
- Skip `Pods/`, `Carthage/`, `Vendor/`, `ThirdParty/`, `build/`, `DerivedData/`.
- No build files (an SDK module inside a host app): the surface is the public headers (umbrella header, `Public/` or `include/`, `module.modulemap`); closed SDK imports you cannot open are not features.

## Entries
- App start: `main.m` with `UIApplicationMain` / `NSApplicationMain`, then `AppDelegate`, `SceneDelegate`; tab bar and side menu setup list the top features.
- UIKit screens: `UIViewController` subclasses (`*ViewController.m`, `*VC.m`, `*Controller.m`), `*.storyboard` / `*.xib` scenes with `customClass`, `IBAction` methods, `prepareForSegue:`.
- AppKit: `NSWindowController`, `NSViewController`, `NSDocument` subclasses, `MainMenu.xib` menu actions.
- System entries: `application:openURL:options:`, `continueUserActivity:`, shortcut items, push and `UNUserNotificationCenterDelegate` handlers, background fetch.
- App extensions: each `NSExtensionPrincipalClass` (widget, share, notification service, keyboard, intents, watch) is an entry.
- Module folders (VIPER, MVP, MVVM): a folder with `*Assembly` / `*Builder` / `*Router` / `*Wireframe` is one feature candidate; its controller and presenter or interactor are the entry.
- Libraries and SDKs: the public classes and facade methods a host calls (`+sharedInstance`, `-startWithConfiguration:`, delegate and block callbacks), grouped by what the caller gets.
- Hybrid bridges: `RCT_EXPORT_MODULE` / `RCT_EXPORT_METHOD`, `CDVPlugin` subclasses, `FlutterMethodChannel` and `WKScriptMessageHandler` handlers; each exported module or message name is a candidate.
- Command-line tools: `main.m` reading `argc` / `argv`; each subcommand is a candidate.
- Mixed with Swift: Swift files are entries on equal terms (a SwiftUI `View` inside `UIHostingController` is a screen); `#import "*-Swift.h"` and `*-Bridging-Header.h` show where the sides call each other.

## Project wiring
- Key-to-class maps: `NSClassFromString(@"...")`, `NSSelectorFromString`, `objc_getClass`, `instantiateViewControllerWithIdentifier:`, dictionaries like `@{@"profile": [ProfileViewController class]}`.
- Routers: `registerURL:` / `map:toController:`-style calls, URL patterns (`app://...`), route `*.plist` or `*.json` files holding class names.
- Self-registration: `+load`, `__attribute__((constructor))`, `__attribute__((section(...)))` macros that register a class or protocol at launch.
- DI and service locators: `bindProtocol:@protocol(X) toClass:`-style binding, `[container resolve:@protocol(X)]`; follow the bound class, not the protocol.
- Server-driven UI: server type string → view, cell or action-handler class maps; screens and actions with their own logic are candidates, plain display widgets are shared.
- Every registered key, route or type is a candidate entry: open the class it maps to and keep it if a user or caller can name what it does.

## Not features
- Categories (`NSString+*`, `UIView+*`), base classes (`Base*`), macros and constants headers, `*-Prefix.pch`, bridging headers.
- Models and DTOs: `*Model`, `*Entity`, `*DTO`, `*Response`, `NSManagedObject` subclasses, `*.xcdatamodeld`, Mantle or JSONModel classes.
- Generated code: `*+CoreDataProperties.*`, `*.pbobjc.*`, `*-Swift.h`, asset and string constant generators.
- Mocks, fakes and stubs (OCMock, `*Mock`, `*Fake`, `*Stub`), DI glue (assemblies, containers), analytics, logging and crash wrappers, swizzling hooks.
- Design-system views, cells, buttons, theme and font helpers.
- `*Manager`, `*Service`, `*Client`, `*Helper`, `*Utils` singletons used by many screens.
- Variants of one screen are one feature: `*V2`, `*New`, `*Legacy`, A/B or toggle branches, `~ipad` / `_iPad` xibs.
- A `.h` and its `.m` are one unit.

## Tests
- App repository: test targets (`*Tests.m`, Kiwi or Specta `*Spec.m`, `*UITests.m`) go with the feature they test; never a feature of their own.
- Test-automation repository: features are what is tested, the suites and flows (`XCTestCase` subclasses, KIF or EarlGrey flows); page objects, screen helpers, API clients, fixtures and base test cases are shared.

## Start files
- The screen controller `.m`, its own xib or storyboard scene, its own presenter, view model or interactor; or the extension principal class; or the SDK facade implementation; or the test suite file.
- Two to four files that only this feature uses.
- Never a shared service, network client, manager singleton, category, base class, `AppDelegate` or router, unless the feature lives only there.
