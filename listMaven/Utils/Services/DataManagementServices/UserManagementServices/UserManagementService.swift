import Foundation

protocol UserManagementServiceProtocol {
    var storageContext: StorageContext { get set }
    var userRealmService: UserRealmServiceProtocol? { get set }
    var localStorageService: UserLocalStorageServiceProtocol { get set }
    var hasUploadedLocalData: Bool { get }
    var mavenUserDefaults: MavenUserDefaultsProtocol { get set }
    var userId: String? { get }
    var delegate: UserManagementServiceDelegate? { get set }

    func saveAddedListId(_ listId: String)
    func removeListId(_ listId: String)
    func getListsOrder() -> [String]
    func updateListOrder(_ listOrder: [String])
    func getUserProfileData() -> (userName: String?, email: String?)
    func updateUserName(_ name: String) -> Error?
    func getDefaultListItemSortStyle() -> List.ItemSortStyle
    func updateDefaultListItemSortStyle(_ sortStyle: List.ItemSortStyle) -> Error?
    func getDefaultCategorySortStyle() -> List.CategorySortStyle
    func updateDefaultCategorySortStyle(_ sortStyle: List.CategorySortStyle) -> Error?
}

protocol UserManagementServiceDelegate: AnyObject {
    func userManagementService(
        _ userManagementService: UserManagementServiceProtocol,
        listOrderUpdated listOrder: [String]
    )

    func userManagementService(
        _ userManagementService: UserManagementServiceProtocol,
        firstNameUpdated firstName: String?
    )
}

