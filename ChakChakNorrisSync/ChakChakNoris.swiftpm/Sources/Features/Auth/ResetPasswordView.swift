import SwiftUI

/// Password recovery in three steps: the email, the code from the mail, the new password.
struct ResetPasswordView: View {
    private enum Step {
        case email, code, password, done
    }

    @Environment(AuthService.self) private var auth
    @Environment(\.dismiss) private var dismiss

    @State private var email: String
    @State private var code = ""
    @State private var password = ""
    @State private var step = Step.email
    @State private var isBusy = false
    @State private var errorText: String?

    init(email: String) {
        _email = State(initialValue: email)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.md) {
                    switch step {
                    case .email:
                        SectionTitle(L("Восстановление пароля", "Password recovery"), subtitle: L("Пришлём код на почту", "We will email you a code"))
                        DSTextField(L("Почта", "Email"), text: $email, prompt: "you@example.ru", kind: .email)
                        DSButton(L("Отправить", "Send"), systemImage: "envelope", isBusy: isBusy, fillsWidth: true) {
                            Task { await sendCode() }
                        }
                    case .code:
                        SectionTitle(L("Код из письма", "Code from the email"), subtitle: L("Отправили на \(email)", "Sent to \(email)"))
                        DSTextField(L("Код", "Code"), text: $code, prompt: "0000", kind: .code)
                        if let sent = auth.lastSentCode {
                            Text(L("Демо-письмо: код \(sent)", "Demo email: code \(sent)"))
                                .font(.dsMono(.xs))
                                .foregroundStyle(Palette.mutedForeground)
                        }
                        DSButton(L("Проверить", "Verify"), systemImage: "checkmark.shield", isBusy: isBusy, fillsWidth: true) {
                            Task { await checkCode() }
                        }
                    case .password:
                        SectionTitle(L("Новый пароль", "New password"), subtitle: L("Не короче \(AuthService.minimumPasswordLength) символов", "At least \(AuthService.minimumPasswordLength) characters"))
                        DSTextField(L("Пароль", "Password"), text: $password, kind: .newPassword)
                        DSButton(L("Сохранить", "Save"), systemImage: "key", isBusy: isBusy, fillsWidth: true) {
                            Task { await savePassword() }
                        }
                    case .done:
                        StatusText(.done, L("Пароль обновлён. Войдите с новым паролем.", "Password updated. Sign in with the new password."))
                        DSButton(L("Готово", "Done"), systemImage: "arrow.left", variant: .outline, fillsWidth: true) {
                            dismiss()
                        }
                    }

                    if let errorText {
                        StatusText(.wrong, errorText)
                    }
                }
                .padding(Spacing.md)
                .animation(Motion.live, value: step)
            }
            .background(Palette.background)
            .dsNavigationTitle(L("Пароль", "Password"))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L("Закрыть", "Close")) { dismiss() }
                        .font(.ds(.sm, .medium))
                }
            }
        }
    }

    private func sendCode() async {
        await perform {
            try await auth.requestReset(email: email)
            step = .code
        }
    }

    private func checkCode() async {
        await perform {
            try await auth.verifyCode(code, email: email)
            step = .password
        }
    }

    private func savePassword() async {
        await perform {
            try await auth.updatePassword(password, email: email)
            step = .done
        }
    }

    /// Runs one step against the service, with the spinner on and the error shown if it fails.
    private func perform(_ work: () async throws -> Void) async {
        isBusy = true
        defer { isBusy = false }
        do {
            try await work()
            errorText = nil
        } catch {
            errorText = error.localizedDescription
        }
    }
}
