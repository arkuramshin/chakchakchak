import SwiftUI

/// The bakery's mark: a small honeycomb, the name and what it is.
struct BrandHeader: View {
    var body: some View {
        VStack(spacing: Spacing.md) {
            HiveCluster(cellWidth: 36, symbol: "birthday.cake", gap: 2)
            VStack(spacing: Spacing.xs) {
                Text("ChakChakNoris")
                    .font(.ds(.lg, .medium))
                    .foregroundStyle(Palette.foreground)
                Text(L("Татарская кондитерская", "Tatar bakery"))
                    .font(.ds(.sm))
                    .foregroundStyle(Palette.mutedForeground)
            }
        }
    }
}
