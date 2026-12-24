import SwiftUI

@main
struct GoBrokerApp: App {
    @StateObject private var auth = AuthStore()
    @StateObject private var saved = SavedStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(auth)
                .environmentObject(saved)
        }
    }
}

struct RootView: View {
    @EnvironmentObject var auth: AuthStore

    var body: some View {
        if auth.signedIn {
            HomeView()
        } else {
            NavigationStack { LoginView() }
        }
    }
}
