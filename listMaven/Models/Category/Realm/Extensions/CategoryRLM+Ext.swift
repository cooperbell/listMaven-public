import Foundation

extension CategoryRLM {
    // MARK: - Methods

    func overwriteFrom(_ category: Category) {
        if let categoryName = category.name {
            name = categoryName
        }

        if let commonCategory = category.commonCategory {
            self.commonCategory = commonCategory.rawValue
        }
    }
}
