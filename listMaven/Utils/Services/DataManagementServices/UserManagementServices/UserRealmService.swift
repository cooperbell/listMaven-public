import Foundation
import RealmSwift

protocol UserRealmServiceProtocol {
    var realmService: RealmServiceProtocol? { get set }
    var delegate: UserRealmServiceDelegate? { get set }
    var userId: String? { get }
    var firstName: String? { get }
    var email: String? { get }
    var defaultListSortStyle: List.ItemSortStyle? { get }
    var defaultCategorySortStyle: List.CategorySortStyle? { get }

    func saveAddedListId(_ listId: String)
    func removeListId(_ listId: String)
    func getListsOrder() -> [String]
    func updateListOrder(_ listOrder: [String])
    func updateName(_ name: String?) -> Error?
    func updateDefaultListItemSortStyle(_ sortStyle: List.ItemSortStyle) -> Error?
    func updateDefaultCategorySortStyle(_ sortStyle: List.CategorySortStyle) -> Error?
}

protocol UserRealmServiceDelegate: AnyObject {
    func userRealmService(
        _ userRealmService: UserRealmServiceProtocol,
        listOrderUpdated listOrder: [String]
    )

    func userRealmService(
        _ userRealmService: UserRealmServiceProtocol,
        firstNameUpdated firstName: String?
    )
}

enum UserRealmServiceError: Error {
    case realmOpenError(String?)
    case generalError(String?)
    case observeError(String?)
}

class UserRealmService: UserRealmServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        delegate: UserRealmServiceDelegate? = nil,
        realmService: RealmServiceProtocol? = nil
    ) {
        self.delegate = delegate
        self.realmService = realmService ?? RealmAppManager.shared.userRealmService
        setupUsersObserver()
    }

    deinit {
        usersNotificationToken?.invalidate()
    }

    // MARK: - Private properties

    private var usersNotificationToken: NotificationToken?

    private var user: User? {
        realmService?
            .realm?
            .objects(User.self)
            .first { $0._id == RealmAppManager.shared.currentUserId }
    }

    // MARK: - Public Propreties

    var realmService: RealmServiceProtocol?

    var userId: String? {
        user?._id
    }

    var firstName: String? {
        user?.firstName
    }

    var email: String? {
        user?.username
    }

    var defaultListSortStyle: List.ItemSortStyle? {
        guard let rawValue = user?.defaultListItemSortStyle else {
            let sortStyle = UserManagementService.itemSortStyleDefault
            _ = updateDefaultListItemSortStyle(sortStyle)
            return sortStyle
        }

        return .init(rawValue: rawValue)
    }

    var defaultCategorySortStyle: List.CategorySortStyle? {
        guard let rawValue = user?.defaultCategorySortStyle else {
            let sortStyle = UserManagementService.categorySortStyleDefault
            _ = updateDefaultCategorySortStyle(sortStyle)
            return sortStyle
        }

        return .init(rawValue: rawValue)
    }

    weak var delegate: UserRealmServiceDelegate?

    // MARK: - Public Methods

    func saveAddedListId(_ listId: String) {
        let error = realmService?.update {
            user?.listIds.append(listId)
            user?.listOrder.append(listId)
        }

        if let error = error {
            log(.error, message: error.toString, error: error)
        }
    }

    func removeListId(_ listId: String) {
        let error = realmService?.update {
            if let index = user?.listIds.index(of: listId) {
                user?.listIds.remove(at: index)
            }

            if let index = user?.listOrder.index(of: listId) {
                user?.listOrder.remove(at: index)
            }
        }

        if let error = error {
            log(.error, message: error.toString, error: error)
        }
    }

    func getListsOrder() -> [String] {
        user?.listOrder.asArray ?? []
    }

    func updateListOrder(_ listOrder: [String]) {
        let error = realmService?.update {
            user?.listOrder.removeAll()
            user?.listOrder.append(objectsIn: listOrder)
        }

        if let error = error {
            log(.error, message: error.toString, error: error)
        }
    }

    func updateName(_ name: String?) -> Error? {
        let error = realmService?.update {
            user?.firstName = name
        }

        if let error = error {
            log(.error, message: error.toString, error: error)
        }

        return error
    }

    func updateDefaultListItemSortStyle(
        _ sortStyle: List.ItemSortStyle
    ) -> Error? {
        let error = realmService?.update {
            user?.defaultListItemSortStyle = sortStyle.rawValue
        }

        if let error = error {
            log(.error, message: error.toString, error: error)
        }

        return error
    }

    func updateDefaultCategorySortStyle(
        _ sortStyle: List.CategorySortStyle
    ) -> Error? {
        let error = realmService?.update {
            user?.defaultCategorySortStyle = sortStyle.rawValue
        }

        if let error = error {
            log(.error, message: error.toString, error: error)
        }

        return error
    }

    // MARK: - Private methods

    private func setupUsersObserver() {
        guard
            let currentUserId = user?._id,
            let realmUser = realmService?.realm?.objects(User.self).first(id: currentUserId)
        else {
            let error = UserRealmServiceError.realmOpenError(nil)
            log(.error, message: error.toString, error: error)
            return
        }

        usersNotificationToken = realmUser.observe {
            self.handleChange($0)
        }
    }

    private func handleChange(_ change: ObjectChange<ObjectBase>) {
        switch change {
        case let .change(_, properties):
            properties.forEach {
                handlePropertyChange($0)
            }
        case let .error(error):
            log(.error, message: error.toString, error: error)
        case .deleted:
            log(.info, message: "The object was deleted.")
        }
    }

    private func handlePropertyChange(_ propertyChange: PropertyChange) {
        let userKey = User.Key(rawValue: propertyChange.name)
        switch userKey {
        case .firstName:
            let firstName = self.user?.firstName
            delegate?.userRealmService(self, firstNameUpdated: firstName)
        case .listIds:
            if let listIds = propertyChange.newValue as? RealmSwift.List<String> {
                RealmAppManager.shared.userListIdsUpdated(listIds.asArray)
            }
        case .listOrder:
            let listOrder = self.user?.listOrder.asArray ?? []
            delegate?.userRealmService(
                self,
                listOrderUpdated: listOrder)
        default:
            break
        }
    }
}
