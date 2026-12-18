import Foundation
import UIKit

// swiftlint:disable:next line_length
protocol TabBarControllerViewModelProtocol: CategoriesViewModelDelegate, SettingsViewModelDelegate, AllListsViewModelDelegate, DataManagementServiceDelegate {
    var dataSource: [TabBarItem] { get set }
    var viewControllerDelegate: TabBarControllerViewModelViewControllerDelegate? { get set }
    var allListsViewModelDelegate: TabBarControllerViewModelAllListsViewModelDelegate? { get set }
    var manageCategoriesViewModelDelegate: TabBarControllerViewModelManageCategoriesViewModelDelegate? { get set }
    var settingsViewModelDelegate: TabBarControllerViewModelSettingsViewModelDelegate? { get set }
    var moreViewModelDelegate: TabBarControllerViewModelMoreViewModelDelegate? { get set }
    var dataManagementService: DataManagementServiceProtocol { get set }
    var notificationCenter: MavenNotificationCenterProtocol { get set }
    var mavenImage: MavenImageProtocol { get set }

    func getTabBarItemImage(for item: TabBarItem, state: TabBarItemState) -> UIImage?
    func getAllListsViewModel() -> AllListsViewModelProtocol
    func getManageItemCategoriesViewModel() -> CategoriesViewModelProtocol
    func getSettingsViewModel() -> SettingsViewModelProtocol
    func getMoreViewModel() -> MoreViewModelProtocol
    func addList(withName name: String)
    func indexOf(_ tabBarItem: TabBarItem) -> Int?
    func dismissAnyPresentedViewsFromMoreVC()
}

enum TabBarItem: String, CaseIterable {
    case home
    case categories
    case settings
    case more
}

enum TabBarItemState {
    case normal
    case selected
}

protocol TabBarControllerViewModelViewControllerDelegate: AnyObject {
    func tabBarControllerViewModel(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol,
        selectViewControllerAtIndex index: Int
    )

    func tabBarControllerViewModelUpdateTabBarGradient(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol
    )
}

protocol TabBarControllerViewModelAllListsViewModelDelegate: AnyObject {
    func tabBarControllerViewModel(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol,
        listsUpdated lists: [List],
        completion: (() -> Void)?
    )

    func tabBarControllerViewModel(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol,
        listUpdated list: List
    )

    func tabBarControllerViewModel(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol,
        listRemovedWithId id: String
    )

    func tabBarControllerViewModelUserNameUpdated(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol
    )

    func tabBarControllerViewModel(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol,
        listRecieved listId: String
    )

    func tabBarControllerViewModel(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol,
        showErrorMsg message: String
    )

    func tabBarControllerViewModel(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol,
        listOrderUpdated listOrder: [String]
    )

    func tabBarControllerViewModelUpdateColorScheme(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol
    )

    func tabBarControllerViewModelDismissAnyPresentedViews(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol
    )
}

protocol TabBarControllerViewModelManageCategoriesViewModelDelegate: AnyObject {
    func tabBarControllerViewModel(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol,
        categoriesUpdated categories: [Category]
    )

    func tabBarControllerViewModelUpdateColorScheme(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol
    )
}

protocol TabBarControllerViewModelSettingsViewModelDelegate: AnyObject {
    func tabBarControllerViewModelUserNameUpdated(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol
    )

    func tabBarControllerViewModelUpdateColorScheme(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol
    )
}

protocol TabBarControllerViewModelMoreViewModelDelegate: AnyObject {
    func tabBarControllerViewModelDismissAnyPresentedViews(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol
    )

    func tabBarControllerViewModelUpdateColorScheme(
        _ tabBarControllerViewModel: TabBarControllerViewModelProtocol
    )
}

class TabBarControllerViewModel: TabBarControllerViewModelProtocol {
    // MARK: - Init

    init(
        dataManagementService: DataManagementServiceProtocol,
        userDefaults: MavenUserDefaultsProtocol = MavenUserDefaults(),
        notificationCenter: MavenNotificationCenterProtocol = MavenNotificationCenter(),
        appSessionService: AppSessionServiceProtocol = AppSessionService.shared
    ) {
        self.dataManagementService = dataManagementService
        self.userDefaults = userDefaults
        self.notificationCenter = notificationCenter
        self.appSessionService = appSessionService

        self.dataManagementService.delegate = self
        self.appSessionService.recordAppSession()
        addNotifCenterObservers()
    }

