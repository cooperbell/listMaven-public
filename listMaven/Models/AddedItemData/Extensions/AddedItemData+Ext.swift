import Foundation
import PorterStemmer2

extension AddedItemData {
    // MARK: - Public Methods

    func indexOfCategory(_ category: String) -> Int? {
        categoryData?.firstIndex { $0.name == category }
    }

    func indexOfQuantity(_ quantity: Int) -> Int? {
        quantityData?.firstIndex { $0.quantity == quantity }
    }

    // MARK: - Public Mutating Methods

    mutating func appendDate(_ date: Date) {
        datesAdded?.append(date)
    }

    mutating func appendCategoryDate(
        _ date: Date,
        at index: Int
    ) {
        categoryData?[index].appendDate(date)
    }

    mutating func appendQuantityDate(
        _ date: Date,
        at index: Int
    ) {
        quantityData?[index].appendDate(date)
    }

    mutating func addCategoryData(
        _ category: String?,
        currentDate: Date
    ) {
        guard let category = category else {
            return
        }

        if let catIndex = indexOfCategory(category) {
            appendCategoryDate(currentDate, at: catIndex)
        } else {
            let newCategoryData = CategoryData.create(
                category,
                currentDate: currentDate)
            categoryData?.append(newCategoryData)
        }
    }

    mutating func addQuantityData(
        _ quantity: Int?,
        currentDate: Date
    ) {
        guard let quantity = quantity else {
            return
        }

        if let quanIndex = indexOfQuantity(quantity) {
            appendQuantityDate(currentDate, at: quanIndex)
        } else {
            let newQuantityData = QuantityData.create(
                quantity,
                currentDate: currentDate)
            quantityData?.append(newQuantityData)
        }
    }

    // MARK: - Public Static Methods

    static func create(
        _ listItem: ListItem,
        name: String,
        currentDate: Date
    ) -> AddedItemData {
        let stemmer = PorterStemmer(withLanguage: .English)
        let stem = stemmer?.stem(name.lowercased())

        var categoryDataArr: [CategoryData] = []
        if let categoryName = listItem.categoryV2?.name {
            let categoryData = CategoryData.create(
                categoryName,
                currentDate: currentDate)
            categoryDataArr.append(categoryData)
        }

        var quantityDataArr: [QuantityData] = []
        if let quantity = listItem.quantity {
            let quantityData = QuantityData.create(
                quantity,
                currentDate: currentDate)
            quantityDataArr.append(quantityData)
        }

        return AddedItemData(
            name: name,
            stem: stem,
            datesAdded: [currentDate],
            categoryData: categoryDataArr,
            quantityData: quantityDataArr)
    }
}
