import Foundation
import Observation

/// Sign-in and password recovery against an in-memory mock backend.
@MainActor
@Observable
final class AuthService {
    private(set) var user: User?

    /// email → password: the accounts the mock backend knows.
    private var accounts: [String: String]
    /// email → the guest's name.
    private let names: [String: String]
    /// email → the code «sent» by mail and not used yet.
    private var resetCodes: [String: String] = [:]
    /// Emails whose reset code was confirmed, so a new password may be set.
    private var verifiedResets: Set<String> = []
    /// The mock mail box: the last code sent, shown on screen in the demo.
    private(set) var lastSentCode: String?

    private let latency: Duration
    private let makeCode: () -> String

    init(
        accounts: [String: String] = ["guest@chakchaknoris.app": "chakchak"],
        names: [String: String] = ["guest@chakchaknoris.app": "Аскар"],
        latency: Duration = .milliseconds(500),
        makeCode: @escaping () -> String = { String(format: "%04d", Int.random(in: 0...9999)) }
    ) {
        self.accounts = accounts
        self.names = names
        self.latency = latency
        self.makeCode = makeCode
    }

    var isSignedIn: Bool { user != nil }

    // MARK: Sign in

    func signIn(email: String, password: String) async throws {
        try await Task.sleep(for: latency)
        let email = Self.normalized(email)
        guard Self.isValid(email: email) else { throw AuthError.invalidEmail }
        guard let saved = accounts[email], saved == password else { throw AuthError.wrongCredentials }
        user = User(email: email, name: names[email] ?? Self.name(from: email))
    }

    func signOut() {
        user = nil
    }

    // MARK: Password recovery

    /// Step 1: sends a four-digit code to the email.
    func requestReset(email: String) async throws {
        try await Task.sleep(for: latency)
        let email = Self.normalized(email)
        guard Self.isValid(email: email) else { throw AuthError.invalidEmail }
        guard accounts[email] != nil else { throw AuthError.unknownEmail }
        let code = makeCode()
        resetCodes[email] = code
        lastSentCode = code
    }

    /// Step 2: checks the code from the mail.
    func verifyCode(_ code: String, email: String) async throws {
        try await Task.sleep(for: latency)
        let email = Self.normalized(email)
        guard let sent = resetCodes[email], sent == code else { throw AuthError.wrongCode }
        resetCodes[email] = nil
        verifiedResets.insert(email)
    }

    /// Step 3: sets the new password once the code is confirmed.
    func updatePassword(_ password: String, email: String) async throws {
        try await Task.sleep(for: latency)
        let email = Self.normalized(email)
        guard verifiedResets.contains(email) else { throw AuthError.codeNotVerified }
        guard password.count >= Self.minimumPasswordLength else { throw AuthError.weakPassword }
        accounts[email] = password
        verifiedResets.remove(email)
        lastSentCode = nil
    }

    // MARK: Helpers

    nonisolated static let minimumPasswordLength = 6

    private static func normalized(_ email: String) -> String {
        email.trimmingCharacters(in: .whitespaces).lowercased()
    }

    private static func isValid(email: String) -> Bool {
        let parts = email.split(separator: "@")
        return parts.count == 2 && parts[1].contains(".")
    }

    private static func name(from email: String) -> String {
        let login = email.split(separator: "@").first.map(String.init) ?? email
        return login.prefix(1).uppercased() + login.dropFirst()
    }
}

enum AuthError: LocalizedError, Equatable {
    case invalidEmail
    case wrongCredentials
    case unknownEmail
    case wrongCode
    case codeNotVerified
    case weakPassword

    var errorDescription: String? {
        switch self {
        case .invalidEmail: L("Проверьте адрес почты", "Check the email address")
        case .wrongCredentials: L("Неверная почта или пароль", "Wrong email or password")
        case .unknownEmail: L("Такой почты нет среди гостей", "No guest with this email")
        case .wrongCode: L("Код не подходит", "The code is wrong")
        case .codeNotVerified: L("Сначала подтвердите код из письма", "Confirm the code from the email first")
        case .weakPassword: L("Пароль — не короче \(AuthService.minimumPasswordLength) символов", "The password must be at least \(AuthService.minimumPasswordLength) characters")
        }
    }
}
