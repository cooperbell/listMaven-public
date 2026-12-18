import Foundation

protocol ListViewModelCategorySortStyleViewDelegate: AnyObject {
    func listViewModel(
        _ listViewModel: ListViewModelProtocol,
        sortStyleUpdated sortStyle: List.CategorySortStyle,
        categoryOrder: [String]?
    )
}
