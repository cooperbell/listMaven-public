import Foundation
import RealmSwift

class User: Object {
    @Persisted var _id: String = ""
    @Persisted var _partition: String = ""
    @Persisted var username: String = ""
    @Persisted var firstName: String?
    @Persisted var listIds: RealmSwift.List<String>
    @Persisted var listOrder: RealmSwift.List<String>
    @Persisted var defaultListItemSortStyle: String?
    @Persisted var defaultCategorySortStyle: String?

    convenience init(
        id: String,
        partition: String,
        username: String,
        firstName: String?
    ) {
        self.init()
        _id = id
        _partition = partition
        self.username = username
        self.firstName = firstName
    }

    override static func primaryKey() -> String? {
        Key._id.rawValue
    }

    enum Key: String {
        case _id
        case _partition
        case username
        case firstName
        case listIds
        case listOrder
        case defaultListItemSortStyle
        case defaultCategorySortStyle
    }
}
