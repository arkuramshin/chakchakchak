import SwiftUI

/// A flower of seven Hive cells: the centre, then its petals clockwise from the top.
/// The cells flip in one after another, as the Hive's entrance does.
struct HiveCluster: View {
    var cellWidth: CGFloat = 56
    /// The centre's icon.
    var symbol: String?
    var gap: CGFloat = 4

    @State private var isShown = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// Cell centres in cell steps: x in columns, y in rows (odd neighbours sit half a row off).
    private static let sites: [CGPoint] = [
        CGPoint(x: 0, y: 0),
        CGPoint(x: 0, y: -1), CGPoint(x: 1, y: -0.5), CGPoint(x: 1, y: 0.5),
        CGPoint(x: 0, y: 1), CGPoint(x: -1, y: 0.5), CGPoint(x: -1, y: -0.5),
    ]

    var body: some View {
        let cellHeight = cellWidth / Hexagon.aspectRatio
        let columnStep = cellWidth * 0.75 + gap
        let rowStep = cellHeight + gap

        ZStack {
            ForEach(Self.sites.indices, id: \.self) { index in
                let site = Self.sites[index]
                HiveCell(
                    fill: index == 0 ? Palette.hiveGold : Palette.muted,
                    symbol: index == 0 ? symbol : nil,
                    symbolColor: Palette.primaryForeground
                )
                .frame(width: cellWidth, height: cellHeight)
                .rotation3DEffect(.degrees(isShown ? 0 : 90), axis: (x: 0, y: 1, z: 0))
                .scaleEffect(isShown ? 1 : 0.6)
                .opacity(isShown ? 1 : 0)
                .animation(reduceMotion ? nil : Motion.appear.delay(Double(index) * Motion.appearStagger), value: isShown)
                .offset(x: site.x * columnStep, y: site.y * rowStep)
            }
        }
        .frame(width: cellWidth + columnStep * 2, height: cellHeight + rowStep * 2)
        .accessibilityHidden(true)
        .onAppear { isShown = true }
    }

    /// How long the whole flower takes to come in.
    static let entranceSeconds = 0.45 + Double(sites.count - 1) * Motion.appearStagger
}
