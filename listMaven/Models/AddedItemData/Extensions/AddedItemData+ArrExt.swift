import Foundation

extension Array where Element == AddedItemData {
    // MARK: - Properties

    var names: [String] {
        compactMap { $0.name }
    }

    var sortedByDateDesc: [AddedItemData] {
        sorted {
            guard
                let mostRecentDate1 = $0.datesAdded?.max(),
                let mostRecentDate2 = $1.datesAdded?.max()
            else {
                return false
            }

            return mostRecentDate1.soonerThan(mostRecentDate2)
        }
    }

    // MARK: - Public Mutating Methods

    mutating func addListItemData(
        _ listItem: ListItem,
        currentDate: Date
    ) {
        guard let name = listItem.name else { return }
        if let index = firstIndexOfName(name) {
            self[index].appendDate(currentDate)
            self[index].addCategoryData(listItem.categoryV2?.name, currentDate: currentDate)
            self[index].addQuantityData(listItem.quantity, currentDate: currentDate)
        } else {
            let addedItemData = AddedItemData.create(
                listItem,
                name: name,
                currentDate: currentDate)
            append(addedItemData)
        }
    }

    // MARK: - Public methods

    func firstIndexOfName(_ name: String) -> Int? {
        firstIndex { $0.name == name }
    }

    func filterByDatesSoonerThan(_ date: Date?) -> [AddedItemData] {
        filter {
            guard
                let mostRecentDate = $0.datesAdded?.max(),
                let date = date
            else {
                return true
            }

            return mostRecentDate.soonerThan(date)
        }
    }
}
