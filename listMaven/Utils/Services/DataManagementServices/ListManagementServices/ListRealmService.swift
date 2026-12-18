import Foundation
import RealmSwift

protocol ListRealmServiceProtocol {
    var realmServices: [RealmAppManagerProtocol.RealmServiceData]? { get }
    var delegate: ListRealmServiceDelegate? { get set }

    func getLists() -> [List]
    func getRealmLists() -> [ListRLM]
    func addList(_ list: List) -> List?
    func updateList(_ list: List) -> Error?
    func removeList(_ list: List) -> Error?
    func addListItem(_ listItem: ListItem, toList list: List) -> Error?
    func updateListItem(_ listItem: ListItem, onList list: List) -> Error?
    func removeListItem(_ listItem: ListItem, fromList list: List) -> Error?
    func moveListItemToNewList(_ listItem: ListItem, fromListWithId srcListId: String, toListWithId destListId: String) -> Error?
    func updateCategoryOnAllItems(id categoryId: String, to newCategory: Category)
    func removeCategoryFromAllItems(id categoryId: String)
    func updateQuantityTypeOnAllItems(id quantityTypeId: String, to newType: QuantityType)
}

protocol ListRealmServiceDelegate: AnyObject {
    func listRealmService(
        _ listRealmService: ListRealmService,
        listsUpdated lists: [ListRLM]
    )
}

enum ListRealmServiceError: Error {
    case realmOpenError(String?)
    case generalError(String?)
    case notFoundError(String?)
    case observeError(String?)
}

