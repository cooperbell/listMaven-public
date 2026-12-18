import Foundation
import Mixpanel

// swiftlint:disable nesting
extension MavenMixpanel {
    enum Event {
        case list(ListEvent)
        case item(ItemEvent)
        case sendListLinkCreated
        case listReceived
        case reviewRequested
        case pageView
        case account(AccountEvent)

        enum ListEvent {
            case created
            case updated
            case removed
        }

        enum ItemEvent {
            case created
            case updated
            case removed
        }

        enum AccountEvent {
            case removed
        }

        var toString: String {
            switch self {
            case .list(.created):
                return "listCreated"
            case .list(.updated):
                return "listUpdated"
            case .list(.removed):
                return "listRemoved"
            case .item(.created):
                return "itemCreated"
            case .item(.updated):
                return "itemUpdated"
            case .item(.removed):
                return "itemRemoved"
            case .account(.removed):
                return "accountRemoved"
            default:
                return "\(self)"
            }
        }
    }
}

extension MavenMixpanel.Event {
    func getPropertiesFrom(
        _ data: Any?
    ) -> Properties? {
        switch self {
        case .list(.created):
            return getListCreatedProperties(from: data)
        case .list(.updated):
            return getListUpdatedProperties(from: data)
        case .list(.removed):
            return getListRemovedProperties(from: data)
        case .item(.created):
            return getItemAddedProperties(from: data)
        case .item(.updated):
            return getItemUpdatedProperties(from: data)
        case .item(.removed):
            return getItemRemovedProperties(from: data)
        case .sendListLinkCreated:
            return getSendListLinkCreatedProperties(from: data)
        case .listReceived:
            return getListReceivedProperties(from: data)
        case .account(.removed):
            return getAccountRemovedProperties(from: data)
        default:
            return nil
        }
    }

    private func getListCreatedProperties(
        from data: Any?
    ) -> Properties? {
        if let list = data as? List {
            return list.toPropertiesDict
        }
        return nil
    }

    private func getListUpdatedProperties(
        from data: Any?
    ) -> Properties? {
        if let lists = data as? (List, List) {
            return lists.0.differencesToPropertiesDict(lists.1)
        }
        return nil
    }

    private func getListRemovedProperties(
        from data: Any?
    ) -> Properties? {
        if let list = data as? List {
            return [List.Key.uuid.rawValue: list.uuid ?? "nil"]
        }
        return nil
    }

    private func getItemAddedProperties(
        from data: Any?
    ) -> Properties? {
        if let itemData = data as? (ListItem, String) {
            return itemData.0.toPropertiesDict(listId: itemData.1)
        }
        return nil
    }

    private func getItemUpdatedProperties(
        from data: Any?
    ) -> Properties? {
        if let itemData = data as? (ListItem, ListItem) {
            return itemData.0.differencesToPropertiesDict(itemData.1)
        }
        return nil
    }

    private func getItemRemovedProperties(
        from data: Any?
    ) -> Properties? {
        if let listItemData = data as? (String, String) {
            return [
                ListItem.Key.uuid.rawValue: listItemData.0,
                "listId": listItemData.1
            ]
        }
        return nil
    }

    private func getSendListLinkCreatedProperties(
        from data: Any?
    ) -> Properties? {
        if let listId = data as? String {
            return ["listId": listId]
        }
        return nil
    }

    private func getListReceivedProperties(
        from data: Any?
    ) -> Properties? {
        if let msg = data as? String {
            return ["importStatus": msg]
        }
        return nil
    }

    private func getAccountRemovedProperties(
        from data: Any?
    ) -> Properties? {
        if let msg = data as? String {
            return ["accountId": msg]
        }
        return nil
    }
}