class UserManagementService: UserManagementServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        storageContext: StorageContext,
        userRealmService: UserRealmServiceProtocol? = nil,
        delegate: UserManagementServiceDelegate? = nil
    ) {
        self.storageContext = storageContext
        self.delegate = delegate
        self.localStorageService = UserLocalStorageService()
        localStorageService.delegate = self

        if storageContext == .remote {
            self.userRealmService = userRealmService ?? UserRealmService(delegate: self)
        }
    }

    // MARK: - Static properties

    static var itemSortStyleDefault = List.ItemSortStyle.dateCreated // remove

    static var categorySortStyleDefault = List.CategorySortStyle.aToz

    // MARK: - Public Properties

    var storageContext: StorageContext

    var userRealmService: UserRealmServiceProtocol?

    var localStorageService: UserLocalStorageServiceProtocol

    var hasUploadedLocalData: Bool {
        guard let realmUserId = userRealmService?.userId else {
            return true
        }

        let key = MavenUserDefaults.Key.mergeLocalDataToRealmCompleted.appending(realmUserId)
        return mavenUserDefaults.getBool(forKey: key)
    }

    var userId: String? {
        userRealmService?.userId
    }

    var mavenUserDefaults: MavenUserDefaultsProtocol = MavenUserDefaults()

    weak var delegate: UserManagementServiceDelegate?

    // MARK: - Public Methods

    func saveAddedListId(_ listId: String) {
        switch storageContext {
        case .remote:
            userRealmService?.saveAddedListId(listId)
        case .local:
            var listOrder = getListsOrder()
            listOrder.append(listId)
            updateListOrder(listOrder)
        }
    }

    func removeListId(_ listId: String) {
        switch storageContext {
        case .remote:
            userRealmService?.removeListId(listId)
        case .local:
            var listOrder = getListsOrder()
            if let index = listOrder.firstIndex(of: listId) {
                listOrder.remove(at: index)
                updateListOrder(listOrder)
            }
        }
    }

    func getListsOrder() -> [String] {
        switch storageContext {
        case .remote:
            return userRealmService?.getListsOrder() ?? []
        case .local:
            return localStorageService.getListsOrder().listOrder ?? []
        }
    }

    func updateListOrder(_ order: [String]) {
        switch storageContext {
        case .remote:
            userRealmService?.updateListOrder(order)
        case .local:
            _ = localStorageService.updateListsOrder(order)
        }
    }

    func getUserProfileData() -> (userName: String?, email: String?) {
        switch storageContext {
        case .remote:
            let userName = userRealmService?.firstName
            let email = userRealmService?.email
            return (userName: userName, email: email)
        case .local:
            let userName = mavenUserDefaults.getObject(forKey: .userName) as? String
            return (userName: userName, email: nil)
        }
    }

    func updateUserName(_ name: String) -> Error? {
        guard name != getUserProfileData().userName else {
            log(.info, message: "New user name is not different, not updating")
            return nil
        }

        let formattedName = name.isEmpty ?
            nil :
            name.trimmingCharacters(in: .whitespacesAndNewlines)

        mavenUserDefaults.setObject(formattedName, forKey: .userName)

        switch storageContext {
        case .remote:
            return userRealmService?.updateName(formattedName)
        case .local:
            delegate?.userManagementService(self, firstNameUpdated: formattedName)
            return nil
        }
    }

    func getDefaultListItemSortStyle() -> List.ItemSortStyle {
        var sortStyle: List.ItemSortStyle?

        switch storageContext {
        case .remote:
            sortStyle = userRealmService?.defaultListSortStyle
        case .local:
            if let rawValue = mavenUserDefaults.getObject(forKey: .itemSortingDefault) as? String {
                sortStyle = List.ItemSortStyle.init(rawValue: rawValue)
            }
        }

        guard let sortStyle = sortStyle else {
            let defaultSortStyle = List.ItemSortStyle.dateCreated
            updateDefaultListItemSortStyle(defaultSortStyle)
            return defaultSortStyle
        }

        return sortStyle
    }

    @discardableResult
    func updateDefaultListItemSortStyle(
        _ sortStyle: List.ItemSortStyle
    ) -> Error? {
        mavenUserDefaults.setObject(sortStyle.rawValue, forKey: .itemSortingDefault)

        switch storageContext {
        case .remote:
            return userRealmService?.updateDefaultListItemSortStyle(sortStyle)
        case .local:
            return nil
        }
    }

    func getDefaultCategorySortStyle() -> List.CategorySortStyle {
        var sortStyle: List.CategorySortStyle?

        switch storageContext {
        case .remote:
            sortStyle = userRealmService?.defaultCategorySortStyle
        case .local:
            if let rawValue = mavenUserDefaults.getObject(forKey: .categorySortingDefault) as? String {
                sortStyle = List.CategorySortStyle.init(rawValue: rawValue)
            }
        }

        guard let sortStyle = sortStyle else {
            let defaultSortStyle = UserManagementService.categorySortStyleDefault
            updateDefaultCategorySortStyle(defaultSortStyle)
            return defaultSortStyle
        }

        return sortStyle
    }

    @discardableResult
    func updateDefaultCategorySortStyle(
        _ sortStyle: List.CategorySortStyle
    ) -> Error? {
        mavenUserDefaults.setObject(sortStyle.rawValue, forKey: .categorySortingDefault)

        switch storageContext {
        case .remote:
            return userRealmService?.updateDefaultCategorySortStyle(sortStyle)
        case .local:
            return nil
        }
    }
}

// MARK: - UserLocalStorageServiceDelegate

extension UserManagementService: UserLocalStorageServiceDelegate {
    func userLocalStorageService(
        _ userLocalStorageService: UserLocalStorageServiceProtocol,
        listOrderUpdated listOrder: [String]
    ) {
        delegate?.userManagementService(self, listOrderUpdated: listOrder)
    }
}

// MARK: - UserRealmServiceDelegate

extension UserManagementService: UserRealmServiceDelegate {
    func userRealmService(
        _ userRealmService: UserRealmServiceProtocol,
        listOrderUpdated listOrder: [String]
    ) {
        delegate?.userManagementService(self, listOrderUpdated: listOrder)
    }

    func userRealmService(
        _ userRealmService: UserRealmServiceProtocol,
        firstNameUpdated firstName: String?
    ) {
        delegate?.userManagementService(self, firstNameUpdated: firstName)
    }
}
