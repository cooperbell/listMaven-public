import Foundation

@testable import listMaven

class ListItemRLMFactory {
    static func stubListItemRLM(
        listItem: ListItem = ListItemFactory.stubListItem()
    ) -> ListItemRLM {
        ListItemRLM(listItem)!
    }

    static func stubListItemRLMArray(
        numElements: Int = Int.random(in: 2..<5)
    ) -> [ListItemRLM] {
        var arr: [ListItemRLM] = []
        for _ in 0..<numElements { arr.append(stubListItemRLM()) }
        return arr
    }
}
