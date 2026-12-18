import Foundation

@testable import listMaven

class AllListsViewRowFactory {
    static func stub(
        list: List = ListFactory.stubList(),
        inEditMode: Bool = true
    ) -> AllListsViewRow {
        AllListsViewRow(list: list)
    }
}
