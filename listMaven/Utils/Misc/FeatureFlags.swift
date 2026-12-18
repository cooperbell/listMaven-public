import Foundation
enum FeatureFlags {
    static var realmEnabled: Bool {
        #if DEBUG
        return true
        #else
        return false
        #endif
    }

    static let addFromRecentItemsEnabled = true

    static let suggestedItemStemMatching = true

    static var useFakeDynamicLinks: Bool {
        #if DEBUG
        return false
        #else
        return false
        #endif
    }
}
