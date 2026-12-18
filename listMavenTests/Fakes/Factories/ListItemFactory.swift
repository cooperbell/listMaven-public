import Foundation

@testable import listMaven

class ListItemFactory {
    static func stubListItem(
        uuid: String? = String(UUID().uuidString.prefix(4)),
        name: String? = "fakeName",
        checked: Bool? = false,
        category: listMaven.Category? = CategoryFactory.stubCategory(),
        notes: String? = "fakeNotes",
        quantity: Int? = 1,
        createdDate: Date? = Date()
    ) -> ListItem {
        ListItem(
            uuid: uuid,
            name: name,
            checked: checked,
            categoryV2: category,
            notes: notes,
            quantity: quantity,
            createdDate: createdDate)
    }
    
    static func stubListItemArray(count: Int = 5) -> [ListItem] {
        Array(repeating: ListItemFactory.stubListItem(), count: count)
    }
}
