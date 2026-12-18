import Foundation

extension Array where Element == RecentItemData {
    var sortedByCategoriesLast: [RecentItemData] {
        sorted { $0.categoryName == nil && $1.categoryName != nil }
    }
}
