import SwiftUI

/// A row of chips: «Все» and the kinds of pastry.
struct CategoryBar: View {
    let selected: Pastry.Category?
    let onSelect: (Pastry.Category?) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.sm) {
                Chip(title: L("Все", "All"), isSelected: selected == nil) { onSelect(nil) }
                ForEach(Pastry.Category.allCases) { category in
                    Chip(title: category.title, isSelected: selected == category) { onSelect(category) }
                }
            }
            .padding(.vertical, Spacing.xs)
        }
    }
}
