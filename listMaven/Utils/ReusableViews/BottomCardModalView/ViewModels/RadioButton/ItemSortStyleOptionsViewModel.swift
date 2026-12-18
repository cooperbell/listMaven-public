import Foundation

class ItemSortStyleOptionsViewModel: RadioButtonOptionsViewModel {
    // MARK: - Init

    init(
        selectedStyle: List.ItemSortStyle?,
        hideCustomValue: Bool = true,
        tag: Int? = nil,
        delegate: RadioButtonOptionsViewModelDelegate? = nil
    ) {
        let options: [RadioOption] = List.ItemSortStyle.allCases.compactMap {
            if $0 == .custom, hideCustomValue {
                return nil
            }

            let id = $0.id
            let title = $0.toString
            let selected = $0 == selectedStyle

            return RadioOption(id: id, title: title, selected: selected)
        }

        super.init(title: "Item Sorting", options: options, tag: tag, delegate: delegate)
    }
}
