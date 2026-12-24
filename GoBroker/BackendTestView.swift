import SwiftUI

struct BackendTestView: View {
    @State private var providers: [AuthProvider] = []
    @State private var errorText = ""
    @State private var loading = false

    var body: some View {
        List {
            if loading {
                ProgressView("Loading...")
            }
            if !errorText.isEmpty {
                Text(errorText).foregroundStyle(.red)
            }
            ForEach(providers) { p in
                VStack(alignment: .leading, spacing: 4) {
                    Text(p.provider).font(.headline)
                    Text(p.email)
                    Text("User: \(p.userId)").foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Backend test")
        .task { await load() }
        .refreshable { await load() }
    }

    func load() async {
        loading = true
        errorText = ""
        do {
            providers = try await APIClient.getProviders()
        } catch {
            errorText = error.localizedDescription
        }
        loading = false
    }
}
