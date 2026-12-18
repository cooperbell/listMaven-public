import Foundation

struct ListViewGroup {
    var sectionData: ListViewSection
    var rowData: [ListItem]
}

protocol ListViewModelDataSourceProtocol {
    typealias DataSourceElement = ListViewGroup
    typealias DataSource = [DataSourceElement]

    var dataSource: DataSource { get set }

    func update(list: List)
    func remove(at indexPath: IndexPath) -> ListItem?
    func insert(_ listItem: ListItem, at indexPath: IndexPath)
    func move(from sourceIndexPath: IndexPath, to destIndexPath: IndexPath)
    func getIndexPathOfListItem(_ listItem: ListItem) -> IndexPath?
    func getListViewGroup(at indexPath: IndexPath) -> ListViewGroup
    func getSectionCategory(at sectionIndex: Int) -> Category?
}

class ListViewModelDataSource: ListViewModelDataSourceProtocol {
    // MARK: - Init

    init(list: List) {
        self.list = list
        setupDataSource()
    }

    // MARK: - Private properties

    private var list: List

    // MARK: - Public properties

    var dataSource: DataSource = []

    // MARK: - Public methods

    func update(list: List) {
        self.list = list
        setupDataSource()
    }

    func remove(at indexPath: IndexPath) -> ListItem? {
        guard dataSourceContainsIndexPath(indexPath) else {
            return nil
        }

        return dataSource[indexPath.section]
            .rowData
            .remove(at: indexPath.row)
    }

    func insert(_ listItem: ListItem, at indexPath: IndexPath) {
        guard canInsertAt(indexPath) else {
            return
        }

        dataSource[indexPath.section]
            .rowData
            .insert(listItem, at: indexPath.row)
    }

    func move(
        from sourceIndexPath: IndexPath,
        to destIndexPath: IndexPath
    ) {
        guard let listItem = remove(at: sourceIndexPath) else {
            return
        }

        insert(listItem, at: destIndexPath)
    }

    func getIndexPathOfListItem(_ listItem: ListItem) -> IndexPath? {
        guard
            let sectionIndex = getSectionIndexOfItem(listItem),
            let rowIndex = getRowIndexOfItem(listItem, section: sectionIndex)
        else {
            return nil
        }

        return IndexPath(row: rowIndex, section: sectionIndex)
    }

    func getListViewGroup(at indexPath: IndexPath) -> ListViewGroup {
        dataSource[indexPath.section]
    }

    func getSectionCategory(
        at sectionIndex: Int
    ) -> Category? {
        switch dataSource[sectionIndex].sectionData.type {
        case let .categorized(category):
            return category
        case .uncategorized:
            return nil
        }
    }

    // MARK: - Setup methods

    private func setupDataSource() {
        guard let listItems = list.items else {
            return
        }

        let itemsBySectionType = organizeItemsBySectionType(listItems)
        let listViewGroups = transformDictToListViewGroups(itemsBySectionType)
        let sortedListViewGroups = listViewGroups.sorted(by: list.categorySortStyle, sortOrder: list.categoryOrder)

        dataSource = sortedListViewGroups
    }

    private func organizeItemsBySectionType(
        _ items: [ListItem]
    ) -> [ListViewSection: [ListItem]] {
        let itemsBySectionType = Dictionary.init(grouping: items) {
            determineSectionForItem($0)
        }

        var sortedItemsBySectionType: [ListViewSection: [ListItem]] = itemsBySectionType.compactMapValues {
            var itemsCopy = $0

            if list.hideDoneItems ?? false {
                itemsCopy.removeCheckedItems()
            }

            itemsCopy = sortSectionItems(itemsCopy)

            return itemsCopy
        }

        if list.hideDoneItems ?? false {
            sortedItemsBySectionType = sortedItemsBySectionType.filter { $0.value.isNotEmpty }
        }

        return sortedItemsBySectionType
    }

    private func transformDictToListViewGroups(
        _ itemsBySectionType: [ListViewSection: [ListItem]]
    ) -> [ListViewGroup] {
        itemsBySectionType.map { dictElement in
            let section = dictElement.key
            guard !section.collapsed else {
                return ListViewGroup(
                    sectionData: section,
                    rowData: [])
            }

            return ListViewGroup(
                sectionData: section,
                rowData: dictElement.value)
        }
    }

    private func determineSectionForItem(_ item: ListItem) -> ListViewSection {
        var type: ListViewSectionType
        var sectionItems: [ListItem]?
        var collapsed: Bool

        if let category = item.categoryV2 {
            type = .categorized(category: category)
            sectionItems = list.items?.getItemsWithCategoryId(category.uuid)
            collapsed = list.isSectionCollapsed(.categorized(category: category))
        } else {
            type = .uncategorized
            sectionItems = list.items?.uncategorizedItems
            collapsed = list.isSectionCollapsed(.uncategorized)
        }

        let hideDoneItems = list.hideDoneItems ?? false
        let shouldShowUncheckAllOption = !hideDoneItems && sectionItems?
            .checkedItems
            .isNotEmpty ?? false
        let shownItems = hideDoneItems ?
            sectionItems?.uncheckedItems :
            sectionItems
        let itemCount = shownItems?.count

        return ListViewSection(
            type: type,
            shouldShowUncheckAllOption: shouldShowUncheckAllOption,
            collapsed: collapsed,
            uncheckedItemCount: itemCount ?? 0)
    }

    private func sortSectionItems(_ listItems: [ListItem]) -> [ListItem] {
        var listItemsCopy = listItems
        if let listItemSortStyle = list.listItemSortStyle {
            listItemsCopy = listItems.sorted(by: listItemSortStyle, sortOrder: list.listItemOrder)
        }

        return listItemsCopy.sortedUncheckedFirst
    }

    // MARK: - Private methods

    private func dataSourceContainsIndexPath(_ indexPath: IndexPath) -> Bool {
        guard
            dataSource.indices.contains(indexPath.section),
            dataSource[indexPath.section].rowData.indices.contains(indexPath.row)
        else {
            return false
        }

        return true
    }

    private func canInsertAt(_ indexPath: IndexPath) -> Bool {
        guard
            dataSource.indices.contains(indexPath.section), // data source contains section
            indexPath.row <= dataSource[indexPath.section].rowData.lastIndex + 1 // item is being inserted no more than the last position
        else {
            return false
        }

        return true
    }

    private func getSectionIndexOfItem(_ listItem: ListItem) -> Int? {
        dataSource.firstIndex {
            $0.rowData.contains(id: listItem.uuid)
        }
    }

    private func getRowIndexOfItem(_ listItem: ListItem, section: Int) -> Int? {
        dataSource[section].rowData.firstIndex {
            $0.uuid == listItem.uuid
        }
    }
}
