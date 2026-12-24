import Foundation

struct AuthProvider: Codable, Identifiable {
    let id: String
    let userId: String
    let provider: String
    let providerUserId: String
    let email: String
    let createdAt: String
}

enum APIClient {
    static func getProviders() async throws -> [AuthProvider] {
        guard let url = URL(string: APIConfig.baseURL + "/api/auth-providers") else {
            throw AuthError(message: "Bad URL")
        }
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw AuthError(message: "Server error. Try again.")
        }
        return try JSONDecoder().decode([AuthProvider].self, from: data)
    }
}
