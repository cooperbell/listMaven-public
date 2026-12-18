import Foundation
import RealmSwift

class CategoryDataRLM: EmbeddedObject {
    @Persisted var name: String = ""
    @Persisted var stem: String?
    @Persisted var datesAdded: RealmSwift.List<Date>

    // MARK: - Init

    convenience init?(
        _ categoryData: AddedItemData.CategoryData
    ) {
        self.init()
        name = categoryData.name ?? ""
        stem = categoryData.stem ?? ""
        datesAdded.append(objectsIn: categoryData.datesAdded ?? [])
    }
}
