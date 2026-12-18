import Foundation
import Mixpanel

extension ListItem {
    typealias Properties = (name: String, category: Category?, notes: String?, quantity: Int?, quantityType: QuantityType?)

    // MARK: - Properties

    var asRealmObject: ListItemRLM? {
        ListItemRLM(self)
    }

    // MARK: - Methods

    func overwriteFrom() {
        
    }

    func toPropertiesDict(listId: String) -> [String: MixpanelType] {
        [
            ListItem.Key.uuid.rawValue: uuid ?? "nil",
            ListItem.Key.name.rawValue: name ?? "nil",
            ListItem.Key.createdDate.rawValue: createdDate ?? "nil",
            ListItem.Key.checked.rawValue: checked ?? "nil",
            ListItem.Key.category.rawValue: categoryV2?.toPropertiesDict ?? "nil",
            ListItem.Key.notes.rawValue: notes ?? "nil",
            ListItem.Key.quantity.rawValue: quantity ?? "nil",
            ListItem.Key.list.rawValue: listId
        ]
    }

    // swiftlint:disable cyclomatic_complexity
    func differencesToPropertiesDict(
        _ otherListItem: ListItem
    ) -> [String: MixpanelType] {
        var dict: [String: MixpanelType] =
            [
                ListItem.Key.uuid.rawValue: uuid ?? "nil"
            ]
        ListItem.Key.allCases.forEach {
            switch $0 {
            case .name:
                if name != otherListItem.name {
                    dict[$0.rawValue] = createDictValueEntry(name, otherListItem.name)
                }
            case .checked:
                if checked != otherListItem.checked {
                    dict[$0.rawValue] = createDictValueEntry(checked, otherListItem.checked)
                }
            case .category:
                if categoryV2 != otherListItem.categoryV2 {
                    dict[$0.rawValue] = createDictValueEntry(
                        categoryV2?.toPropertiesDict,
                        otherListItem.categoryV2?.toPropertiesDict)
                }
            case .notes:
                if notes != otherListItem.notes {
                    dict[$0.rawValue] = createDictValueEntry(notes, otherListItem.notes)
                }
            case .quantity:
                if quantity != otherListItem.quantity {
                    dict[$0.rawValue] = createDictValueEntry(quantity, otherListItem.quantity)
                }
            default:
                break
            }
        }
        return dict
    }

    private func createDictValueEntry(
        _ value1: MixpanelType?,
        _ value2: MixpanelType?
    ) -> String? {
        "\(value1 ?? "nil") -> \(value2 ?? "nil")"
    }

    static func generate(
        properties: Properties
    ) -> ListItem {
        ListItem(
            uuid: UUID().uuidString,
            name: properties.name,
            checked: false,
            categoryV2: properties.category,
            notes: properties.notes,
            quantity: properties.quantity,
            quantityType: properties.quantityType,
            createdDate: Date())
    }
}
