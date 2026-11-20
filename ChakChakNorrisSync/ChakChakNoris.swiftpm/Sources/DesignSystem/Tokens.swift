import SwiftUI

// The values of ChakChak's web face (App/packaging/ui/ds/styles/globals.css, light `:root`), as Swift tokens.
// Screens write colours, spacing, radii and sizes only through these names.

/// The light palette. The app has no dark mode.
enum Palette {
    static let background = Color(hex: 0xFBF7EF)
    static let foreground = Color(hex: 0x3D3427)
    static let card = Color(hex: 0xFFFDF7)
    static let primary = Color(hex: 0x8A5E1F)
    static let primaryForeground = Color(hex: 0xFFFDF7)
    static let muted = Color(hex: 0xF3E7CF)
    static let mutedForeground = Color(hex: 0x706657)
    static let destructive = Color(hex: 0x9B4034)
    static let border = Color(hex: 0xEADFCC)
    static let input = Color(hex: 0x9A8763)
    static let warning = Color(hex: 0x885A43)
    static let success = Color(hex: 0x4A6B50)
    /// The Hive's gold: honeycomb cells and honey.
    static let hiveGold = Color(hex: 0xB8863B)
    /// The one frame of a region.
    static let regionBorder = Color(hex: 0xD4C09A)
    /// The fill around and between regions, a subtle step below the ground.
    static let surround = Color(hex: 0xF4EEE3)
    /// The ground of code-like text.
    static let code = Color(hex: 0xF7F0E2)

    /// The one alpha the web face uses for a state colour's tint (`bg-primary/10`).
    static let tint = 0.1
}

/// Spacing steps 0, 1, 2, 4, 6 of the web face: 0, 4, 8, 16, 24 pt.
enum Spacing {
    static let none: CGFloat = 0
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
}

/// Radii from `--radius` 0.625rem = 10 pt.
enum Radius {
    static let base: CGFloat = 10
    static let md: CGFloat = base * 0.8
    static let lg: CGFloat = base
    static let xl: CGFloat = base * 1.4
}

/// Heights of controls: default `h-8`, small `h-7`.
enum ControlHeight {
    static let `default`: CGFloat = 32
    static let small: CGFloat = 28
}

/// Icons are `size-4` everywhere; a Hive cell's icon is a third of the cell.
enum IconSize {
    static let `default`: CGFloat = 16
    static func inCell(of side: CGFloat) -> CGFloat { side * 0.33 }
}

/// The Hive's clock (`ds/hive/timing.ts`) and the one live-update time (`liveMs`).
enum Motion {
    /// `cubic-bezier(.45,0,.2,1)`, the easing of the Hive's entrance.
    static func scene(_ seconds: Double) -> Animation {
        .timingCurve(0.45, 0, 0.2, 1, duration: seconds)
    }

    /// A cell coming in.
    static let appear = scene(0.45)
    /// The pause between two cells coming in.
    static let appearStagger = 0.07
    /// A screen handing over to the next one.
    static let nav = scene(0.25)
    /// An element of a list coming in or going.
    static let live = Animation.easeOut(duration: 0.2)
}

extension Color {
    /// A colour from 0xRRGGBB.
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