class ListRealmService: ListRealmServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init() {
        RealmAppManager.shared.listRealmDelegate = self
        setupListsObserver()
    }

    // MARK: - Public Properties

    var realmServices: [RealmAppManagerProtocol.RealmServiceData]? {
        RealmAppManager.shared.listRealmServices
    }

    var realmListsResults: [Results<ListRLM>?] = []

    var allRealmLists: [ListRLM] {
        realmListsResults.flatMapped
    }

    weak var delegate: ListRealmServiceDelegate?

    // MARK: - Public methods

    func getLists() -> [List] {
        allRealmLists.asLists
    }

    func getRealmLists() -> [ListRLM] {
        allRealmLists
    }

    func addList(_ list: List) -> List? {
        guard
            let realmList = ListRLM(
                list,
                ownerId: RealmAppManager.shared.currentUserId)
        else {
            let error = ListRealmServiceError.generalError("Unable to convert List to ListRLM")
            log(.error, message: error.toString, error: error)
            return nil
        }

        RealmAppManager.shared.openListRealm(forListId: realmList._id) { openedRealmData, error in
            guard
                error == nil,
                let openedRealmData = openedRealmData,
                let openedListRealm = openedRealmData.1
            else {
                return
            }

            let addError = openedListRealm.add(realmList)

            if addError == nil {
                self.observeListInRealm(openedListRealm)
            }
        }
        return list
    }

    func updateList(_ list: List) -> Error? {
        guard
            let realmList = allRealmLists.first(id: list.uuid),
            let realmService = realmServices?.first(listId: list.uuid)?.realmService
        else {
            let error = createNotFoundError("list \(String(describing: list.uuid))")
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService.update {
            realmList.overwriteFrom(list)
        }
    }

    func removeList(_ list: List) -> Error? {
        guard
            let listId = list.uuid,
            let realmList = allRealmLists.first(id: listId),
            let realmService = realmServices?.first(listId: listId)?.realmService
        else {
            let error = createNotFoundError("list \(String(describing: list.uuid))")
            log(.error, message: error.toString, error: error)
            return error
        }

        if let index = realmListsResults.firstIndex(where: { $0?.contains(realmList) ?? false }) {
            realmListsResults.remove(at: index)
        }

        let error = realmService.remove(realmList)
        guard error == nil else {
            log(.error, message: error.toStringElseNil, error: error)
            return error
        }

        return RealmAppManager.shared.listRemoved(withId: listId)
    }

    // MARK: - List item methods

    func addListItem(
        _ listItem: ListItem,
        toList list: List
    ) -> Error? {
        guard
            let realmList = allRealmLists.first(id: list.uuid),
            let realmService = realmServices?.first(listId: list.uuid)?.realmService
        else {
            let error = createNotFoundError("list or realmService for id: \(String(describing: list.uuid))")
            log(.error, message: error.toString, error: error)
            return error
        }

        guard
            let listItemRLM = ListItemRLM(listItem)
        else {
            let error = ListRealmServiceError.generalError("Unable to create ListItemRLM from listItem")
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService.update {
            realmList.items.append(listItemRLM)
        }
    }

    func updateListItem(
        _ listItem: ListItem,
        onList list: List
    ) -> Error? {
        guard
            let realmList = allRealmLists.first(id: list.uuid),
            let realmService = realmServices?.first(listId: list.uuid)?.realmService
        else {
            let error = createNotFoundError("list or realmService for id: \(String(describing: list.uuid))")
            log(.error, message: error.toString, error: error)
            return error
        }

        guard
            let index = realmList.items.index(ofId: listItem.uuid),
            let listItemRLM = ListItemRLM(listItem)
        else {
            let error = createNotFoundError("listItem: \(String(describing: listItem.uuid))")
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService.update {
            realmList.items.replace(index: index, object: listItemRLM)
        }
    }

    func removeListItem(
        _ listItem: ListItem,
        fromList list: List
    ) -> Error? {
        guard
            let realmList = allRealmLists.first(id: list.uuid),
            let realmService = realmServices?.first(listId: list.uuid)?.realmService
        else {
            let error = createNotFoundError("list or realmService for id: \(String(describing: list.uuid))")
            log(.error, message: error.toString, error: error)
            return error
        }

        guard
            let index = realmList.items.index(ofId: listItem.uuid)
        else {
            let error = createNotFoundError("listItem: \(String(describing: listItem.uuid))")
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService.update {
            realmList.items.remove(at: index)

            if realmList.listItemSortStyleEnum == .custom,
                let index = realmList.listItemOrder.firstIndex(of: listItem.uuid ?? "") {
                realmList.listItemOrder.remove(at: index)
            }
        }
    }

    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String
    ) -> Error? {
        guard
            let srcRealmList = allRealmLists.first(id: srcListId),
            let destRealmList = allRealmLists.first(id: destListId),
            let index = srcRealmList.items.index(ofId: listItem.uuid),
            let listItemRLM = ListItemRLM(listItem)
        else {
            let error = createNotFoundError("src list \(srcListId) or dest list \(destListId)")
            log(.error, message: error.toString, error: error)
            return error
        }

        guard
            let srcRealmService = realmServices?.first(listId: srcListId)?.realmService,
            let destRealmService = realmServices?.first(listId: destListId)?.realmService
        else {
            let msg = "src list realmService \(srcListId) or dest list realmService \(destListId)"
            let error = createNotFoundError(msg)
            log(.error, message: error.toString, error: error)
            return error
        }

        let removeError = srcRealmService.update {
            srcRealmList.items.remove(at: index)
        }

        let appendError = destRealmService.update {
            destRealmList.items.append(listItemRLM)
        }

        if removeError != nil {
            log(.error, message: removeError.toStringElseNil, error: removeError)
            return removeError
        }

        if appendError != nil {
            log(.error, message: appendError.toStringElseNil, error: appendError)
            return appendError
        }

        return nil
    }

    func updateCategoryOnAllItems(
        id categoryId: String,
        to newCategory: Category
    ) {
        let filteredListsAndItems = filterListsAndItemsOnCategoryId(categoryId)
        filteredListsAndItems.forEach {
            updateCategoryOnItems($0.items, onList: $0.list, categoryId: newCategory.uuid)
        }
    }

    func removeCategoryFromAllItems(id categoryId: String) {
        let filteredListsAndItems = filterListsAndItemsOnCategoryId(categoryId)
        filteredListsAndItems.forEach {
            updateCategoryOnItems($0.items, onList: $0.list, categoryId: nil)
        }
    }

    func updateQuantityTypeOnAllItems(
        id quantityTypeId: String,
        to newType: QuantityType
    ) {
        let filteredListsAndItems = filterListsAndItemsOnQuantityType(quantityTypeId: quantityTypeId)
        filteredListsAndItems.forEach { list, items in
            updateQuantityTypeOnItems(items, onList: list, quantityTypeId: newType.uuid)
        }
    }

    // MARK: - Private methods

    private func setupListsObserver() {
        realmServices?.forEach {
            if let realmService = $0.realmService {
                observeListInRealm(realmService)
            }
        }
    }

    private func observeListInRealm(_ realmService: RealmServiceProtocol) {
        let realmListResults = realmService.realm?.objects(ListRLM.self)
        realmListsResults.append(realmListResults)

        realmService.observe(realmListResults) {
            self.handleChanges($0)
        }
    }

    private func handleChanges(
        _ changes: RealmCollectionChange<Results<ListRLM>>
    ) {
        switch changes {
        case let .error(changeError):
            let error = ListRealmServiceError.observeError(changeError.toString)
            log(.error, message: error.toString, error: error)
        default:
            sanitizeListsIfNeeded()
            delegateOutLists()
        }
    }

    private func delegateOutLists() {
        delegate?.listRealmService(
            self,
            listsUpdated: allRealmLists)
    }

    private func filterListsAndItemsOnCategoryId(
        _ id: String
    ) -> [(list: ListRLM, items: [ListItemRLM])] {
        realmListsResults
            .flatMapped
            .filterListsAndItemsOnCategory(categoryId: id)
    }

    private func filterListsAndItemsOnQuantityType(
        quantityTypeId id: String
    ) -> [(list: ListRLM, items: [ListItemRLM])] {
        realmListsResults
            .flatMapped
            .filterListsAndItemsOnQuantityType(quantityTypeId: id)
    }

    private func updateCategoryOnItems(
        _ items: [ListItemRLM],
        onList list: ListRLM,
        categoryId: String?
    ) {
        guard
            let realmService = realmServices?.first(listId: list._id)?.realmService
        else {
            return
        }

        _ = realmService.update {
            items.forEach {
                $0.category = categoryId
            }
        }
    }

    private func updateQuantityTypeOnItems(
        _ items: [ListItemRLM],
        onList list: ListRLM,
        quantityTypeId: String?
    ) {
        guard
            let realmService = realmServices?.first(listId: list._id)?.realmService
        else {
            return
        }

        _ = realmService.update {
            items.forEach {
                $0.quantityType = quantityTypeId
            }
        }
    }

    private func createNotFoundError(_ str: String) -> ListRealmServiceError {
        .notFoundError(str)
    }

    private func sanitizeListsIfNeeded() {
        allRealmLists.asLists.forEach {
            var listCopy = $0
            if listCopy.containsDuplicateItems {
                log(.info, message: "Found duplicate items in list \(String(describing: $0.uuid))")
                listCopy.dedupeItems()
                if let error = updateList(listCopy) {
                    log(.error, message: error.toString, error: error)
                }
            }
        }
    }
}

// MARK: - RealmManagerListRealmServiceDelegate

extension ListRealmService: RealmManagerListRealmServiceDelegate {
    func realmManager(
        _ realmManager: RealmAppManagerProtocol,
        observeNewlyAddedListWithId listId: String?
    ) {
        guard
            let realmService = realmServices?
                .first(listId: listId)?
                .realmService
        else {
            let msg = "Unable to find realmService for newly added list \(String(describing: listId))"
            let error = ListRealmServiceError.generalError(msg)
            log(.error, message: error.toString, error: error)
            return
        }

        observeListInRealm(realmService)
    }

    func realmManagerDelegateOutLists(
        _ realmManager: RealmAppManagerProtocol
    ) {
        delegateOutLists()
    }
}
