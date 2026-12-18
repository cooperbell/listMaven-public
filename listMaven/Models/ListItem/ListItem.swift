import Foundation

struct ListItem: Codable, Equatable, Hashable {
    let uuid: String?
    var name: String?
    var checked: Bool?
    var category: String?
    var categoryV2: Category?
    var notes: String?
    var quantity: Int?
    var quantityType: QuantityType?
    var createdDate: Date?

    // MARK: - Init

    init(
        uuid: String?,
        name: String?,
        checked: Bool? = nil,
        categoryV2: Category? = nil,
        notes: String? = nil,
        quantity: Int? = nil,
        quantityType: QuantityType? = nil,
        createdDate: Date? = nil
    ) {
        self.uuid = uuid
        self.name = name
        self.checked = checked
        self.categoryV2 = categoryV2
        self.notes = notes
        self.quantity = quantity
        self.quantityType = quantityType
        self.createdDate = createdDate
    }

    init(
        _ rlmObj: ListItemRLM,
        category: Category? = nil,
        quantityType: QuantityType? = nil
    ) {
        uuid = rlmObj._id
        name = rlmObj.name
        checked = rlmObj.checked
        categoryV2 = category
        notes = rlmObj.notes
        quantity = rlmObj.quantity
        self.quantityType = quantityType
        createdDate = rlmObj.createdDate
    }

    // MARK: - Enum

    enum Key: String, CaseIterable {
        case uuid
        case name
        case checked
        case category
        case notes
        case quantity
        case createdDate
        case list
    }
}

extension ListItem: Reorderable {
    typealias OrderElement = String?
    var orderElement: OrderElement { uuid }
}
