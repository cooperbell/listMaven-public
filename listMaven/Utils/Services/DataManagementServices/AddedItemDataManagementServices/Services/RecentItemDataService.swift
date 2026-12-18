import Foundation

protocol RecentItemDataServiceProtocol {
    func getRecentItemCount(_ addedItemData: [AddedItemData]) -> Int
    func getRecentItems(_ query: String?, addedItemData: [AddedItemData]) -> [RecentItemData]
}

class RecentItemDataService: RecentItemDataServiceProtocol {
    // MARK: - Private properties

    private var monthThreshold = Date.monthsAgo(2, from: Date())

    // MARK: - Public Methods

    func getRecentItemCount(
        _ addedItemData: [AddedItemData]
    ) -> Int {
        addedItemData.filterByDatesSoonerThan(monthThreshold).count
    }

    func getRecentItems(
        _ query: String?,
        addedItemData: [AddedItemData]
    ) -> [RecentItemData] {
        let soonerThanMonthThreshold = addedItemData.filterByDatesSoonerThan(monthThreshold)
        let sortedByDateDesc = soonerThanMonthThreshold.sortedByDateDesc
        let mappedRecentItemData = mapToRecentItemData(sortedByDateDesc)

        guard let query = query else {
            return mappedRecentItemData
        }

        let filteredOnQuery = filterOnQuery(query, recentItemData: mappedRecentItemData)
        return filteredOnQuery.sortedByCategoriesLast
    }

    // MARK: - Private Methods

    private func mapToRecentItemData(
        _ addedItemData: [AddedItemData]
    ) -> [RecentItemData] {
        addedItemData.compactMap {
            guard
                let itemName = $0.name,
                let itemMaxDate = $0.datesAdded?.max()
            else {
                return nil
            }

            let categoryName = getCategoryNameMatchingDate(itemMaxDate, categoryData: $0.categoryData)

            return RecentItemData(itemName: itemName, categoryName: categoryName)
        }
    }

    private func getCategoryNameMatchingDate(
        _ itemAddDate: Date,
        categoryData: [AddedItemData.CategoryData]?
    ) -> String? {
        guard let categoryData = categoryData else {
            return nil
        }

        let categoryDataMatch = categoryData.first(ofDate: itemAddDate)
        return categoryDataMatch?.name
    }

    private func filterOnQuery(
        _ query: String,
        recentItemData: [RecentItemData]
    ) -> [RecentItemData] {
        recentItemData.filter {
            let itemMatched = $0.itemName.containsRootSubstring(query, ignoreExactMatch: false)

            guard
                !itemMatched,
                let categoryName = $0.categoryName
            else {
                return itemMatched
            }

            return categoryName.containsRootSubstring(query, ignoreExactMatch: false)
        }
    }
}
