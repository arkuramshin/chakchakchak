import SwiftUI
import ChakChakNorisFonts
import CoreText

// Inter for text and controls, JetBrains Mono for code-like fields (both OFL, bundled in FontResources/Fonts).
// Sizes xs, sm, base, lg and weights normal, medium, as on the web face. Body text is `sm`.

enum TextSize {
    case xs, sm, base, lg

    var points: CGFloat {
        switch self {
        case .xs: 12
        case .sm: 14
        case .base: 16
        case .lg: 18
        }
    }

    /// The Dynamic Type style the size scales with.
    var textStyle: Font.TextStyle {
        switch self {
        case .xs: .caption
        case .sm: .subheadline
        case .base: .body
        case .lg: .headline
        }
    }
}

enum TextWeight {
    case normal, medium
}

extension Font {
    /// Inter at a design-system size and weight.
    static func ds(_ size: TextSize = .sm, _ weight: TextWeight = .normal) -> Font {
        .custom(weight == .medium ? "Inter-Medium" : "Inter-Regular", size: size.points, relativeTo: size.textStyle)
    }

    /// JetBrains Mono, for codes and other code-like text.
    static func dsMono(_ size: TextSize = .sm, _ weight: TextWeight = .normal) -> Font {
        .custom(weight == .medium ? "JetBrainsMono-Medium" : "JetBrainsMono-Regular", size: size.points, relativeTo: size.textStyle)
    }
}

enum Typography {
    static let fontFiles = ["Inter-Regular", "Inter-Medium", "JetBrainsMono-Regular", "JetBrainsMono-Medium"]

    /// Registers the bundled fonts once at launch. A font that fails to load falls back to the system font.
    static func registerFonts() {
        for name in fontFiles {
            let url = FontBundle.bundle.url(forResource: name, withExtension: "ttf")
                ?? FontBundle.bundle.url(forResource: name, withExtension: "ttf", subdirectory: "Fonts")
            guard let url else { continue }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }
}
