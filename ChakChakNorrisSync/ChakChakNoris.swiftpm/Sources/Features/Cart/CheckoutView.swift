import SwiftUI

/// A simple checkout: name, phone, pickup or delivery. The mock backend confirms the order.
struct CheckoutView: View {
    @Environment(Cart.self) private var cart
    @Environment(AuthService.self) private var auth

    @State private var contact = OrderContact(name: "", phone: "", delivery: .pickup)
    @State private var isPlacing = false
    @State private var errorText: String?
    @State private var order: Order?

    var body: some View {
        ScrollView {
            if let order {
                OrderConfirmationView(order: order)
                    .padding(Spacing.md)
            } else {
                VStack(alignment: .leading, spacing: Spacing.md) {
                    SectionTitle(L("Оформление", "Checkout"), subtitle: L("Итого \(cart.total.rubles)", "Total \(cart.total.rubles)"))
                    DSTextField(L("Имя", "Name"), text: $contact.name)
                    DSTextField(L("Телефон", "Phone"), text: $contact.phone, prompt: "+7 900 000-00-00", kind: .phone)
                    Picker(L("Получение", "Receiving"), selection: $contact.delivery) {
                        ForEach(OrderContact.Delivery.allCases) { delivery in
                            Text(delivery.title).tag(delivery)
                        }
                    }
                    .pickerStyle(.segmented)
                    if contact.delivery == .courier {
                        DSTextField(L("Адрес", "Address"), text: $contact.address, prompt: L("Казань, ул. Баумана, 1", "1 Baumana St, Kazan"))
                    }
                    if let errorText {
                        StatusText(.wrong, errorText)
                    }
                    DSButton(L("Заказать", "Place order"), systemImage: "bag", isBusy: isPlacing, fillsWidth: true) {
                        Task { await placeOrder() }
                    }
                }
                .padding(Spacing.md)
                .animation(Motion.live, value: contact.delivery)
            }
        }
        .background(Palette.background)
        .dsNavigationTitle(L("Заказ", "Order"))
        .onAppear {
            if contact.name.isEmpty {
                contact.name = auth.user?.name ?? ""
            }
        }
    }

    private func placeOrder() async {
        isPlacing = true
        defer { isPlacing = false }
        do {
            order = try await cart.checkout(contact)
            errorText = nil
        } catch {
            errorText = error.localizedDescription
        }
    }
}

/// The order is placed: its number, how it reaches the guest, and the total.
struct OrderConfirmationView: View {
    let order: Order

    var body: some View {
        VStack(spacing: Spacing.lg) {
            HiveCluster(cellWidth: 40, symbol: "checkmark", gap: 2)
            VStack(spacing: Spacing.sm) {
                StatusText(.done, L("Заказ № \(order.id) принят", "Order #\(order.id) accepted"))
                    .fixedSize()
                Text(deliveryNote)
                    .font(.ds(.sm))
                    .foregroundStyle(Palette.mutedForeground)
                    .multilineTextAlignment(.center)
                Text(order.total.rubles)
                    .font(.ds(.lg, .medium))
                    .foregroundStyle(Palette.foreground)
            }
        }
        .frame(maxWidth: .infinity)
        .dsCard()
    }

    private var deliveryNote: String {
        switch order.contact.delivery {
        case .pickup: L("Заберите через 30 минут: Казань, ул. Баумана, 1", "Ready for pickup in 30 minutes: 1 Baumana St, Kazan")
        case .courier: L("Курьер привезёт за час: \(order.contact.address)", "The courier will arrive within an hour: \(order.contact.address)")
        }
    }
}
