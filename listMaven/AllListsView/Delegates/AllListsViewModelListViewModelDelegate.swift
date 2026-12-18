import Foundation

protocol AllListsViewModelListViewModelDelegate: AnyObject {
    func allListsViewModelGetListId(
        _ allListsViewModel: AllListsViewModelProtocol
    ) -> String?

    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        listUpdated list: List
    )
}
