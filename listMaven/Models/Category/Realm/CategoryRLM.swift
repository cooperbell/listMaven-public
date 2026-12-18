import Foundation
import RealmSwift

class CategoryRLM: Object {
    @Persisted var _id: String = ""
    @Persisted var _partition: String = ""
    @Persisted var name: String = ""
    @Persisted var commonCategory: String?

    override static func primaryKey() -> String? {
        Key._id.rawValue
    }

    var commonCategoryEnum: CommonCategory {
        get {
            guard let commonCategory = commonCategory else {
                return CommonCategory.getFrom(name)
            }

            return CommonCategory(rawValue: commonCategory) ?? CommonCategory.getFrom(name)
        }

        set {
            commonCategory = newValue.rawValue
        }
    }

    // MARK: - Init

    convenience init?(category: Category, partition: String) {
        self.init()
        guard
            let categoryId = category.uuid,
            let categoryName = category.name
        else {
            return
        }

        _id = categoryId
        _partition = partition
        name = categoryName
        commonCategory = category.commonCategory?.rawValue
    }

    // MARK: - Enum

    enum Key: String {
        case _id
    }
}
