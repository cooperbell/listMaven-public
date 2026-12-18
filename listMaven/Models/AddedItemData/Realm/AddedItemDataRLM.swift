import Foundation
import RealmSwift

class AddedItemDataRLM: Object {
    @Persisted var _id: String = ""
    @Persisted var _partition: String = ""
    @Persisted var name: String = ""
    @Persisted var stem: String?
    @Persisted var datesAdded: RealmSwift.List<Date>
    @Persisted var categoryData: RealmSwift.List<CategoryDataRLM>
    @Persisted var quantityData: RealmSwift.List<QuantityDataRLM>

    override static func primaryKey() -> String? {
        "_id"
    }

    // MARK: - Init

    convenience init?(
        _ addedItemData: AddedItemData,
        partition: String
    ) {
        self.init()
        _id = UUID().uuidString
        _partition = partition
        name = addedItemData.name ?? ""
        stem = addedItemData.stem ?? ""
        datesAdded.append(objectsIn: addedItemData.datesAdded ?? [])

        if let categoryData = addedItemData.categoryData {
            let categoryDataRLMArr = categoryData.compactMap { CategoryDataRLM($0) }
            self.categoryData.append(objectsIn: categoryDataRLMArr)
        }

        if let quantityData = addedItemData.quantityData {
            let quantityDataRLMArr = quantityData.compactMap { QuantityDataRLM($0) }
            self.quantityData.append(objectsIn: quantityDataRLMArr)
        }
    }
}
