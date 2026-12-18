import Foundation
import RealmSwift

extension ListRLM {
    // MARK: - Methods

    func overwriteFrom(_ list: List) {
        if let name = list.name {
            self.name = name
        }

        if let listItemSortStyle = list.listItemSortStyle {
            self.listItemSortStyle = listItemSortStyle.rawValue
        }

        if let categorySortStyle = list.categorySortStyle {
            self.categorySortStyle = categorySortStyle.rawValue
        }

        if let items = list.items {
            self.items.removeAll()
            self.items.append(objectsIn: items.asRealmObjects)
        }

        if let listItemOrder = list.listItemOrder {
            self.listItemOrder.removeAll()
            self.listItemOrder.append(objectsIn: listItemOrder)
        }

        if let categoryOrder = list.categoryOrder {
            self.categoryOrder.removeAll()
            self.categoryOrder.append(objectsIn: categoryOrder)
        }

        if let collapsedSections = list.collapsedSections {
            self.collapsedSections.removeAll()
            self.collapsedSections.append(objectsIn: collapsedSections.encoded)
        }

        if let collapsedDoneSections = list.collapsedDoneSections {
            self.collapsedDoneSections.removeAll()
            self.collapsedDoneSections.append(objectsIn: collapsedDoneSections.encoded)
        }

        if let hideDoneItems = list.hideDoneItems {
            self.hideDoneItems = hideDoneItems
        }
    }
}
