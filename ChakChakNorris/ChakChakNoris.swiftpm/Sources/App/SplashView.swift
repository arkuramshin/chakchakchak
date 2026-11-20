import SwiftUI

/// The opening: the honeycomb flips in cell by cell, then the bakery's name, then the app.
struct SplashView: View {
    let onFinish: () -> Void

    @State private var showsName = false

    var body: some View {
        VStack(spacing: Spacing.lg) {
            HiveCluster(cellWidth: 64, symbol: "birthday.cake")
            VStack(spacing: Spacing.xs) {
                Text("ChakChakNoris")
                    .font(.ds(.lg, .medium))
                    .foregroundStyle(Palette.foreground)
                Text(L("татарская кондитерская", "Tatar bakery"))
                    .font(.ds(.sm))
                    .foregroundStyle(Palette.mutedForeground)
            }
            .opacity(showsName ? 1 : 0)
            .animation(Motion.nav, value: showsName)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Palette.background)
        .task {
            try? await Task.sleep(for: .seconds(HiveCluster.entranceSeconds))
            showsName = true
            try? await Task.sleep(for: .seconds(0.8))
            onFinish()
        }
    }
}
