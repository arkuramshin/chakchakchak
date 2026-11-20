// swift-tools-version: 5.9

// An app package in the Swift Playgrounds format: Xcode and Swift Playgrounds open it as an iOS app, no .xcodeproj needed.

import PackageDescription
import AppleProductTypes

let package = Package(
    name: "ChakChakNoris",
    defaultLocalization: "ru",
    platforms: [
        .iOS("17.0")
    ],
    products: [
        .iOSApplication(
            name: "ChakChakNoris",
            targets: ["ChakChakNoris"],
            bundleIdentifier: "app.chakchaknoris.ChakChakNoris",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .coffee),
            accentColor: .presetColor(.brown),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "ChakChakNoris",
            dependencies: ["ChakChakNorisFonts", "ChakChakNorisPhotos"],
            path: "Sources"
        ),
        .target(
            name: "ChakChakNorisFonts",
            path: "FontResources",
            resources: [
                .process("Fonts")
            ]
        ),
        .target(
            name: "ChakChakNorisPhotos",
            path: "PhotoResources",
            resources: [
                .process("Photos")
            ]
        ),
        .testTarget(
            name: "ChakChakNorisTests",
            dependencies: ["ChakChakNoris"],
            path: "Tests"
        )
    ]
)
