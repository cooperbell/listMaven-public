import Foundation
import Mixpanel

extension List {
    // MARK: - Private properties

    private var duplicateItems: [String?: [ListItem]] {
        guard let items = items else {
            return [:]
        }

        return Dictionary(grouping: items, by: \.uuid)
            .filter { $1.count > 1 }
    }

    // MARK: - Public Properties

    var toPropertiesDict: [String: MixpanelType] {
        [
            List.Key.uuid.rawValue: uuid ?? "nil",
            List.Key.name.rawValue: name ?? "nil",
            List.Key.createdDate.rawValue: createdDate ?? "nil"
        ]
    }

    var containsDuplicateItems: Bool {
        !duplicateItems.isEmpty
    }

    var visibleItems: [ListItem] {
        guard let items = items else {
            return []
        }

        return hideDoneItems ?? false ? items.uncheckedItems : items
    }

    var visibleItemCountDisplayValue: String {
        let prefix = visibleItems.count.asString
        let suffix = visibleItems.count == 1 ? "item" : "items"
        return prefix + " " + suffix
    }

    // MARK: - Static Methods

    static func generateNewList(
        withName name: String = "New List",
        itemSortStyle: List.ItemSortStyle = UserManagementService.itemSortStyleDefault,
        categorySortStyle: List.CategorySortStyle = UserManagementService.categorySortStyleDefault,
        hideDoneItems: Bool = true
    ) -> List {
        let name = name.isEmpty ? "New List" : name
        return List(
            uuid: UUID().uuidString,
            name: name,
            createdDate: Date(),
            listItemSortStyle: itemSortStyle,
            categorySortStyle: categorySortStyle,
            hideDoneItems: hideDoneItems)
    }

    // MARK: - Public Methods

    func differencesToPropertiesDict(
        _ otherList: List
    ) -> [String: MixpanelType] {
        var dict: [String: MixpanelType] =
            [
                List.Key.uuid.rawValue: uuid ?? "nil"
            ]
        List.Key.allCases.forEach {
            switch $0 {
            case .name:
                if name != otherList.name {
                    dict[$0.rawValue] = createDictValueEntry(name, otherList.name)
                }
            case .listItemSortStyle:
                if listItemSortStyle != otherList.listItemSortStyle {
                    dict[$0.rawValue] = createDictValueEntry(
                        listItemSortStyle?.rawValue,
                        otherList.listItemSortStyle?.rawValue)
                }
            case .categorySortStyle:
                if categorySortStyle != otherList.categorySortStyle {
                    dict[$0.rawValue] = createDictValueEntry(
                        categorySortStyle?.rawValue,
                        otherList.categorySortStyle?.rawValue)
                }
            default:
                break
            }
        }
        return dict
    }

    func isSectionCollapsed(
        _ listViewSectionType: ListViewSectionType
    ) -> Bool {
        collapsedSections?.contains(listViewSectionType) ?? false
    }

    func isSectionDoneCollapsed(
        _ listViewSectionType: ListViewSectionType
    ) -> Bool {
        collapsedDoneSections?.contains(listViewSectionType) ?? false
    }

    func getCheckedItemCount(
        forSection sectionType: ListViewSectionType
    ) -> Int? {
        items?.filter { item in
            guard item.checked ?? false else {
                return false
            }

            switch sectionType {
            case .uncategorized:
                return item.categoryV2 == nil
            case let .categorized(category):
                return item.categoryV2 == category
            }
        }.count
    }

    // MARK: - Mutating Methods

    mutating func overwriteDataFrom(
        _ list: List,
        ignoreItems: Bool
    ) {
        uuid = list.uuid
        name = list.name
        createdDate = list.createdDate
        listItemSortStyle = list.listItemSortStyle
        listItemOrder = list.listItemOrder
        categorySortStyle = list.categorySortStyle
        categoryOrder = list.categoryOrder
        collapsedSections = list.collapsedSections
        collapsedDoneSections = list.collapsedDoneSections
        hideDoneItems = list.hideDoneItems

        if !ignoreItems {
            items = list.items
        }
    }

    mutating func addOrRemoveCollapsedSection(
        _ listViewSectionType: ListViewSectionType
    ) {
        guard collapsedSections != nil else {
            self.collapsedSections = [listViewSectionType]
            return
        }

        if let index = collapsedSections?.firstIndex(of: listViewSectionType) {
            self.collapsedSections?.remove(at: index)
        } else {
            self.collapsedSections?.append(listViewSectionType)
        }
    }

    mutating func updateSectionCollapsed(
        listViewSectionType: ListViewSectionType,
        collapsed: Bool
    ) {
        guard collapsedSections != nil else {
            self.collapsedSections = [listViewSectionType]
            return
        }
        
        if collapsed {
            if collapsedSections?.firstIndex(of: listViewSectionType) == nil {
                self.collapsedSections?.append(listViewSectionType)
            }
        } else {
            if let index = collapsedSections?.firstIndex(of: listViewSectionType) {
                self.collapsedSections?.remove(at: index)
            }
        }
    }

    mutating func dedupeItems() {
        let itemIds = duplicateItems.compactMap { $0.key }
        itemIds.forEach { id in
            if let firstItem = items?.first(id: id) {
                items?.removeAll { $0.uuid == id }
                items?.append(firstItem)
            }
        }
    }

    // MARK: - Private Methods

    private func createDictValueEntry(
        _ value1: MixpanelType?,
        _ value2: MixpanelType?
    ) -> String? {
        "\(value1 ?? "nil") -> \(value2 ?? "nil")"
    }
}
