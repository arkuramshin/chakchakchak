import SwiftUI

/// A status: an icon and plain `sm` text in the colour of its row of the state map.
struct StatusText: View {
    enum Status {
        case quiet, inProgress, done, attention, wrong

        var color: Color {
            switch self {
            case .quiet: Palette.mutedForeground
            case .inProgress: Palette.primary
            case .done: Palette.success
            case .attention: Palette.warning
            case .wrong: Palette.destructive
            }
        }

        var symbol: String {
            switch self {
            case .quiet: "circle"
            case .inProgress: "arrow.triangle.2.circlepath"
            case .done: "checkmark.circle"
            case .attention: "exclamationmark.triangle"
            case .wrong: "xmark.circle"
            }
        }
    }

    let status: Status
    let text: String

    init(_ status: Status, _ text: String) {
        self.status = status
        self.text = text
    }

    var body: some View {
        HStack(spacing: Spacing.sm) {
            DSIcon(status.symbol)
            Text(text)
                .font(.ds(.sm))
        }
        .foregroundStyle(status.color)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
