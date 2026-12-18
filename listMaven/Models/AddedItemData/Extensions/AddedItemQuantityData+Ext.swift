import Foundation

extension AddedItemData.QuantityData {
    // MARK: - Public Mutating Methods

    mutating func appendDate(_ date: Date) {
        datesAdded?.append(date)
    }

    // MARK: - Public Static Methods

    static func create(
        _ quantity: Int,
        currentDate: Date
    ) -> AddedItemData.QuantityData {
        AddedItemData.QuantityData(
            quantity: quantity,
            datesAdded: [currentDate])
    }
}
