import SwiftUI

/// The guest and the bakery: who is signed in, where to find us, and sign out.
struct ProfileView: View {
    @Environment(AuthService.self) private var auth

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    if let user = auth.user {
                        HStack(spacing: Spacing.md) {
                            Text(String(user.name.prefix(1)))
                                .font(.ds(.lg, .medium))
                                .foregroundStyle(Palette.primaryForeground)
                                .frame(width: 56, height: 56)
                                .background(Palette.hiveGold, in: Circle())
                            SectionTitle(user.name, subtitle: user.email)
                        }
                        .dsCard()
                    }

                    VStack(alignment: .leading, spacing: Spacing.sm) {
                        SectionTitle(L("Кондитерская «ChakChakNoris»", "ChakChakNoris bakery"), subtitle: L("Казань, ул. Баумана, 1", "1 Baumana St, Kazan"))
                        Text(L("Каждый день с 8:00 до 21:00. Чак-чак и эчпочмаки пекутся с утра, бәлеш — к обеду.", "Open daily 8:00 to 21:00. Chak-chak and echpochmak are baked in the morning, belesh by lunchtime."))
                            .font(.ds(.sm))
                            .foregroundStyle(Palette.foreground)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .dsCard()

                    VStack(alignment: .leading, spacing: Spacing.sm) {
                        SectionTitle(L("Язык", "Language"))
                        LanguagePicker()
                    }
                    .dsCard()

                    DSButton(L("Выйти", "Sign out"), systemImage: "rectangle.portrait.and.arrow.right", variant: .destructive, fillsWidth: true) {
                        auth.signOut()
                    }
                }
                .padding(Spacing.md)
            }
            .background(Palette.background)
            .dsNavigationTitle(L("Профиль", "Profile"))
        }
    }
}
