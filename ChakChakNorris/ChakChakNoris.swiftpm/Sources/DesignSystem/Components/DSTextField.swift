import SwiftUI

/// A labelled text field, `h-8`, framed in the input colour. A code field is set in the mono face.
struct DSTextField: View {
    enum Kind {
        case text, email, password, newPassword, code, phone
    }

    let label: String
    @Binding var text: String
    var prompt = ""
    var kind = Kind.text

    init(_ label: String, text: Binding<String>, prompt: String = "", kind: Kind = .text) {
        self.label = label
        self._text = text
        self.prompt = prompt
        self.kind = kind
    }

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: Radius.md)
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text(label)
                .font(.ds(.sm, .medium))
                .foregroundStyle(Palette.foreground)
            field
                .font(kind == .code ? .dsMono(.sm) : .ds(.sm))
                .foregroundStyle(Palette.foreground)
                .padding(.horizontal, Spacing.sm)
                .frame(height: ControlHeight.default)
                .background(Palette.card, in: shape)
                .overlay { shape.strokeBorder(Palette.input, lineWidth: 1) }
        }
    }

    @ViewBuilder
    private var field: some View {
        switch kind {
        case .text:
            TextField(prompt, text: $text)
        case .email:
            TextField(prompt, text: $text)
                .keyboardType(.emailAddress)
                .textContentType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        case .password:
            SecureField(prompt, text: $text)
                .textContentType(.password)
        case .newPassword:
            SecureField(prompt, text: $text)
                .textContentType(.newPassword)
        case .code:
            TextField(prompt, text: $text)
                .keyboardType(.numberPad)
                .textContentType(.oneTimeCode)
        case .phone:
            TextField(prompt, text: $text)
                .keyboardType(.phonePad)
                .textContentType(.telephoneNumber)
        }
    }
}

/// A multi-line field in the same frame, for a review.
struct DSTextArea: View {
    let label: String
    @Binding var text: String

    init(_ label: String, text: Binding<String>) {
        self.label = label
        self._text = text
    }

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: Radius.md)
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text(label)
                .font(.ds(.sm, .medium))
                .foregroundStyle(Palette.foreground)
            TextEditor(text: $text)
                .font(.ds(.sm))
                .foregroundStyle(Palette.foreground)
                .scrollContentBackground(.hidden)
                .padding(Spacing.xs)
                .frame(height: ControlHeight.default * 3)
                .background(Palette.card, in: shape)
                .overlay { shape.strokeBorder(Palette.input, lineWidth: 1) }
        }
    }
}
