import XCTest
@testable import ChakChakNoris

@MainActor
final class AuthServiceTests: XCTestCase {
    private func makeService() -> AuthService {
        AuthService(accounts: ["guest@chakchaknoris.app": "chakchak"], latency: .zero, makeCode: { "4821" })
    }

    func testSignInWithRightPassword() async throws {
        let auth = makeService()
        try await auth.signIn(email: " Guest@ChakChakNoris.app ", password: "chakchak")
        XCTAssertEqual(auth.user?.email, "guest@chakchaknoris.app")
        XCTAssertTrue(auth.isSignedIn)
    }

    func testSignInWithWrongPassword() async {
        let auth = makeService()
        await XCTAssertThrows(AuthError.wrongCredentials) { try await auth.signIn(email: "guest@chakchaknoris.app", password: "nope") }
        XCTAssertNil(auth.user)
    }

    func testSignInWithInvalidEmail() async {
        let auth = makeService()
        await XCTAssertThrows(AuthError.invalidEmail) { try await auth.signIn(email: "guest", password: "chakchak") }
    }

    func testPasswordRecovery() async throws {
        let auth = makeService()
        try await auth.requestReset(email: "guest@chakchaknoris.app")
        XCTAssertEqual(auth.lastSentCode, "4821")
        try await auth.verifyCode("4821", email: "guest@chakchaknoris.app")
        try await auth.updatePassword("echpochmak", email: "guest@chakchaknoris.app")
        try await auth.signIn(email: "guest@chakchaknoris.app", password: "echpochmak")
        XCTAssertNotNil(auth.user)
    }

    func testResetForUnknownEmail() async {
        let auth = makeService()
        await XCTAssertThrows(AuthError.unknownEmail) { try await auth.requestReset(email: "nobody@balesh.ru") }
    }

    func testWrongCode() async throws {
        let auth = makeService()
        try await auth.requestReset(email: "guest@chakchaknoris.app")
        await XCTAssertThrows(AuthError.wrongCode) { try await auth.verifyCode("0000", email: "guest@chakchaknoris.app") }
    }

    func testUpdatePasswordNeedsVerifiedCode() async {
        let auth = makeService()
        await XCTAssertThrows(AuthError.codeNotVerified) { try await auth.updatePassword("echpochmak", email: "guest@chakchaknoris.app") }
    }

    func testShortPasswordIsRefused() async throws {
        let auth = makeService()
        try await auth.requestReset(email: "guest@chakchaknoris.app")
        try await auth.verifyCode("4821", email: "guest@chakchaknoris.app")
        await XCTAssertThrows(AuthError.weakPassword) { try await auth.updatePassword("123", email: "guest@chakchaknoris.app") }
    }
}

/// Fails unless the call throws exactly this error.
func XCTAssertThrows<E: Error & Equatable>(
    _ expected: E,
    file: StaticString = #filePath,
    line: UInt = #line,
    _ call: () async throws -> Void
) async {
    do {
        try await call()
        XCTFail("Expected \(expected), nothing was thrown", file: file, line: line)
    } catch let error as E {
        XCTAssertEqual(error, expected, file: file, line: line)
    } catch {
        XCTFail("Expected \(expected), got \(error)", file: file, line: line)
    }
}
