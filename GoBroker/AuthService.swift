import Foundation

struct AuthError: LocalizedError {
    let message: String
    var errorDescription: String? { message }
}

enum AuthService {
    static func sendOtp(mobile: String) async throws {
        try await Task.sleep(nanoseconds: 800_000_000)
        guard mobile.range(of: "^[6-9][0-9]{9}$", options: .regularExpression) != nil else {
            throw AuthError(message: "Enter a valid 10-digit mobile number")
        }
    }

    static func verifyOtp(otp: String) async throws -> String {
        try await Task.sleep(nanoseconds: 800_000_000)
        guard otp == "123456" else {
            throw AuthError(message: "Incorrect OTP")
        }
        return "mock-access"
    }

    static func login(email: String, password: String) async throws -> String {
        try await Task.sleep(nanoseconds: 800_000_000)
        guard email.lowercased() == "test@gobroker.in", password == "Test@1234" else {
            throw AuthError(message: "Incorrect email or password")
        }
        return "mock-access"
    }

    static func register(name: String, email: String, password: String, role: Role) async throws -> String {
        try await Task.sleep(nanoseconds: 800_000_000)
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw AuthError(message: "Enter your name")
        }
        guard email.range(of: "^\\S+@\\S+\\.\\S+$", options: .regularExpression) != nil else {
            throw AuthError(message: "Enter a valid email")
        }
        guard password.count >= 8 else {
            throw AuthError(message: "Password needs at least 8 characters")
        }
        return "mock-access"
    }
}
