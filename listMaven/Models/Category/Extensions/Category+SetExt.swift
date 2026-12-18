import Foundation

extension Set where Element == Category {
    // MARK: - Methods

    func first(id uuid: String?) -> Category? {
        first { $0.uuid == uuid }
    }

    func getComplementFrom(
        _ categories: Set<Category>
    ) -> Set<Category> {
        let selfComplementedOnId = getComplementOf(categories) { $0.uuid }
        let selfNames = selfComplementedOnId.compactMap { $0.name?.sanitized }.asSet
        let otherCategoriesNames = categories.compactMap { $0.name?.sanitized }.asSet
        let complement = selfNames.getComplementOf(otherCategoriesNames)

        return complement
            .compactMap { elmt in first { $0.name?.sanitized == elmt } }
            .asSet
    }
}
