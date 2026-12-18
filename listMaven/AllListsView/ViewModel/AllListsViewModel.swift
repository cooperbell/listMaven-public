import Foundation
import UIKit

protocol AllListsViewModelProtocol: ListViewModelDelegate, CustomUITableViewDiffableDataSourceDelegate {
    var dataSource: [AllListsRowType] { get }
    var viewControllerDelegate: AllListsViewModelViewControllerDelegate? { get set }
    var listViewModelDelegate: AllListsViewModelListViewModelDelegate? { get set }

    func getRowType(at indexPath: IndexPath) -> AllListsRowType
    func heightForRow(at indexPath: IndexPath) -> CGFloat
    func editTrailingSwipeActionTapped(at indexPath: IndexPath)
    func removeTrailingSwipeActionTapped(at indexPath: IndexPath, completion: @escaping (Bool) -> Void)
    func itemCanBeMoved(indexPath: IndexPath) -> Bool
    func itemMoved(from srcIndexPath: IndexPath, to destIndexPath: IndexPath)
    func viewDidAppear()
    func optionsButtonTapped()

    func getAllListsTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> AllListsTableViewCellViewModelProtocol?

    func getCreateNewListViewModel() -> TableViewActionButtonViewModelProtocol

    func getListViewModel(at indexPath: IndexPath) -> ListViewModelProtocol?
}

enum AllListsSectionType: Hashable, Equatable {
    case lists
}

enum AllListsRowType: Hashable {
    case list(AllListsViewRow)
}

struct AllListsViewRow: Hashable {
    var list: List
}

enum AllListsViewModelError: Error {
    case addNewListError(String)
    case removeListError(String)
}

