import Foundation

struct AddedItemData: Codable, Equatable, Hashable {
    var name: String?
    var stem: String?
    var datesAdded: [Date]?
    var categoryData: [CategoryData]?
    var quantityData: [QuantityData]?

    struct CategoryData: Codable, Equatable, Hashable {
        var name: String?
        var stem: String?
        var datesAdded: [Date]?

        init(
            name: String? = nil,
            stem: String? = nil,
            datesAdded: [Date]? = nil
        ) {
            self.name = name
            self.stem = stem
            self.datesAdded = datesAdded
        }

        init(_ realmObj: CategoryDataRLM) {
            name = realmObj.name
            stem = realmObj.stem
            datesAdded = realmObj.datesAdded.asArray
        }
    }

    struct QuantityData: Codable, Equatable, Hashable {
        var quantity: Int?
        var datesAdded: [Date]?

        init(
            quantity: Int? = nil,
            datesAdded: [Date]? = nil
        ) {
            self.quantity = quantity
            self.datesAdded = datesAdded
        }

        init(_ realmObj: QuantityDataRLM) {
            quantity = realmObj.quantity
            datesAdded = realmObj.datesAdded.asArray
        }
    }

    init(
        name: String? = nil,
        stem: String? = nil,
        datesAdded: [Date]? = nil,
        categoryData: [AddedItemData.CategoryData]? = nil,
        quantityData: [AddedItemData.QuantityData]? = nil
    ) {
        self.name = name
        self.stem = stem
        self.datesAdded = datesAdded
        self.categoryData = categoryData
        self.quantityData = quantityData
    }

    init(_ realmObj: AddedItemDataRLM) {
        name = realmObj.name
        stem = realmObj.stem
        datesAdded = realmObj.datesAdded.asArray
        categoryData = realmObj.categoryData.map { CategoryData($0) }
        quantityData = realmObj.quantityData.map { QuantityData($0) }
    }
}
