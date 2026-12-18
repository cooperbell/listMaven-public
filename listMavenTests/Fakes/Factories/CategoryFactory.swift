import struct Foundation.Date
import struct Foundation.UUID
@testable import listMaven

class CategoryFactory {
    static func stubCategory(
        uuid: String? = String(UUID().uuidString.prefix(4)),
        name: String? = String(UUID().uuidString.prefix(6)),
        commonCategory: CommonCategory? = CommonCategory.allCases.randomElement()
    ) -> Category {
        Category(
            uuid: uuid,
            name: name,
            commonCategory: commonCategory)
    }

    static func stubCategoryArray(
        numElements: Int = Int.random(in: 2..<5)
    ) -> [Category] {
        var arr: [Category] = []
        for _ in 0..<numElements { arr.append(stubCategory()) }
        return arr
    }
}