    // MARK: - Private properties

    private weak var appDelegate = UIApplication.shared.delegate as? AppDelegate

    // MARK: - Public Properties

    var dataSource = TabBarItem.allCases

    weak var viewControllerDelegate: TabBarControllerViewModelViewControllerDelegate?

    weak var allListsViewModelDelegate: TabBarControllerViewModelAllListsViewModelDelegate?

    weak var manageCategoriesViewModelDelegate: TabBarControllerViewModelManageCategoriesViewModelDelegate?

    weak var settingsViewModelDelegate: TabBarControllerViewModelSettingsViewModelDelegate?

    weak var moreViewModelDelegate: TabBarControllerViewModelMoreViewModelDelegate?

    var dataManagementService: DataManagementServiceProtocol

    var userDefaults: MavenUserDefaultsProtocol

    var notificationCenter: MavenNotificationCenterProtocol

    var sendListService: MavenSendListServiceProtocol = MavenSendListService()

    var appSessionService: AppSessionServiceProtocol

    var mavenImage: MavenImageProtocol = MavenImage()

    var mavenTheme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Public methods

    func getTabBarItemImage(
        for item: TabBarItem,
        state: TabBarItemState
    ) -> UIImage? {
        let imageNamePrefix = "tabBar"
        let imageNameInfix = item.rawValue.capitalized
        let imageNameSuffix = state == .normal ? "Normal" : "Selected"
        let imageName = imageNamePrefix + imageNameInfix + imageNameSuffix

        guard let fileName = MavenImage.ImageName3.init(rawValue: imageName) else {
            return nil
        }

        return mavenImage.fromFile(fileName)
    }

    func getAllListsViewModel() -> AllListsViewModelProtocol {
        let viewModel = AllListsViewModel(delegate: self)
        allListsViewModelDelegate = viewModel
        return viewModel
    }

    func getManageItemCategoriesViewModel() -> CategoriesViewModelProtocol {
        let viewModel = CategoriesViewModel(delegate: self)
        manageCategoriesViewModelDelegate = viewModel

        return viewModel
    }

    func getSettingsViewModel() -> SettingsViewModelProtocol {
        let viewModel = SettingsViewModel(delegate: self)
        settingsViewModelDelegate = viewModel
        return viewModel
    }

    func getMoreViewModel() -> MoreViewModelProtocol {
        let viewModel = MoreViewModel()
        moreViewModelDelegate = viewModel

        return viewModel
    }

    func addList(withName name: String) {
        dataManagementService.addNewList(name: name) { list, error in
            guard error == nil, let list = list else {
                return
            }
            if self.userDefaults.getObject(forKey: .firstListCreated) == nil {
                self.userDefaults.setObject(list.uuid, forKey: .firstListCreated)
            }
            self.dataManagementService.getLists { lists in
                self.allListsViewModelDelegate?.tabBarControllerViewModel(
                    self,
                    listsUpdated: lists,
                    completion: nil)
            }
        }
    }

    func indexOf(_ tabBarItem: TabBarItem) -> Int? {
        dataSource.firstIndex(of: tabBarItem)
    }

    func dismissAnyPresentedViewsFromMoreVC() {
        moreViewModelDelegate?.tabBarControllerViewModelDismissAnyPresentedViews(self)
    }

    // MARK: - Private functions

