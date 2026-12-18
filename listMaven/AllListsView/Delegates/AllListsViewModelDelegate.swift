import Foundation

protocol AllListsViewModelDelegate: AnyObject {
    func allListsViewModelGetAllLists(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        completion: @escaping ([List]) -> Void
    )

    func allListsViewModelGetListsOrder(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        completion: @escaping ([String]?, Error?) -> Void
    )

    func allListsViewModel(
        updateListsOrder order: [String],
        completion: @escaping (Error?) -> Void
    )

    func allListsViewModelAddNewList(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        withName name: String,
        completion: @escaping (List?, Error?) -> Void
    )

    func allListsViewModel(
        updateList list: List,
        completion: @escaping (Error?) -> Void
    )

    func allListsViewModel(
        removeList list: List,
        completion: @escaping (Error?) -> Void
    )

    func allListsViewModelGenerateNewList(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        withName name: String
    ) -> List

    func allListsViewModelAddListItem(
        fromProperties props: ListItem.Properties,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    )

    func allListsViewModel(
        updateListItem listItem: ListItem,
        onList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    )

    func allListsViewModel(
        removeListItem listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    )

    func allListsViewModel(
        moveListItemToNewList listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithData destListId: String,
        completion: @escaping (Error?) -> Void
    )

    func allListsViewModel(
        _ viewModel: AllListsViewModel,
        getItemNamesForQuery query: String,
        completion: @escaping ([String]) -> Void
    )

    func allListsViewModel(
        removeHistoryItem item: String,
        completion: @escaping (Error?) -> Void
    )

    func allListsViewModelGetApplicableCategories(
        completion: @escaping ([Category]) -> Void
    )

    func allListsViewModelGetUserName(
        _ allListsViewModelProtocol: AllListsViewModelProtocol
    ) -> String?

    func allListsViewModelGetRecentItemCount(
        _ allListsViewModelProtocol: AllListsViewModelProtocol
    ) -> Int

    func allListsViewModelGetRecentItems(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        query: String?
    ) -> [RecentItemData]

    func allListsViewModel(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        addRecentItems: [RecentItemData],
        toList list: List
    )

    func allListsViewModelCanUserUploadLocalData(
        _ allListsViewModelProtocol: AllListsViewModelProtocol
    ) -> Bool

    func allListsViewModelUploadLocalData(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        completion: @escaping () -> Void
    )
}
