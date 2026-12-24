import SwiftUI

struct HomeView: View {
    @EnvironmentObject var auth: AuthStore
    @EnvironmentObject var saved: SavedStore

    @State private var query = ""
    @State private var filter = "All"

    let filters = ["All", "Buy", "Rent", "Saved"]

    var results: [Property] {
        sampleProperties.filter { p in
            let matchesSearch = query.isEmpty || p.locality.localizedCaseInsensitiveContains(query)
            let matchesFilter: Bool
            switch filter {
            case "Saved": matchesFilter = saved.contains(p.id)
            case "All": matchesFilter = true
            default: matchesFilter = (p.type == filter)
            }
            return matchesSearch && matchesFilter
        }
    }

    var body: some View {
        NavigationStack {
            VStack {
                Picker("Filter", selection: $filter) {
                    ForEach(filters, id: \.self) { Text($0) }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                List(results) { p in
                    NavigationLink {
                        PropertyDetailView(property: p)
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(p.price)
                                .font(.headline)
                                .foregroundStyle(.blue)
                            Text("\(p.title) · \(p.type)")
                            Text(p.locality)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .overlay {
                    if results.isEmpty {
                        Text("No properties found").foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Find your next home")
            .searchable(text: $query, prompt: "Search by city or locality")
            .toolbar {
                Button("Log out") { auth.signOut() }
            }
        }
    }
}

struct PropertyDetailView: View {
    @EnvironmentObject var saved: SavedStore
    let property: Property

    @State private var message = ""
    @State private var showSent = false
    @State private var showShort = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(property.price)
                    .font(.largeTitle.bold())
                    .foregroundStyle(.blue)
                Text(property.title).font(.title2)
                Text(property.locality).foregroundStyle(.secondary)
                Text(property.about)

                Button {
                    saved.toggle(property.id)
                } label: {
                    Label(saved.contains(property.id) ? "Saved" : "Save",
                          systemImage: saved.contains(property.id) ? "heart.fill" : "heart")
                }
                .buttonStyle(.bordered)

                TextField("Hi, I'm interested in this property", text: $message, axis: .vertical)
                    .lineLimit(3...5)
                    .textFieldStyle(.roundedBorder)

                Button("Send enquiry") {
                    if message.trimmingCharacters(in: .whitespaces).count < 10 {
                        showShort = true
                    } else {
                        showSent = true
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(24)
        }
        .navigationBarTitleDisplayMode(.inline)
        .alert("Enquiry sent", isPresented: $showSent) {
            Button("OK", role: .cancel) { message = "" }
        } message: {
            Text("This is a demo, so the owner is not notified yet.")
        }
        .alert("Message too short", isPresented: $showShort) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Write at least 10 characters.")
        }
    }
}
