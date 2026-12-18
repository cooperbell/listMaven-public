import Foundation
import RealmSwift

class ListRLM: Object {
    @Persisted var _id: String = ""
    @Persisted var _partition: String = ""
    @Persisted var _ownerId: String = ""
    @Persisted var name: String = ""
    @Persisted var createdDate = Date()
    @Persisted var listItemSortStyle: String = ""
    @Persisted var categorySortStyle: String = ""
    @Persisted var items: RealmSwift.List<ListItemRLM>
    @Persisted var listItemOrder: RealmSwift.List<String>
    @Persisted var categoryOrder: RealmSwift.List<String>
    @Persisted var collapsedSections: RealmSwift.List<Data>
    @Persisted var collapsedDoneSections: RealmSwift.List<Data>
    @Persisted var hideDoneItems: Bool = true

    var listItemSortStyleEnum: List.ItemSortStyle {
        get {
            List.ItemSortStyle(rawValue: listItemSortStyle) ?? .dateCreated
        }
        set {
            listItemSortStyle = newValue.rawValue
        }
    }

    var categorySortStyleEnum: List.CategorySortStyle {
        get {
            List.CategorySortStyle(rawValue: categorySortStyle) ?? .aToz
        }
        set {
            categorySortStyle = newValue.rawValue
        }
    }

    override static func primaryKey() -> String? {
        Key._id.rawValue
    }

    // MARK: - Init

    convenience init?(
        _ list: List,
        ownerId: String?
    ) {
        self.init()
        guard
            let listId = list.uuid,
            let name = list.name,
            let createdDate = list.createdDate,
            let ownerId = ownerId
        else {
            return
        }

        _id = listId
        _partition = RealmAppManager.createPartitonFor(.list, value: listId)
        _ownerId = ownerId
        self.name = name
        self.createdDate = createdDate
        listItemSortStyleEnum = list.listItemSortStyle ?? .dateCreated
        categorySortStyleEnum = list.categorySortStyle ?? .aToz
        hideDoneItems = list.hideDoneItems ?? true

        if let items = list.items {
            self.items.append(objectsIn: items.asRealmObjects)
        }

        if let listItemOrder = list.listItemOrder {
            self.listItemOrder.append(objectsIn: listItemOrder)
        }

        if let categoryOrder = list.categoryOrder {
            self.categoryOrder.append(objectsIn: categoryOrder)
        }

        if let collapsedSections = list.collapsedSections {
            let encodedData = collapsedSections.compactMap { $0.encoded }
            self.collapsedSections.append(objectsIn: encodedData)
        }

        if let collapsedDoneSections = list.collapsedDoneSections {
            let encodedData = collapsedDoneSections.compactMap { $0.encoded }
            self.collapsedDoneSections.append(objectsIn: encodedData)
        }
    }

    // MARK: - Enum

    enum Key: String {
        case _id
    }
}
