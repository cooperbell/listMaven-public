import Foundation

extension Array where Element == ListItem {
    // MARK: - Public Properties

    var ids: [String] {
        compactMap { $0.uuid }
    }

    var categories: [Category] {
        compactMap { $0.categoryV2 }
    }

    var asRealmObjects: [ListItemRLM] {
        compactMap { $0.asRealmObject }
    }

    // TODO: why do I have this
    var uniqueCategories: [Category] {
        compactMap { $0.categoryV2 }.asSet.asArray
    }

    var sortedUncheckedFirst: [ListItem] {
        uncheckedItems + checkedItems
    }

    var uncheckedItems: [ListItem] {
        filter { !($0.checked ?? true) }
    }

    var checkedItems: [ListItem] {
        compactFilter { $0.checked }
    }

    var uncategorizedItems: [ListItem] {
        filter { $0.categoryV2 == nil }
    }

    var namesFormatted: String {
        compactMap { $0.name }.joined(separator: ", ")
    }

    // MARK: - Private Properties

    private var sortedByDateCreated: [ListItem] {
        sorted {
            guard
                let createdDate0 = $0.createdDate,
                let createdDate1 = $1.createdDate
            else {
                return false
            }
            return createdDate0 < createdDate1
        }
    }

    private var sortedAlphabetically: [ListItem] {
        sorted {
            guard
                let name0 = $0.name,
                let name1 = $1.name
            else {
                return false
            }

            return name0.localizedCaseInsensitiveCompare(name1) == .orderedAscending
        }
    }

    // MARK: - Methods

    func sorted(
        by sortStyle: List.ItemSortStyle,
        sortOrder: [String]? = nil
    ) -> [ListItem] {
        switch sortStyle {
        case .alphabetical:
            return sortedAlphabetically
        case .dateCreated:
            return sortedByDateCreated
        case .custom:
            return sortedCustom(sortOrder: sortOrder)
        }
    }

    func contains(id: String?) -> Bool {
        contains { $0.uuid == id }
    }

    func first(id: String?) -> ListItem? {
        first { $0.uuid == id }
    }

    func first(name: String?) -> ListItem? {
        first { $0.name?.sanitized == name?.sanitized }
    }

    func firstIndex(ofId id: String?) -> Int? {
        firstIndex { $0.uuid == id }
    }

    func getItemsWithCategoryId(_ id: String?) -> [ListItem] {
        filter { $0.categoryV2?.uuid == id }
    }

    func getItemsWithQuantityTypeId(_ id: String?) -> [ListItem] {
        filter { $0.quantityType?.uuid == id }
    }

    // MARK: - Mutating Methods

    mutating func removeCheckedItems() {
        self = filter { !($0.checked ?? true) }
    }

    // MARK: - Private methods

    private func sortedCustom(sortOrder: [String]?) -> [ListItem] {
        guard let sortOrder = sortOrder else {
            return self
        }
        return reorder(by: sortOrder)
    }
}
