import Foundation

enum AppEnvironment {
    case development
    case staging
    case production

    // Debug builds (run from Xcode) use development. Release builds use production.
    static let current: AppEnvironment = {
        #if DEBUG
        return .development
        #else
        return .production
        #endif
    }()

    static var baseURL: String {
        switch current {
        case .development:
            return "https://modes-journalists-sharon-mazda.trycloudflare.com"   // temporary link, update when it changes
        case .staging:
            return "https://staging.yourdomain.com"      // replace with the real staging URL
        case .production:
            return "https://api.yourdomain.com"          // replace with the real production URL
        }
    }
}
