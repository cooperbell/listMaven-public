import Foundation
import PorterStemmer2

extension AddedItemData.CategoryData {
    // MARK: - Public Mutating Methods

    mutating func appendDate(_ date: Date) {
        datesAdded?.append(date)
    }

    // MARK: - Public Static Methods

    static func create(
        _ category: String,
        currentDate: Date
    ) -> AddedItemData.CategoryData {
        let stemmer = PorterStemmer(withLanguage: .English)
        let categoryStem = stemmer?.stem(category)
        return AddedItemData.CategoryData(
            name: category,
            stem: categoryStem,
            datesAdded: [currentDate])
    }
}
