import Foundation
@testable import listMaven

class AddedItemDataFactory {
    static func stubAddedItemDataArray(
        numElements: Int = Int.random(in: 2..<5)
    ) -> [AddedItemData] {
        var arr: [AddedItemData] = []
        for _ in 0..<numElements { arr.append(stubAddedItemData()) }
        return arr
    }

    static func stubAddedItemData(
        name: String = String(UUID().uuidString.prefix(6)),
        stem: String = String(UUID().uuidString.prefix(3)),
        datesAdded: [Date] = DateFactory.stubDateArray(),
        categoryData: [AddedItemData.CategoryData] = stubCategoryDataArray(),
        quantityDate: [AddedItemData.QuantityData] = stubQuantityDataArray()
    ) -> AddedItemData {
        AddedItemData(
            name: name,
            stem: stem,
            datesAdded: datesAdded,
            categoryData: categoryData,
            quantityData: quantityDate)
    }
    
    static func stubCategoryDataArray(
        numElements: Int = Int.random(in: 2..<5)
    ) -> [AddedItemData.CategoryData] {
        var arr: [AddedItemData.CategoryData] = []
        for _ in 0..<numElements { arr.append(stubCategoryData()) }
        return arr
    }
    
    static func stubQuantityDataArray(
        numElements: Int = Int.random(in: 2..<5)
    ) -> [AddedItemData.QuantityData] {
        var arr: [AddedItemData.QuantityData] = []
        for _ in 0..<numElements { arr.append(stubQuantityData()) }
        return arr
    }
    
    static func stubCategoryData(
        name: String = "fakeName",
        stem: String = "fakeStem",
        datesAdded: [Date] = DateFactory.stubDateArray()
    ) -> AddedItemData.CategoryData {
        AddedItemData.CategoryData(
            name: name,
            stem: stem,
            datesAdded: datesAdded)
    }
    
    static func stubQuantityData() -> AddedItemData.QuantityData {
        AddedItemData.QuantityData(
            quantity: Int.random(in: 0..<10),
            datesAdded: DateFactory.stubDateArray())
    }
}