class AllListsViewModel: AllListsViewModelProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(dataManagementService: DataManagementServiceProtocol) {
        self.dataManagementService = dataManagementService
        self.dataManagementService.delegate = self
        setupObservers()
        updateLists {
            self.viewControllerDelegate?.allListsViewModelRefreshView(self, completion: nil)
        }
    }

    // MARK: - Private properties

    private var lists: [List] = []

    private var localDataUploadPromptChecked = false

    private weak var appDelegate = UIApplication.shared.delegate as? AppDelegate

    // MARK: - Public Properties

    var dataSource: [AllListsRowType] {
        lists.map {
            .list(AllListsViewRow(list: $0))
        }
    }

    var mavenUserDefaults: MavenUserDefaultsProtocol = MavenUserDefaults()

    var dataManagementService: DataManagementServiceProtocol

    var notificationCenter: MavenNotificationCenterProtocol = MavenNotificationCenter()

    var theme: MavenThemeProtocol = MavenTheme.shared

    weak var viewControllerDelegate: AllListsViewModelViewControllerDelegate?

    weak var listViewModelDelegate: AllListsViewModelListViewModelDelegate?

    weak var settingsViewModelDelegate: AllListsViewModelSettingsViewModelDelegate?

    // MARK: - Setup Methods

    private func setupObservers() {
        notificationCenter.addObserver(
            self,
            selector: #selector(recievedList(_:)),
            name: .recievedListData,
            object: nil)

        notificationCenter.addObserver(
            self,
            selector: #selector(recievedListError(_:)),
            name: .receivedListDataError,
            object: nil)

        notificationCenter.addObserver(
            self,
            selector: #selector(recievedListError(_:)), // for now, default to send list context
            name: .dynamicLinkParsingError,
            object: nil)

        notificationCenter.addObserver(
            self,
            selector: #selector(themeUpdated(_:)),
            name: .themeUpdated,
            object: nil)
    }

    // MARK: - Public Methods

    func getRowType(at indexPath: IndexPath) -> AllListsRowType {
        dataSource[indexPath.row]
    }

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        indexPath.row == 0 ? 110 : 92
    }

    func editTrailingSwipeActionTapped(at indexPath: IndexPath) {
        refreshView()
    }

    func removeTrailingSwipeActionTapped(
        at indexPath: IndexPath,
        completion: @escaping (Bool) -> Void
    ) {
        guard let list = dataSource.getList(at: indexPath) else {
            completion(false)
            return
        }
        removeListOrVerifyRemove(list) { completion($0) }
    }

    func itemCanBeMoved(indexPath: IndexPath) -> Bool {
        dataSource.count > 1
    }

    func itemMoved(
        from srcIndexPath: IndexPath,
        to destIndexPath: IndexPath
    ) {
        guard
            let srcList = dataSource.getList(at: srcIndexPath),
            let srcListIndex = lists.firstIndex(of: srcList.uuid),
            let destList = dataSource.getList(at: destIndexPath),
            let destListIndex = lists.firstIndex(of: destList.uuid)
        else {
            return
        }

        lists.remove(at: srcListIndex)
        lists.insert(srcList, at: destListIndex)
        updateListsOrder()
    }

    func getAllListsTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> AllListsTableViewCellViewModelProtocol? {
        guard case let .list(row) = dataSource[indexPath.row] else {
            return nil
        }

        return AllListsTableViewCellViewModel(list: row.list)
    }

    func getCreateNewListViewModel() -> TableViewActionButtonViewModelProtocol {
        let defaultItemSortStyle = dataManagementService.getDefaultListItemSortStyle()
        let defaultCategorySortStyle = dataManagementService.getDefaultCategorySortStyle()

        return CreateNewListViewModel(
            itemSortStyle: defaultItemSortStyle,
            categorySortStyle: defaultCategorySortStyle,
            delegate: self)
    }

    func getListViewModel(
        at indexPath: IndexPath
    ) -> ListViewModelProtocol? {
        guard
            dataSource.indices.contains(indexPath.row),
            case let .list(row) = dataSource[indexPath.row]
        else {
            return nil
        }

        let listViewModel = ListViewModel(list: row.list, delegate: self)
        listViewModelDelegate = listViewModel

        return listViewModel
    }

    func viewDidAppear() {
        if SessionManager.shared.showOverview {
            let viewModel = OverviewViewModel()
            viewControllerDelegate?.allListsViewModelPresentTableViewActionButtonView(
                self,
                withViewModel: viewModel)
        } else if !localDataUploadPromptChecked {
            promptForLocalDataMergeIfNeeded()
            localDataUploadPromptChecked = true
        }
    }

    func optionsButtonTapped() {
        presentSettingsView()
    }

    // MARK: - Private functions

    private func addNewList(
        name: String,
        completion: ((List?, Error?) -> Void)?
    ) {
        var addedList: List?
        dataManagementService.addNewList(name: name) { list, error in
            guard
                error == nil,
                let list = list
            else {
                if let addedList = addedList,
                    let listIndex = self.lists.firstIndex(of: addedList.uuid) {
                    self.lists.remove(at: listIndex)
                }
                let msg = error?.toString ?? "add list error"
                let error = AllListsViewModelError.addNewListError(msg)
                completion?(nil, error)
                return
            }

            self.lists.append(list)
            self.updateListsOrder()
            addedList = list
            completion?(list, nil)
        }
    }

    private func updateLists(
        completion: @escaping () -> Void
    ) {
        dataManagementService.getLists { lists in
            self.getListsOrder { listsOrder in
                self.lists = lists.sortedByOrder(order: listsOrder)
                completion()
            }
        }
    }

    private func getListsOrder(
        completion: @escaping ([String]?) -> Void
    ) {
        dataManagementService.getListOrder {
            completion($0)
        }
    }

    private func updateListsOrder() {
        let order = lists.ids
        dataManagementService.updateListOrder(order: order) { _ in }
    }

    private func removeList(
        _ list: List,
        completion: ((Error?) -> Void)?
    ) {
        dataManagementService.removeList(list) { error in
            if let error = error {
                self.log(.error, message: error.toString, error: error)
                completion?(error)
                return
            }

            completion?(nil)
        }
    }

    private func removeListOrVerifyRemove(
        _ list: List,
        completion: ((Bool) -> Void)?
    ) {
        guard
            let listItems = list.items,
            !listItems.isEmpty
        else {
            removeList(list) { error in
                completion?(error == nil)
            }
            return
        }

        let listName = list.name ?? "this list"
        let title = "Remove \(listName)?"
        let message = "You will lose all data in this list."
        showVerifyDeleteAlert(title: title, message: message) { deleteConfirmed in
            if deleteConfirmed {
                self.removeList(list) { error in
                    completion?(error == nil)
                }
            } else {
                completion?(false)
            }
        }
    }

    private func presentSettingsView() {
        let viewModel = SettingsViewModel(delegate: self)
        settingsViewModelDelegate = viewModel
        viewControllerDelegate?.allListsViewModelPresentSettingsView(self, withViewModel: viewModel)
    }

    private func showVerifyDeleteAlert(
        title: String,
        message: String,
        completion: @escaping (Bool) -> Void
    ) {
        viewControllerDelegate?.allListsViewModelShowVerifyDeleteAlert(
            self,
            title: title,
            message: message) { completion($0) }
    }

    private func refreshView(
        completion: (() -> Void)? = nil
    ) {
        viewControllerDelegate?.allListsViewModelRefreshView(self) {
            completion?()
        }
    }

    private func updateListViewModelIfNeeded() {
        guard
            listViewModelDelegate != nil,
            let listId = self.listViewModelDelegate?.allListsViewModelGetListId(self),
            let list = self.lists.first(id: listId)
        else {
            return
        }

        listViewModelDelegate?.allListsViewModel(self, listUpdated: list)
    }

    private func showErrorAlert(_ message: String) {
        viewControllerDelegate?.allListsViewModelShowErrorAlert(
            self,
            message: message)
    }

    private func showInfoAlert(_ message: String, onTap tapped: (() -> Void)?) {
        viewControllerDelegate?.allListsViewModelShowInfoAlert(
            self,
            message: message) { tapped?() }
    }

    private func handleRecievedListCopy(listId: String) {
        guard
            let list = lists.first(id: listId),
            let indexPath = dataSource.getIndexPathOfList(list)
        else {
            let message = "Unable to load list"
            showErrorAlert(message)
            return
        }

        viewControllerDelegate?.allListsViewModel(
            self,
            scrollToListAt: indexPath)
        var message = "List imported successfully"
        if let listName = list.name {
            message = "List '\(listName)' imported successfully"
        }

        showInfoAlert(message) {
            self.viewControllerDelegate?.allListsViewModel(
                self,
                navigateToListAt: indexPath)
        }
    }

    private func promptForLocalDataMergeIfNeeded() {
        guard
            FeatureFlags.realmEnabled,
            SessionManager.shared.sessionType == .signedIn
        else {
            return
        }

        let userCanUploadLocalData = dataManagementService.userCanUploadLocalData
        let hasNotPromptedForLocalDataMerge = !mavenUserDefaults.getBool(forKey: .hasPromptedForLocalDataMerge)

        guard
            hasNotPromptedForLocalDataMerge,
            userCanUploadLocalData
        else {
            return
        }

        let viewModel = ConfirmLocalDataUploadViewModel(delegate: self)
        viewControllerDelegate?.allListsViewModelPresentModalView(self, withViewModel: viewModel)
        mavenUserDefaults.setObject(true, forKey: .hasPromptedForLocalDataMerge)
    }

    private func recordListReceivedEvent(msg: String) {
        MavenMixpanel.shared?.trackEvent(event: .listReceived, data: msg)
    }

    private func updateListsAndRefreshView(
        _ lists: [List],
        completion: (() -> Void)? = nil
    ) {
        getListsOrder { order in
            self.lists = lists.sortedByOrder(order: order)
            self.refreshView {
                self.updateListViewModelIfNeeded()
                completion?()
            }
        }
    }

    // MARK: - Callbacks

    @objc func themeUpdated(_ notif: NSNotification) {
        appDelegate?.setUserInterfaceStyle()
        viewControllerDelegate?.allListsViewModelUpdateColorScheme(self)
        settingsViewModelDelegate?.allListsViewModelUpdateColorScheme(self)
    }

    @objc func recievedList(_ notif: NSNotification) {
        guard let receivedList = notif.object as? List else {
            let msg = "Unable to import list. Please try again."
            viewControllerDelegate?.allListsViewModelShowErrorAlert(self, message: msg)
            recordListReceivedEvent(msg: msg)
            return
        }

        dataManagementService.addNewList(receivedList) { addedList, error in
            guard
                error == nil,
                let listId = addedList?.uuid
            else {
                let msg = "Unable to import list. Please try again."
                self.viewControllerDelegate?.allListsViewModelShowErrorAlert(self, message: msg)
                self.recordListReceivedEvent(msg: msg)
                return
            }

            self.recordListReceivedEvent(msg: "Success")
            self.dataManagementService.getLists { lists in
                self.updateListsAndRefreshView(lists) {
                    self.handleRecievedListCopy(listId: listId)
                }
            }
        }
    }

    @objc func recievedListError(_ notif: NSNotification) {
        let errType = notif.object as? MavenSendListServiceError
        let errMsg = errType == .expired ?
            "This link has expired." :
            "Unable to import list. Please try again."

        viewControllerDelegate?.allListsViewModelShowErrorAlert(self, message: errMsg)
        recordListReceivedEvent(msg: errMsg)
    }
}

