import SwiftUI

/// The Hive's cell: a flat-topped hexagon with rounded corners, as the app's cards round theirs.
struct Hexagon: InsettableShape {
    /// Width to height of one Hive cell (`lattice` in ds/hive/geometry.ts).
    static let aspectRatio: CGFloat = 88.4 / 78

    var inset: CGFloat = 0

    func path(in rect: CGRect) -> Path {
        let rect = rect.insetBy(dx: inset, dy: inset)
        let slant = min(rect.width / 4, rect.height * 0.2887)
        let radius = min(Radius.md, rect.height * 0.12)
        let corners = [
            CGPoint(x: rect.minX, y: rect.midY),
            CGPoint(x: rect.minX + slant, y: rect.minY),
            CGPoint(x: rect.maxX - slant, y: rect.minY),
            CGPoint(x: rect.maxX, y: rect.midY),
            CGPoint(x: rect.maxX - slant, y: rect.maxY),
            CGPoint(x: rect.minX + slant, y: rect.maxY),
        ]
        // Start halfway along the last side so every corner gets the same arc.
        let last = corners[corners.count - 1]
        var path = Path()
        path.move(to: CGPoint(x: (last.x + corners[0].x) / 2, y: (last.y + corners[0].y) / 2))
        for index in corners.indices {
            path.addArc(tangent1End: corners[index], tangent2End: corners[(index + 1) % corners.count], radius: radius)
        }
        path.closeSubpath()
        return path
    }

    func inset(by amount: CGFloat) -> Hexagon {
        Hexagon(inset: inset + amount)
    }
}

/// One Hive cell: a filled hexagon with a frame and an optional icon.
struct HiveCell: View {
    var fill: Color = Palette.muted
    var symbol: String?
    var symbolColor: Color = Palette.primary

    var body: some View {
        GeometryReader { geometry in
            let side = min(geometry.size.width, geometry.size.height)
            ZStack {
                Hexagon().fill(fill)
                Hexagon().strokeBorder(Palette.regionBorder, lineWidth: 1)
                if let symbol {
                    Image(systemName: symbol)
                        .resizable()
                        .scaledToFit()
                        .frame(width: IconSize.inCell(of: side), height: IconSize.inCell(of: side))
                        .foregroundStyle(symbolColor)
                }
            }
        }
        .aspectRatio(Hexagon.aspectRatio, contentMode: .fit)
    }
}
