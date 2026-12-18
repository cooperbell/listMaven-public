import Foundation

class CategorySortStyleOptionsViewModel: RadioButtonOptionsViewModel {
    // MARK: - Init

    init(
        selectedStyle: List.CategorySortStyle?,
        tag: Int? = nil,
        delegate: RadioButtonOptionsViewModelDelegate? = nil
    ) {
        let options: [RadioOption] = List.CategorySortStyle.allCases.compactMap {
            guard $0 != .custom else {
                return nil
            }

            let id = $0.id
            let title = $0.toString
            let selected = $0 == selectedStyle

            return RadioOption(id: id, title: title, selected: selected)
        }
        
        super.init(title: "Category Sorting", options: options, tag: tag, delegate: delegate)
    }
}
