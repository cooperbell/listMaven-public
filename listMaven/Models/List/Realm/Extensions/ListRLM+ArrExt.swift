import Foundation

extension Array where Element == ListRLM {
    // MARK: - Properties

    var asLists: [List] {
        map { List($0) }
    }

    var allItems: [ListItemRLM] {
        compactMap { $0.items }
            .flatMap { $0 }
    }

    // MARK: - Methods

    func first(id: String?) -> ListRLM? {
        first { $0._id == id }
    }

    func filterListsAndItemsOnCategory(
        categoryId: String
    ) -> [(list: ListRLM, items: [ListItemRLM])] {
        let allItemsWithCategory = allItems.getItemsWithCategoryId(categoryId)

        guard !allItemsWithCategory.isEmpty else {
            return []
        }

        let filteredListandItems: [(list: ListRLM, items: [ListItemRLM])] = compactMap { list in
            let items = list.items.asArray.filter { allItemsWithCategory.contains(id: $0._id) }
            return (list, items)
        }

        return filteredListandItems
    }

    func filterListsAndItemsOnQuantityType(
        quantityTypeId: String
    ) -> [(list: ListRLM, items: [ListItemRLM])] {
        let allItemsWithQuantityType = allItems.getItemsWithQuantityTypeId(quantityTypeId)

        guard !allItemsWithQuantityType.isEmpty else {
            return []
        }

        let filteredListandItems: [(list: ListRLM, items: [ListItemRLM])] = compactMap { list in
            let items = list.items.asArray.filter { allItemsWithQuantityType.contains(id: $0._id) }
            return (list, items)
        }

        return filteredListandItems
    }
}
