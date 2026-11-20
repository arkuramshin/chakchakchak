import SwiftUI

/// A section's head: one line of title (`base`, medium) and at most one muted line under it.
struct SectionTitle: View {
    let title: String
    var subtitle: String?

    init(_ title: String, subtitle: String? = nil) {
        self.title = title
        self.subtitle = subtitle
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Text(title)
                .font(.ds(.base, .medium))
                .foregroundStyle(Palette.foreground)
            if let subtitle {
                Text(subtitle)
                    .font(.ds(.sm))
                    .foregroundStyle(Palette.mutedForeground)
            }
        }
        .lineLimit(1)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

extension View {
    /// A card: the card fill, the border and the `xl` radius, 16 pt inside.
    func dsCard(cornerRadius: CGFloat = Radius.xl) -> some View {
        let shape = RoundedRectangle(cornerRadius: cornerRadius)
        return padding(Spacing.md)
            .background(Palette.card, in: shape)
            .overlay { shape.strokeBorder(Palette.border, lineWidth: 1) }
    }

    /// A screen's title in the navigation bar, in Inter `lg` medium on the page ground.
    func dsNavigationTitle(_ title: String) -> some View {
        navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(title)
                        .font(.ds(.lg, .medium))
                        .foregroundStyle(Palette.foreground)
                }
            }
            .toolbarBackground(Palette.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
    }
}

/// A list or page on its way: a spinner and its word.
struct LoadingView: View {
    let text: String

    init(_ text: String) {
        self.text = text
    }

    var body: some View {
        HStack(spacing: Spacing.sm) {
            ProgressView()
                .tint(Palette.primary)
            Text(text)
                .font(.ds(.sm))
                .foregroundStyle(Palette.mutedForeground)
        }
        .frame(maxWidth: .infinity)
        .padding(Spacing.lg)
    }
}

/// Nothing to show yet: a small honeycomb, a title and a line of advice.
struct EmptyState: View {
    let title: String
    let message: String
    var symbol = "birthday.cake"

    var body: some View {
        VStack(spacing: Spacing.md) {
            HiveCluster(cellWidth: 32, symbol: symbol, gap: 2)
            VStack(spacing: Spacing.xs) {
                Text(title)
                    .font(.ds(.base, .medium))
                    .foregroundStyle(Palette.foreground)
                Text(message)
                    .font(.ds(.sm))
                    .foregroundStyle(Palette.mutedForeground)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(Spacing.lg)
    }
}
