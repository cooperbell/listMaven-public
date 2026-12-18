import Foundation
import RealmSwift

class QuantityDataRLM: EmbeddedObject {
    @Persisted var quantity: Int = 0
    @Persisted var datesAdded: RealmSwift.List<Date>

    // MARK: - Init

    convenience init?(
        _ quantityData: AddedItemData.QuantityData
    ) {
        self.init()
        guard let quantity = quantityData.quantity else {
            return
        }
        self.quantity = quantity
        datesAdded.append(objectsIn: quantityData.datesAdded ?? [])
    }
}
