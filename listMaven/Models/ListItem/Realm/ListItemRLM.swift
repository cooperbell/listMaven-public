import Foundation
import RealmSwift

class ListItemRLM: EmbeddedObject {
    @Persisted var _id: String = ""
    @Persisted var name: String = ""
    @Persisted var checked = false
    @Persisted var category: String?
    @Persisted var notes: String?
    @Persisted var quantity: Int?
    @Persisted var quantityType: String?
    @Persisted var createdDate = Date()

    // MARK: - Init

    convenience init?(_ listItem: ListItem) {
        self.init()
        guard
            let listItemId = listItem.uuid,
            let name = listItem.name,
            let createdDate = listItem.createdDate
        else {
            return
        }

        _id = listItemId
        self.name = name
        checked = listItem.checked ?? false
        category = listItem.categoryV2?.uuid
        notes = listItem.notes
        quantity = listItem.quantity
        quantityType = listItem.quantityType?.uuid
        self.createdDate = createdDate
    }
}
