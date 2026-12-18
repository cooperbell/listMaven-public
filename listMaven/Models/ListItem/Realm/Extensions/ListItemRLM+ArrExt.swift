import Foundation

extension Array where Element == ListItemRLM {
    // MARK: - Methods

    func contains(id: String) -> Bool {
        contains { $0._id == id }
    }

    func getItemsWithCategoryId(_ id: String?) -> [ListItemRLM] {
        filter { $0.category == id }
    }

    func getItemsWithQuantityTypeId(_ id: String?) -> [ListItemRLM] {
        filter { $0.quantityType == id }
    }
}
