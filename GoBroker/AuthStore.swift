import SwiftUI
import Combine

final class AuthStore: ObservableObject {
    @Published var signedIn: Bool = KeychainHelper.read("accessToken") != nil

    func signIn(token: String) {
        KeychainHelper.save(token, for: "accessToken")
        signedIn = true
    }

    func signOut() {
        KeychainHelper.delete("accessToken")
        signedIn = false
    }
}