// MARK: - ListViewModelDelegate

extension AllListsViewModel: ListViewModelDelegate {
    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        updateListItem listItem: ListItem,
        onList list: List
    ) -> (ListItem?, Error?) {
        dataManagementService.updateListItem(listItem, onList: list)
    }

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        shouldRemoveList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        removeList(list) { error in
            completion(error)
        }
    }

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        shouldMoveListItem listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.moveListItemToNewList(
            listItem,
            fromListWithId: srcListId,
            toListWithId: destListId) { completion($0) }
    }

    func listViewModelGetAllListNamesAndIds(
        _ viewModel: ListViewModelProtocol
    ) -> [(listName: String, listId: String)]? {
        // TODO: probably want to get this from dataManagement service
        // to get the latest data
        return lists.compactMap {
            guard
                let listName = $0.name,
                let listId = $0.uuid
            else {
                return nil
            }
            return (listName: listName, listId: listId)
        }
    }

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        getItemNamesForQuery query: String,
        completion: @escaping ([String]) -> Void
    ) {
        dataManagementService.getItemNamesForRootSubstring(query) { completion($0) }
    }

    func listViewModelGetApplicableCategories(
        _ viewModel: ListViewModelProtocol
    ) -> [Category] {
        dataManagementService.getCategories()
    }

    func listViewModelAddCategory(
        _ viewModel: ListViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        dataManagementService.addCategory(name: name, commonCategory: commonCategory) { completion($0, $1) }
    }

    func listViewModelGetQuantityTypes(
        _ viewModel: ListViewModelProtocol
    ) -> [QuantityType] {
        dataManagementService.getQuantityTypes()
    }

    func listViewModelAddQuantityType(
        _ viewModel: ListViewModelProtocol,
        name: String
    ) -> Error? {
        let response = dataManagementService.addQuantityType(name: name)
        return response.error
    }

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        updateList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.updateList(list) { error in
            completion(error)
        }
    }

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        addListItem listItem: ListItem,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        dataManagementService.addListItem(listItem, toList: list) { completion($0, $1) }
    }

    func listViewModelAddListItem(
        _ viewModel: ListViewModelProtocol,
        fromProperties props: ListItem.Properties,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        dataManagementService.addListItem(fromProperties: props, toList: list) { listItem, error in
            completion(listItem, error)
        }
    }

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        removeListItem listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeListItem(listItem, fromList: list) { error in
            completion(error)
        }
    }

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        moveItemToNewList listName: String,
        fromListWithId srcListId: String?,
        listItem: ListItem,
        completion: @escaping (Error?) -> Void
    ) {
        addNewList(name: listName) { destList, error in
            guard
                error == nil,
                let destList = destList,
                let destListId = destList.uuid,
                let srcListId = srcListId
            else {
                completion(nil)
                return
            }
            self.dataManagementService.moveListItemToNewList(
                listItem,
                fromListWithId: srcListId,
                toListWithId: destListId) { completion($0) }
        }
    }

    func listViewModelRemoveHistoryItem(
        _ viewModel: ListViewModelProtocol,
        byName item: String,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeSuggestedItem(name: item) {
            completion($0)
        }
    }

    func listViewModelGetRecentItemCount(
        _ viewModel: ListViewModelProtocol
    ) -> Int {
        dataManagementService.getRecentItemCount()
    }

    func listViewModelGetRecentItems(
        _ viewModel: ListViewModelProtocol,
        query: String?
    ) -> [RecentItemData] {
        dataManagementService.getRecentItems(query: query)
    }

    func listViewModel(
        _ viewModel: ListViewModelProtocol,
        addRecentItems recentItemData: [RecentItemData],
        toList list: List
    ) {
        dataManagementService.addRecentItems(recentItemData, toList: list)
    }
}

