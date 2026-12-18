import Foundation

@testable import listMaven

class RecentItemDataFactory {
    static func stub(
        itemName: String = String(UUID().uuidString.prefix(4)),
        categoryName: String? = nil
    ) -> RecentItemData {
        RecentItemData(
            itemName: itemName,
            categoryName: categoryName)
    }
    
    static func stubArray(count: Int = 3) -> [RecentItemData] {
        var arr: [RecentItemData] = []
        for _ in 0..<count { arr.append(stub()) }
        return arr
    }
}