    private func addNotifCenterObservers() {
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

    private func recordListReceivedEvent(msg: String) {
        MavenMixpanel.shared?.trackEvent(event: .listReceived, data: msg)
    }

    // MARK: - Callbacks

    @objc func recievedList(_ notif: NSNotification) {
        let vcIndex = dataSource.firstIndex(of: .home) ?? 0
        viewControllerDelegate?.tabBarControllerViewModel(
            self,
            selectViewControllerAtIndex: vcIndex)

        guard let receivedList = notif.object as? List else {
            let msg = "Unable to import list. Please try again."
            allListsViewModelDelegate?.tabBarControllerViewModel(self, showErrorMsg: msg)
            recordListReceivedEvent(msg: msg)
            return
        }

        dataManagementService.addNewList(receivedList) { addedList, error in
            guard
                error == nil,
                let listId = addedList?.uuid
            else {
                let msg = "Unable to import list. Please try again."
                self.allListsViewModelDelegate?.tabBarControllerViewModel(self, showErrorMsg: msg)
                self.recordListReceivedEvent(msg: msg)
                return
            }

            self.recordListReceivedEvent(msg: "Success")
            self.dataManagementService.getLists { lists in
                self.allListsViewModelDelegate?.tabBarControllerViewModel(
                    self,
                    listsUpdated: lists) {
                    self.allListsViewModelDelegate?.tabBarControllerViewModel(
                        self,
                        listRecieved: listId)
                }
            }
        }
    }

    @objc func recievedListError(_ notif: NSNotification) {
        let vcIndex = dataSource.firstIndex(of: .home) ?? 0
        viewControllerDelegate?.tabBarControllerViewModel(
            self,
            selectViewControllerAtIndex: vcIndex)

        let errType = notif.object as? MavenSendListServiceError
        let errMsg = errType == .expired ?
            "This link has expired." :
            "Unable to import list. Please try again."

        allListsViewModelDelegate?.tabBarControllerViewModel(self, showErrorMsg: errMsg)
        recordListReceivedEvent(msg: errMsg)
    }

    @objc func themeUpdated(_ notif: NSNotification) {
        appDelegate?.setUserInterfaceStyle()
        viewControllerDelegate?.tabBarControllerViewModelUpdateTabBarGradient(self)
        allListsViewModelDelegate?.tabBarControllerViewModelDismissAnyPresentedViews(self)
        allListsViewModelDelegate?.tabBarControllerViewModelUpdateColorScheme(self)
        manageCategoriesViewModelDelegate?.tabBarControllerViewModelUpdateColorScheme(self)
        settingsViewModelDelegate?.tabBarControllerViewModelUpdateColorScheme(self)
        moreViewModelDelegate?.tabBarControllerViewModelUpdateColorScheme(self)
        moreViewModelDelegate?.tabBarControllerViewModelDismissAnyPresentedViews(self)
    }
}

// MARK: - CategoriesViewModelDelegate

extension TabBarControllerViewModel: CategoriesViewModelDelegate {
    func categoriesViewModelGetAllCategories(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        completion: @escaping ([Category]) -> Void
    ) {
        dataManagementService.getCategories { completion($0) }
    }

    func categoriesViewModelAddCategory(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        dataManagementService.addCategory(name: name, commonCategory: commonCategory) { completion($0, $1) }
    }

    func categoriesViewModel(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        removeCategory category: Category,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeCategory(category) { error in
            completion(error)
            self.dataManagementService.getLists { lists in
                self.allListsViewModelDelegate?.tabBarControllerViewModel(
                    self,
                    listsUpdated: lists,
                    completion: nil)
            }
        }
    }

    func categoriesViewModelUpdateCategory(
        _ categoriesViewModel: CategoriesViewModelProtocol,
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
                self.allListsViewModelDelegate?.tabBarControllerViewModel(
                    self,
                    listsUpdated: lists,
                    completion: nil)
            }
        }
    }
}

// MARK: - SettingsViewModelDelegate

extension TabBarControllerViewModel: SettingsViewModelDelegate {
    func settingsViewModelCanUserUploadLocalData(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> Bool {
        dataManagementService.userCanUploadLocalData
    }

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

    func settingsViewModelDeleteAllLists(
        _ settingsViewModel: SettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeAllLists { error in
            guard error == nil else {
                completion(error)
                return
            }
            self.allListsViewModelDelegate?.tabBarControllerViewModel(
                self,
                listsUpdated: [],
                completion: nil)
            self.dataManagementService.updateListOrder(order: []) { _ in }
            completion(nil)
        }
    }

    func settingsViewModelDeleteAllItemsHistory(
        _ settingsViewModel: SettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeAllAddedItemData { completion($0) }
    }

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        newThemeSelected theme: UserRequestedTheme
    ) {
        mavenTheme.updateTheme(to: theme)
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

    func settingsViewModelUploadLocalData(
        _ settingsViewModel: SettingsViewModelProtocol,
        completion: @escaping () -> Void
    ) {
        dataManagementService.mergeLocalDataToRealm()
        completion()
    }
}

// MARK: - AllListsViewModelDelegate

extension TabBarControllerViewModel: AllListsViewModelDelegate {
    func allListsViewModelGetAllLists(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        completion: @escaping ([List]) -> Void
    ) {
        dataManagementService.getLists { lists in
            completion(lists)
        }
    }