// MARK: - SettingsViewModelDelegate

extension AllListsViewModel: SettingsViewModelDelegate {
    func settingsViewModelGetUserProfileData(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> (userName: String?, email: String?) {
        dataManagementService.getUserProfileData()
    }

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        updateUserName userName: String
    ) -> Error? {
        dataManagementService.updateUserName(userName)
    }

    func settingsViewModelDeleteAllItemsHistory(
        _ settingsViewModel: SettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeAllAddedItemData { completion($0) }
    }

    func settingsViewModelDeleteAllLists(
        _ settingsViewModel: SettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeAllLists { error in
            guard error == nil else {
                completion(error)
                return
            }

            self.dataManagementService.updateListOrder(order: []) { _ in }
            completion(nil)
        }
    }

    func settingsViewModelGetItemSortingDefault(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> List.ItemSortStyle {
        dataManagementService.getDefaultListItemSortStyle()
    }

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        setItemSortingDefault sortStyle: List.ItemSortStyle
    ) -> Error? {
        dataManagementService.updateDefaultListItemSortStyle(sortStyle)
    }

    func settingsViewModelGetCategorySortingDefault(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> List.CategorySortStyle {
        dataManagementService.getDefaultCategorySortStyle()
    }

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        setCategorySortingDefault sortStyle: List.CategorySortStyle
    ) -> Error? {
        dataManagementService.updateDefaultCategorySortStyle(sortStyle)
    }

