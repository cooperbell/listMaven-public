import Foundation
import RealmSwift

extension AddedItemDataRLM {
    // MARK: - Methods

    func overwriteFrom(_ addedItemData: AddedItemData) {
        if let name = addedItemData.name {
            self.name = name
        }

        stem = addedItemData.stem ?? ""

        // catch all
        datesAdded.removeAll()
        datesAdded.append(objectsIn: addedItemData.datesAdded ?? [])

        // catch all
        categoryData.removeAll()
        let mappedCategories = addedItemData.categoryData?.compactMap { CategoryDataRLM($0) }
        categoryData.append(objectsIn: mappedCategories ?? [])

        // catch all
        quantityData.removeAll()
        let mappedQuantities = addedItemData.quantityData?.compactMap { QuantityDataRLM($0) }
        quantityData.append(objectsIn: mappedQuantities ?? [])
    }
}
