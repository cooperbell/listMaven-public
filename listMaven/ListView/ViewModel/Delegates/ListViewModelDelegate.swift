protocol ListViewModelDelegate: AnyObject {
    func listViewModelGetAllListNamesAndIds(
        _ viewModel: ListViewModelProtocol
    ) -> [(listName: String, listId: String)]?

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        shouldMoveListItem listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String,
        completion: @escaping (Error?) -> Void
    )

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        shouldRemoveList list: List,
        completion: @escaping (Error?) -> Void
    )

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        getItemNamesForQuery query: String,
        completion: @escaping ([String]) -> Void
    )

    func listViewModelGetApplicableCategories(
        _ viewModel: ListViewModelProtocol
    ) -> [Category]

    func listViewModelAddCategory(
        _ viewModel: ListViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    )

    func listViewModelGetQuantityTypes(
        _ viewModel: ListViewModelProtocol
    ) -> [QuantityType]

    func listViewModelAddQuantityType(
        _ viewModel: ListViewModelProtocol,
        name: String
    ) -> Error?

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        updateList list: List,
        completion: @escaping (Error?) -> Void
    )

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        addListItem listItem: ListItem,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    )

    func listViewModelAddListItem(
        _ viewModel: ListViewModelProtocol,
        fromProperties props: ListItem.Properties,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    )

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        removeListItem listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    )

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        updateListItem listItem: ListItem,
        onList list: List
    ) -> (ListItem?, Error?)

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        moveItemToNewList listName: String,
        fromListWithId srcListId: String?,
        listItem: ListItem,
        completion: @escaping (Error?) -> Void
    )

    func listViewModelRemoveHistoryItem(
        _ viewModel: ListViewModelProtocol,
        byName item: String,
        completion: @escaping (Error?) -> Void
    )

    func listViewModelGetRecentItemCount(
        _ viewModel: ListViewModelProtocol
    ) -> Int

    func listViewModelGetRecentItems(
        _ viewModel: ListViewModelProtocol,
        query: String?
    ) -> [RecentItemData]

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        addRecentItems: [RecentItemData],
        toList list: List
    )
}
