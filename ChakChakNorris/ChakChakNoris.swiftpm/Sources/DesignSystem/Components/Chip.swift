import SwiftUI

/// A choice in a row of chips, drawn as a rounded pill. The chosen one takes the primary's tint and edge.
struct Chip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.ds(.sm, .medium))
                .foregroundStyle(isSelected ? Palette.primary : Palette.foreground)
                .padding(.horizontal, Spacing.md + Spacing.xs)
                .frame(height: ControlHeight.default)
                .background(isSelected ? Palette.primary.opacity(Palette.tint) : Palette.card, in: Capsule())
                .overlay { Capsule().strokeBorder(isSelected ? Palette.primary : Palette.regionBorder, lineWidth: 1) }
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
