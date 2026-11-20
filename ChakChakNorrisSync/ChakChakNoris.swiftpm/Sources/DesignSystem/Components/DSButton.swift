import SwiftUI

/// The three colours a button comes in.
enum DSButtonVariant {
    case `default`, outline, destructive
}

/// A button of the design system: one icon and one short label, `h-8`.
/// While busy, a spinner stands in the icon's place and the button does not take presses.
struct DSButton: View {
    let title: String
    let systemImage: String
    var variant: DSButtonVariant = .default
    var isBusy = false
    var fillsWidth = false
    let action: () -> Void

    init(
        _ title: String,
        systemImage: String,
        variant: DSButtonVariant = .default,
        isBusy: Bool = false,
        fillsWidth: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.variant = variant
        self.isBusy = isBusy
        self.fillsWidth = fillsWidth
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.sm) {
                if isBusy {
                    ProgressView()
                        .controlSize(.small)
                        .tint(variant.foreground)
                        .frame(width: IconSize.default, height: IconSize.default)
                } else {
                    DSIcon(systemImage)
                }
                Text(title)
                    .lineLimit(1)
            }
            .frame(maxWidth: fillsWidth ? .infinity : nil)
        }
        .buttonStyle(DSButtonStyle(variant: variant))
        .disabled(isBusy)
    }
}

/// A square button with an icon alone (`size="icon"`, 32 × 32). The label is read by VoiceOver.
struct DSIconButton: View {
    let label: String
    let systemImage: String
    var variant: DSButtonVariant = .outline
    let action: () -> Void

    init(_ label: String, systemImage: String, variant: DSButtonVariant = .outline, action: @escaping () -> Void) {
        self.label = label
        self.systemImage = systemImage
        self.variant = variant
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            DSIcon(systemImage)
        }
        .buttonStyle(DSButtonStyle(variant: variant, isSquare: true))
        .accessibilityLabel(label)
    }
}

/// An SF Symbol at the one icon size, 16 pt.
struct DSIcon: View {
    let name: String

    init(_ name: String) {
        self.name = name
    }

    var body: some View {
        Image(systemName: name)
            .resizable()
            .scaledToFit()
            .frame(width: IconSize.default, height: IconSize.default)
    }
}

struct DSButtonStyle: ButtonStyle {
    var variant: DSButtonVariant
    var isSquare = false

    func makeBody(configuration: Configuration) -> some View {
        DSButtonBody(configuration: configuration, variant: variant, isSquare: isSquare)
    }
}

private struct DSButtonBody: View {
    let configuration: ButtonStyleConfiguration
    let variant: DSButtonVariant
    let isSquare: Bool

    @Environment(\.isEnabled) private var isEnabled

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: Radius.md)
        configuration.label
            .font(.ds(.sm, .medium))
            .foregroundStyle(variant.foreground)
            .padding(.horizontal, isSquare ? Spacing.none : Spacing.md)
            .frame(width: isSquare ? ControlHeight.default : nil, height: ControlHeight.default)
            .background(variant.background, in: shape)
            .overlay {
                if variant == .outline {
                    shape.strokeBorder(Palette.border, lineWidth: 1)
                }
            }
            .contentShape(shape)
            .opacity(isEnabled ? (configuration.isPressed ? 0.8 : 1) : 0.5)
    }
}

private extension DSButtonVariant {
    var foreground: Color {
        switch self {
        case .default: Palette.primaryForeground
        case .outline: Palette.foreground
        case .destructive: Palette.destructive
        }
    }

    /// A state colour is never a solid fill except the primary button: destructive is its `/10` tint.
    var background: Color {
        switch self {
        case .default: Palette.primary
        case .outline: Palette.background
        case .destructive: Palette.destructive.opacity(Palette.tint)
        }
    }
}