    func allListsViewModelGetListsOrder(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        completion: @escaping ([String]?, Error?) -> Void
    ) {
        dataManagementService.getListOrder { completion($0, nil) }
    }

    func allListsViewModel(
        updateListsOrder order: [String],
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.updateListOrder(order: order) { error in
            completion(error)
        }
    }

    func allListsViewModelAddNewList(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        withName name: String,
        completion: @escaping (List?, Error?) -> Void
    ) {
        dataManagementService.addNewList(name: name) { addedList, error in
            completion(addedList, error)
        }
    }

    func allListsViewModel(
        updateList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.updateList(list) { error in
            completion(error)
        }
    }

    func allListsViewModel(
        removeList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeList(list) { error in
            completion(error)
        }
    }

    func allListsViewModelGenerateNewList(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        withName name: String
    ) -> List {
        dataManagementService.generateNewList(name: name)
    }

    func allListsViewModelAddListItem(
        fromProperties props: ListItem.Properties,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        dataManagementService.addListItem(fromProperties: props, toList: list) { listItem, error in
            completion(listItem, error)
        }
    }

    func allListsViewModel(
        updateListItem listItem: ListItem,
        onList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        dataManagementService.updateListItem(listItem, onList: list) { listItem, error in
            completion(listItem, error)
        }
    }

    func allListsViewModel(
        removeListItem listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeListItem(listItem, fromList: list) { error in
            completion(error)
        }
    }

    func allListsViewModel(
        moveListItemToNewList listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithData destListId: String,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.moveListItemToNewList(
            listItem,
            fromListWithId: srcListId,
            toListWithId: destListId) { completion($0) }
    }

    func allListsViewModel(
        _ viewModel: AllListsViewModel,
        getItemNamesForQuery query: String,
        completion: @escaping ([String]) -> Void
    ) {
        dataManagementService.getItemNamesForRootSubstring(query) { completion($0) }
    }

    func allListsViewModel(
        removeHistoryItem item: String,
        completion: @escaping (Error?) -> Void
    ) {
        dataManagementService.removeSuggestedItem(name: item) { completion($0) }
    }

    func allListsViewModelGetApplicableCategories(
        completion: @escaping ([Category]) -> Void
    ) {
        dataManagementService.getCategories { completion($0) }
    }

    func allListsViewModelGetUserName(
        _ allListsViewModelProtocol: AllListsViewModelProtocol
    ) -> String? {
        dataManagementService.getUserProfileData().userName
    }

    func allListsViewModelGetRecentItemCount(
        _ allListsViewModelProtocol: AllListsViewModelProtocol
    ) -> Int {
        dataManagementService.getRecentItemCount()
    }

    func allListsViewModelGetRecentItems(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        query: String?
    ) -> [RecentItemData] {
        dataManagementService.getRecentItems(query: query)
    }

    func allListsViewModel(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        addRecentItems recentItemData: [RecentItemData],
        toList list: List
    ) {
        dataManagementService.addRecentItems(recentItemData, toList: list)
    }

    func allListsViewModelCanUserUploadLocalData(
        _ allListsViewModelProtocol: AllListsViewModelProtocol
    ) -> Bool {
        dataManagementService.userCanUploadLocalData
    }

    func allListsViewModelUploadLocalData(
        _ allListsViewModelProtocol: AllListsViewModelProtocol,
        completion: @escaping () -> Void
    ) {
        dataManagementService.mergeLocalDataToRealm()
        completion()
    }
}

// MARK: - DataManagementServiceDelegate

extension TabBarControllerViewModel: DataManagementServiceDelegate {
    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        allListsUpdated lists: [List]
    ) {
        allListsViewModelDelegate?.tabBarControllerViewModel(
            self,
            listsUpdated: lists,
            completion: nil)
    }

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        categoriesUpdated categories: [Category]
    ) {
        manageCategoriesViewModelDelegate?.tabBarControllerViewModel(
            self,
            categoriesUpdated: categories)
    }

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        listOrderUpdated listOrder: [String]
    ) {
        allListsViewModelDelegate?.tabBarControllerViewModel(self, listOrderUpdated: listOrder)
    }

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        firstNameUpdated firstName: String
    ) {
        allListsViewModelDelegate?.tabBarControllerViewModelUserNameUpdated(self)
        settingsViewModelDelegate?.tabBarControllerViewModelUserNameUpdated(self)
    }
}
