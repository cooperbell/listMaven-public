import Foundation

struct Category: Codable, Hashable {
    var uuid: String?
    var name: String?
    var commonCategory: CommonCategory?

    // MARK: - Init

    init(
        uuid: String?,
        name: String?,
        commonCategory: CommonCategory?
    ) {
        self.uuid = uuid
        self.name = name
        self.commonCategory = commonCategory
    }

    init(_ realmObj: CategoryRLM) {
        uuid = realmObj._id
        name = realmObj.name
        commonCategory = realmObj.commonCategoryEnum
    }

    // MARK: - Enum

    enum Key: String {
        case uuid
        case name
        case commonCategory
    }
}
