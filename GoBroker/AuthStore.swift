import SwiftUI
import Combine

final class AuthStore: ObservableObject {
    @Published var signedIn: Bool = UserDefaults.standard.string(forKey: "accessToken") != nil

    func signIn(token: String) {
        UserDefaults.standard.set(token, forKey: "accessToken")
        signedIn = true
    }

    func signOut() {
        UserDefaults.standard.removeObject(forKey: "accessToken")
        signedIn = false
    }
}
