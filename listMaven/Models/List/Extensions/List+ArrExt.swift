import Foundation

extension Array where Element == List {
    // MARK: - Properties

    var ids: [String] {
        compactMap { $0.uuid }
    }

    var allItems: [ListItem] {
        compactMap { $0.items }
            .flatMap { $0 }
    }

    private var sortedByDateCreated: [List] {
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

    // MARK: - Methods

    func sortedByOrder(order: [String]?) -> [List] {
        guard
            let order = order,
            !order.isEmpty
        else {
            return sortedByDateCreated
        }

        return reorder(by: order)
    }

    func firstIndex(of listId: String?) -> Int? {
        firstIndex { $0.uuid == listId }
    }

    func first(id: String?) -> List? {
        first { $0.uuid == id }
    }

    func containsListWithId(_ id: String?) -> Bool {
        firstIndex { $0.uuid == id } != nil
    }

    func filterListsAndItemsOnCategory(
        categoryId: String
    ) -> [(list: List, items: [ListItem])] {
        let allItemsWithCategory = allItems.getItemsWithCategoryId(categoryId)

        guard !allItemsWithCategory.isEmpty else {
            return []
        }

        return compactMap { list in
            guard
                let items = list.items?.filter({ allItemsWithCategory.contains($0) })
            else {
                return nil
            }

            return (list, items)
        }
    }

    func filterListsAndItemsOnQuantityType(
        quantityTypeId: String
    ) -> [(list: List, items: [ListItem])] {
        let allItemsWithQuantityType = allItems.getItemsWithQuantityTypeId(quantityTypeId)

        guard !allItemsWithQuantityType.isEmpty else {
            return []
        }

        return compactMap { list in
            guard
                let items = list.items?.filter({ allItemsWithQuantityType.contains($0) })
            else {
                return nil
            }

            return (list, items)
        }
    }
}
