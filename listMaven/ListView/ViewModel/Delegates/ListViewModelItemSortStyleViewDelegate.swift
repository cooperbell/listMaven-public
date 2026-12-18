import Foundation

protocol ListViewModelItemSortStyleViewDelegate: AnyObject {
    func listViewModel(
        _ listViewModel: ListViewModelProtocol,
        sortStyleUpdated sortStyle: List.ItemSortStyle
    )
}
