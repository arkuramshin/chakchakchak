import SwiftUI

/// Sign in by email and password; «Забыли пароль?» opens the recovery.
struct LoginView: View {
    @Environment(AuthService.self) private var auth

    @State private var email = ""
    @State private var password = ""
    @State private var isSigningIn = false
    @State private var errorText: String?
    @State private var showsReset = false

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                BrandHeader()

                VStack(alignment: .leading, spacing: Spacing.md) {
                    SectionTitle(L("Вход", "Sign in"), subtitle: L("Заказы, отзывы и корзина", "Orders, reviews and your cart"))
                    DSTextField(L("Почта", "Email"), text: $email, prompt: "you@example.ru", kind: .email)
                    DSTextField(L("Пароль", "Password"), text: $password, kind: .password)
                    if let errorText {
                        StatusText(.wrong, errorText)
                    }
                    DSButton(L("Войти", "Sign in"), systemImage: "arrow.right.circle", isBusy: isSigningIn, fillsWidth: true) {
                        Task { await signIn() }
                    }
                    Button(L("Забыли пароль?", "Forgot your password?")) {
                        showsReset = true
                    }
                    .font(.ds(.sm, .medium))
                    .foregroundStyle(Palette.primary)
                    .frame(maxWidth: .infinity)
                }
                .dsCard()

                LanguagePicker()

                Text(L("Демо: guest@chakchaknoris.app · chakchak", "Demo: guest@chakchaknoris.app · chakchak"))
                    .font(.dsMono(.xs))
                    .foregroundStyle(Palette.mutedForeground)
            }
            .padding(Spacing.md)
            .padding(.top, Spacing.lg)
            .frame(maxWidth: 420)
            .frame(maxWidth: .infinity)
        }
        .background(Palette.surround)
        .sheet(isPresented: $showsReset) {
            ResetPasswordView(email: email)
        }
    }

    private func signIn() async {
        isSigningIn = true
        defer { isSigningIn = false }
        do {
            try await auth.signIn(email: email, password: password)
            errorText = nil
        } catch {
            errorText = error.localizedDescription
        }
    }
}
