import SwiftUI
import Combine

struct Property: Identifiable {
    let id: String
    let title: String
    let locality: String
    let type: String
    let price: String
    let about: String
}

let sampleProperties = [
    Property(id: "1", title: "2 BHK Apartment", locality: "Kharadi, Pune", type: "Rent",
             price: "₹28,000/month", about: "Semi-furnished flat with parking."),
    Property(id: "2", title: "3 BHK Flat", locality: "Baner, Pune", type: "Buy",
             price: "₹1.35 Cr", about: "Spacious flat near the main road."),
    Property(id: "3", title: "1 BHK Apartment", locality: "Nerul, Navi Mumbai", type: "Rent",
             price: "₹18,000/month", about: "Close to the railway station."),
]

final class SavedStore: ObservableObject {
    @Published private(set) var ids: Set<String>

    init() {
        ids = Set(UserDefaults.standard.stringArray(forKey: "saved") ?? [])
    }

    func contains(_ id: String) -> Bool {
        ids.contains(id)
    }

    func toggle(_ id: String) {
        if ids.contains(id) {
            ids.remove(id)
        } else {
            ids.insert(id)
        }
        UserDefaults.standard.set(Array(ids), forKey: "saved")
    }
}
