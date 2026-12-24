import Foundation

enum Role: String, CaseIterable, Identifiable {
    case buyer = "Buyer / Tenant"
    case owner = "Owner"
    case broker = "Broker / Agent"
    case builder = "Builder"

    var id: String { rawValue }
}
