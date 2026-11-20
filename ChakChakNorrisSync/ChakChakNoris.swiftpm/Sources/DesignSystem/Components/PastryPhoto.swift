import SwiftUI
import UIKit
import ChakChakNorisPhotos

/// A pastry photo in a rounded frame. The photos live in PhotoResources/Photos, one JPEG per pastry id.
struct PastryPhoto: View {
    let pastryID: String

    /// Width to height of the frame, kept from the Hive cell the photo used to sit in.
    private static let aspectRatio: CGFloat = 88.4 / 78

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Palette.muted
                if let image = Self.image(for: pastryID) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: geometry.size.width, height: geometry.size.height)
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .clipShape(RoundedRectangle(cornerRadius: Radius.xl))
        }
        .aspectRatio(Self.aspectRatio, contentMode: .fit)
        .accessibilityHidden(true)
    }

    /// Decoded photos, kept so a redraw reuses the same image instead of reading the file again.
    @MainActor private static var cache: [String: UIImage] = [:]

    /// The photo from the photo bundle, or nil when there is none for this id.
    @MainActor private static func image(for pastryID: String) -> UIImage? {
        if let cached = cache[pastryID] { return cached }
        guard let url = PhotoBundle.bundle.url(forResource: pastryID, withExtension: "jpg"),
              let image = UIImage(contentsOfFile: url.path)?.preparingForDisplay() else { return nil }
        cache[pastryID] = image
        return image
    }
}