    func settingsViewModelCanUserUploadLocalData(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> Bool {
        dataManagementService.userCanUploadLocalData
    }

    func settingsViewModelUploadLocalData(
        _ settingsViewModel: SettingsViewModelProtocol,
        completion: @escaping () -> Void
    ) {
        dataManagementService.mergeLocalDataToRealm()
        completion()
    }

    func settingsViewModelGetAllCategories(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> [Category] {
        dataManagementService.getCategories()
    }

    func settingsViewModelAddCategory(
        _ settingsViewModel: SettingsViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        dataManagementService.addCategory(name: name, commonCategory: commonCategory) { completion($0, $1) }
    }

    func settingsViewModelUpdateCategory(
        _ settingsViewModel: SettingsViewModelProtocol,
        id: String,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.updateCategory(
            id: id,
            name: name,
            commonCategory: commonCategory) { error in
            completion(error)
            self.dataManagementService.getLists { lists in
                self.updateListsAndRefreshView(lists)
            }
        }
    }

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        removeCategory category: Category
    ) -> Error? {
        let error = dataManagementService.removeCategory(category)
        self.dataManagementService.getLists { lists in
            self.updateListsAndRefreshView(lists)
        }
        return error
    }

    func settingsViewModelGetQuantityTypes(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> [QuantityType] {
        dataManagementService.getQuantityTypes()
    }

    func settingsViewModelAddType(
        _ settingsViewModel: SettingsViewModelProtocol,
        name: String
    ) -> (newType: QuantityType?, error: Error?) {
        dataManagementService.addQuantityType(name: name)
    }

    func settingsViewModelUpdateQuantityTypeName(
        _ settingsViewModel: SettingsViewModelProtocol,
        uuid: String,
        newName: String
    ) -> Error? {
        dataManagementService.updateQuantityTypeName(uuid: uuid, newName: newName)
    }

    func settingsViewModelRemoveQuantityType(
        _ settingsViewModel: SettingsViewModelProtocol,
        uuid: String
    ) -> Error? {
        dataManagementService.removeQuantityType(uuid: uuid)
    }
}

// MARK: - CreateNewListViewModelDelegate

extension AllListsViewModel: CreateNewListViewModelDelegate {
    func createNewListViewModel(
        _ listDetailsViewModel: CreateNewListViewModel,
        createNewList list: List
    ) {
        dataManagementService.addNewList(list) { newList, error in
            guard let newList = newList, error == nil else {
                let msg = "Unable to add list, please try again."
                self.viewControllerDelegate?.allListsViewModelShowErrorAlert(self, message: msg)
                return
            }

            self.lists.append(newList)
            self.updateListsOrder()
            self.refreshView {
                if let indexPath = self.dataSource.getIndexPathOfList(newList) {
                    self.viewControllerDelegate?.allListsViewModel(self, navigateToListAt: indexPath)
                }
            }
        }
    }
}

// MARK: - DataManagementServiceDelegate

extension AllListsViewModel: DataManagementServiceDelegate {
    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        allListsUpdated lists: [List]
    ) {
        getListsOrder { order in
            self.lists = lists.sortedByOrder(order: order)
            self.refreshView {
                self.updateListViewModelIfNeeded()
            }
        }
    }

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        listOrderUpdated listOrder: [String]
    ) {
        lists = lists.sortedByOrder(order: listOrder)
        refreshView()
    }

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        categoriesUpdated categories: [Category]
    ) {
        settingsViewModelDelegate?.allListsViewModel(self, categoriesUpdated: categories)
    }

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        quantityTypesUpdated types: [QuantityType]
    ) {
        settingsViewModelDelegate?.allListsViewModel(self, quantityTypesUpdated: types)
    }

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        firstNameUpdated firstName: String
    ) {
        settingsViewModelDelegate?.allListsViewModelUserNameUpdated(self)
    }
}

// MARK: - CustomUITableViewDiffableDataSourceDelegate

extension AllListsViewModel: CustomUITableViewDiffableDataSourceDelegate {
    func customUITableViewDiffableDataSource(canEditRowAt indexPath: IndexPath) -> Bool {
        true
    }
}

// MARK: - ConfirmLocalDataUploadViewModelDelegate

extension AllListsViewModel: ConfirmLocalDataUploadViewModelDelegate {
    func confirmLocalDataUploadViewModelConfirmButtonTapped(
        _ confirmLocalDataUploadViewModel: BottomCardModalViewModelProtocol,
        completion: @escaping () -> Void
    ) {
        dataManagementService.mergeLocalDataToRealm()
        completion()
    }
}
