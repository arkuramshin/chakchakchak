import SwiftUI

/// A locally saved like shared by the menu card and the pastry detail.
struct LikeButton: View {
    let pastry: Pastry
    @Environment(LikeStore.self) private var likes

    var body: some View {
        let isLiked = likes.isLiked(pastry.id)
        Button {
            likes.toggle(pastry.id)
        } label: {
            Image(systemName: isLiked ? "heart.fill" : "heart")
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .foregroundStyle(isLiked ? Color.red : Palette.foreground)
        .accessibilityLabel(isLiked
            ? L("Убрать лайк: \(pastry.name)", "Unlike \(pastry.name)")
            : L("Поставить лайк: \(pastry.name)", "Like \(pastry.name)"))
        .accessibilityAddTraits(isLiked ? .isSelected : [])
    }
}
