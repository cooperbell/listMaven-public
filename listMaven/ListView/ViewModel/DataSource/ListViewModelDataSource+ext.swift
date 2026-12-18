import UIKit

extension Array where Element == ListViewModelDataSourceProtocol.DataSourceElement {
    // MARK: - Properties

    var allListItems: [ListItem] {
        flatMap {
            $0.rowData.compactMap { $0 }
        }
    }

    // MARK: - Methods

    func getListItem(at indexPath: IndexPath) -> ListItem? {
        guard
            self.indices.contains(indexPath.section),
            self[indexPath.section].rowData.indices.contains(indexPath.row)
        else {
            return nil
        }

        return self[indexPath.section].rowData[indexPath.row]
    }

    func getListViewSection(from section: ListViewSectionType) -> ListViewSection? {
        first { $0.sectionData.type == section }?.sectionData
    }

    func getListViewSection(fromHash hashValue: Int) -> ListViewSection? {
        first { $0.sectionData.hashValue == hashValue }?.sectionData
    }

    func getListViewGroup(
        fromSectionType sectionType: ListViewSectionType
    ) -> ListViewGroup? {
        first { $0.sectionData.type == sectionType }
    }

    func getListViewGroupIndex(
        fromSectionType sectionType: ListViewSectionType
    ) -> Int? {
        firstIndex { $0.sectionData.type == sectionType }
    }

    func sorted(
        by sortStyle: List.CategorySortStyle?,
        sortOrder: [String]? = nil
    ) -> [ListViewGroup] {
        guard let sortStyle = sortStyle else {
            return sorted { sortAtoZ($0.sectionData.type, $1.sectionData.type) }
        }

        switch sortStyle {
        case .aToz:
            return sorted { sortAtoZ($0.sectionData.type, $1.sectionData.type) }
        case .zToA:
            return sorted { sortZtoA($0.sectionData.type, $1.sectionData.type) }
        case .custom:
            return sorted { sortedCustom($0.sectionData.type, $1.sectionData.type, preferredOrder: sortOrder) }
        }
    }

    // MARK: - Private methods

    private func sortAtoZ(
        _ case0: ListViewSectionType,
        _ case1: ListViewSectionType
    ) -> Bool {
        switch (case0, case1) {
        case (.uncategorized, .categorized):
            return true
        case let (.categorized(category0), .categorized(category1)):
            guard
                let name0 = category0.name,
                let name1 = category1.name
            else {
                return false
            }
            return name0.localizedCaseInsensitiveCompare(name1) == .orderedAscending
        default:
            return false
        }
    }

    private func sortZtoA(
        _ case0: ListViewSectionType,
        _ case1: ListViewSectionType
    ) -> Bool {
        switch (case0, case1) {
        case (.uncategorized, .categorized):
            return true
        case let (.categorized(category0), .categorized(category1)):
            guard
                let name0 = category0.name,
                let name1 = category1.name
            else {
                return false
            }
            return name0.localizedCaseInsensitiveCompare(name1) == .orderedDescending
        default:
            return false
        }
    }

    private func sortedCustom(
        _ case0: ListViewSectionType,
        _ case1: ListViewSectionType,
        preferredOrder: [String]?
    ) -> Bool {
        switch (case0, case1) {
        case (.uncategorized, .categorized):
            return true
        case let (.categorized(category0), .categorized(category1)):
            guard
                let name0 = category0.name,
                let name1 = category1.name,
                let sortOrder = preferredOrder
            else {
                return false
            }
            return String.compareAccordingToOrder(
                sortOrder,
                case0: name0,
                case1: name1)
        default:
            return false
        }
    }
}
