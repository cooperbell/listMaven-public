import Foundation

extension Array where Element == AddedItemData.CategoryData {
    func first(ofDate date: Date) -> AddedItemData.CategoryData? {
        first {
            guard let datesAdded = $0.datesAdded else {
                return false
            }

            return datesAdded.contains(date)
        }
    }
}
