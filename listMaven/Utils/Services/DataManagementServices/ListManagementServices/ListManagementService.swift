import Foundation

protocol ListManagementServiceProtocol {
    var storageContext: StorageContext { get set }
    var listRealmService: ListRealmServiceProtocol? { get set }
    var localStorageService: LocalListStorageServiceProtocol { get set }
    var localDataExists: Bool { get }
    var delegate: ListManagementServiceDelegate? { get set }

    func getLists() -> [List]
    func getRealmLists() -> [ListRLM]

    func addNewList(
        name: String,
        itemSortStyle: List.ItemSortStyle?,
        categorySortStyle: List.CategorySortStyle?,
        completion: @escaping (List?, Error?) -> Void
    )

    func addNewList(
        _ list: List,
        completion: @escaping (List?, Error?) -> Void
    )

    func generateNewList(name: String) -> List

    func updateList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    )

    func removeList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    )

    func removeAllLists(
        completion: @escaping (Error?) -> Void
    )

    // MARK: - List Item Operations

    func addListItem(
        _ listItem: ListItem,
        toList list: List,
        completion: @escaping (Error?) -> Void
    )

    func updateListItem(
        _ listItem: ListItem,
        onList list: List
    ) -> Error?

    func removeListItem(
        _ listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    )

    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithData destListId: String,
        completion: @escaping (Error?) -> Void
    )

    func updateCategoryOnAllItems(
        id categoryId: String,
        to newCategory: Category
    )

    func updateCategoryOnAllItemsMERGE(
        categoryName: String,
        to newCategory: Category,
        completion: @escaping (Error?) -> Void
    )

    func updateQuantityTypeOnAllItems(
        uuid: String,
        to newType: QuantityType
    )

    func removeCategoryFromAllItems(
        id categoryId: String
    )

    func addRecentItems(
        _ recentItemData: [(name: String, category: Category?)],
        toList list: List
    ) -> [ListItem]

    func mergeLocalDataToRealm() -> [String]
}

protocol ListManagementServiceDelegate: AnyObject {
    func listManagementService(
        _ listManagementService: ListManagementServiceProtocol,
        listsUpdated lists: [List]
    )

    func listManagementService(
        _ listManagementService: ListManagementServiceProtocol,
        listsUpdated lists: [ListRLM]
    )
}

enum ListManagementServiceError: Error {
    case general(String)
    case getListsError(String)
    case addListError(String)
    case badId(String)
    case emptyNameError(String)
}

class ListManagementService: ListManagementServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        storageContext: StorageContext,
        listRealmService: ListRealmServiceProtocol? = nil
    ) {
        self.storageContext = storageContext
        if storageContext == .remote {
            self.listRealmService = listRealmService ?? ListRealmService()
            self.listRealmService?.delegate = self
        }
    }

    // MARK: - Private Properties

    private var badIdError: ListManagementServiceError {
        .badId("list/listItem uuid missing or malformed")
    }

    private var emptyNameError: ListManagementServiceError {
        .emptyNameError("name cannot be empty")
    }

    // MARK: - Public Properties

    var storageContext: StorageContext

    var listRealmService: ListRealmServiceProtocol?

    var localStorageService: LocalListStorageServiceProtocol = LocalListStorageService()

    var localDataExists: Bool {
        !(localStorageService.getLists().lists ?? []).isEmpty
    }

    weak var delegate: ListManagementServiceDelegate?

    // MARK: - Public Methods

    func getLists() -> [List] {
        switch storageContext {
        case .remote:
            return listRealmService?.getLists() ?? []
        case .local:
            let response = localStorageService.getLists()
            guard
                response.error == nil,
                let lists = response.lists
            else {
                let msg = response.error?.toString ?? "error retrieving lists"
                let error = ListManagementServiceError.getListsError(msg)
                log(.error, message: error.toString, error: error)
                return []
            }

            return lists
        }
    }

    func getRealmLists() -> [ListRLM] {
        listRealmService?.getRealmLists() ?? []
    }

    func addNewList(
        name: String,
        itemSortStyle: List.ItemSortStyle?,
        categorySortStyle: List.CategorySortStyle?,
        completion: @escaping (List?, Error?) -> Void
    ) {
        guard !name.isEmpty else {
            log(.error, message: emptyNameError.toString, error: emptyNameError)
            completion(nil, emptyNameError)
            return
        }

        let formattedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let listItemSortStyle = itemSortStyle ?? UserManagementService.itemSortStyleDefault
        let categorySortStyle = categorySortStyle ?? UserManagementService.categorySortStyleDefault
        let newList = List.generateNewList(
            withName: formattedName,
            itemSortStyle: listItemSortStyle,
            categorySortStyle: categorySortStyle)

        addList(newList) { completion($0, $1) }
    }

    func addNewList(
        _ list: List,
        completion: @escaping (List?, Error?) -> Void
    ) {
        addList(list) { completion($0, $1) }
    }

    func generateNewList(name: String) -> List {
        List.generateNewList(withName: name)
    }

    func updateList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    ) {
        var capturedError: Error?

        switch storageContext {
        case .remote:
            capturedError = listRealmService?.updateList(list)
        case .local:
            let response = localStorageService.saveList(list, ignoreItems: false)
            capturedError = response.error
            propogateUpdatedLists()
        }

        guard capturedError == nil else {
            log(.error, message: capturedError.toStringElseNil, error: capturedError)
            completion(capturedError)
            return
        }

        trackListUpdate(list: list)
        completion(capturedError)
    }

    func removeList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    ) {
        var capturedError: Error?

        switch storageContext {
        case .remote:
            capturedError = listRealmService?.removeList(list)
        case .local:
            guard let listId = list.uuid else {
                log(.error, message: badIdError.toString, error: badIdError)
                completion(badIdError)
                return
            }

            capturedError = localStorageService.removeList(id: listId)
            propogateUpdatedLists()
        }

        guard capturedError == nil else {
            log(.error, message: capturedError.toStringElseNil, error: capturedError)
            completion(capturedError)
            return
        }

        MavenMixpanel.shared?.trackEvent(event: .list(.removed), data: list)
        completion(nil)
    }

    func removeAllLists(completion: @escaping (Error?) -> Void) {
        let dispatchGroup = DispatchGroup()
        let lists = getLists()
        guard !lists.isEmpty else {
            completion(nil)
            return
        }

        var capturedError: Error?
        lists.forEach {
            dispatchGroup.enter()
            self.removeList($0) { error in
                capturedError = error
                dispatchGroup.leave()
            }
        }

        dispatchGroup.notify(queue: .main) {
            if let capturedError = capturedError {
                self.log(.error, message: capturedError.toString, error: capturedError)
            }
            completion(capturedError)
        }
    }

    // MARK: - List Item Operations

    func addListItem(
        _ listItem: ListItem,
        toList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        guard let listId = list.uuid else {
            log(.error, message: badIdError.toString, error: badIdError)
            completion(badIdError)
            return
        }

        var capturedError: Error?

        switch storageContext {
        case .remote:
            capturedError = listRealmService?.addListItem(listItem, toList: list)
        case .local:
            capturedError = localStorageService.saveListItem(listItem, onListWithId: listId)
            propogateUpdatedLists()
        }

        guard capturedError == nil else {
            log(.error, message: capturedError.toStringElseNil, error: capturedError)
            completion(capturedError)
            return
        }

        MavenMixpanel.shared?.trackEvent(event: .item(.created), data: (listItem, listId))
        completion(nil)
    }

    private func propogateUpdatedLists() {
        let lists = getLists()
        delegate?.listManagementService(self, listsUpdated: lists)
    }

    func updateListItem(
        _ listItem: ListItem,
        onList list: List
    ) -> Error? {
        guard let listId = list.uuid else {
            log(.error, message: badIdError.toString, error: badIdError)
            return badIdError
        }

        var capturedError: Error?

        switch storageContext {
        case .remote:
            capturedError = listRealmService?.updateListItem(listItem, onList: list)
        case .local:
            capturedError = localStorageService.saveListItem(listItem, onListWithId: listId)

            let lists = getLists()
            self.delegate?.listManagementService(self, listsUpdated: lists)
        }

        guard capturedError == nil else {
            log(.error, message: capturedError.toStringElseNil, error: capturedError)
            return capturedError
        }

        trackItemUpdate(listItem: listItem, onListId: listId)
        return capturedError
    }

    func removeListItem(
        _ listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        guard
            let listId = list.uuid,
            let listItemId = listItem.uuid
        else {
            log(.error, message: badIdError.toString, error: badIdError)
            completion(badIdError)
            return
        }

        var capturedError: Error?

        switch storageContext {
        case .remote:
            capturedError = listRealmService?.removeListItem(listItem, fromList: list)
        case .local:
            capturedError = localStorageService.removeListItem(
                id: listItemId,
                fromListWithId: listId)
            propogateUpdatedLists()
        }

        guard capturedError == nil else {
            log(.error, message: capturedError.toStringElseNil, error: capturedError)
            completion(capturedError)
            return
        }

        MavenMixpanel.shared?.trackEvent(event: .item(.removed), data: (listItemId, listId))

        completion(capturedError)
    }

    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithData destListId: String,
        completion: @escaping (Error?) -> Void
    ) {
        var capturedError: Error?

        switch storageContext {
        case .remote:
            capturedError = listRealmService?.moveListItemToNewList(
                listItem,
                fromListWithId: srcListId,
                toListWithId: destListId)
        case .local:
            capturedError = localStorageService.moveListItemToNewList(
                listItem,
                fromListWithId: srcListId,
                toListWithId: destListId)
            propogateUpdatedLists()
        }

        guard capturedError == nil else {
            log(.error, message: capturedError.toStringElseNil, error: capturedError)
            completion(capturedError)
            return
        }

        completion(nil)
    }

    func updateCategoryOnAllItems(
        id categoryId: String,
        to newCategory: Category
    ) {
        switch storageContext {
        case .remote:
            listRealmService?.updateCategoryOnAllItems(id: categoryId, to: newCategory)
        case .local:
            localStorageService.updateCategoryOnAllItems(id: categoryId, to: newCategory)
        }
    }

    func updateCategoryOnAllItemsMERGE(
        categoryName: String,
        to newCategory: Category,
        completion: @escaping (Error?) -> Void
    ) {
        localStorageService.updateCategoryOnAllItemsMERGE(
            categoryName: categoryName,
            to: newCategory) { completion($0) }
    }

    func removeCategoryFromAllItems(
        id categoryId: String
    ) {
        switch storageContext {
        case .remote:
            listRealmService?.removeCategoryFromAllItems(id: categoryId)
        case .local:
            localStorageService.updateCategoryOnAllItems(id: categoryId, to: nil)
        }
    }

    func updateQuantityTypeOnAllItems(
        uuid: String,
        to newType: QuantityType
    ) {
        switch storageContext {
        case .remote:
            listRealmService?.updateQuantityTypeOnAllItems(id: uuid, to: newType)
        case .local:
            localStorageService.updateQuantityTypeOnAllItems(uuid: uuid, to: newType)
        }
    }

    func addRecentItems(
        _ recentItemData: [(name: String, category: Category?)],
        toList list: List
    ) -> [ListItem] {
        let items: [ListItem] = recentItemData.map {
            let props: ListItem.Properties = (
                name: $0.name,
                category: $0.category,
                notes: nil,
                quantity: nil,
                quantityType: nil)
            return ListItem.generate(properties: props)
        }

        items.forEach {
            addListItem($0, toList: list) { _ in }
        }

        return items
    }

    func mergeLocalDataToRealm() -> [String] {
        guard let lists = localStorageService.getLists().lists else {
            return []
        }

        var addedListIds: [String] = []
        lists.forEach {
            if let list = listRealmService?.addList($0), let listId = list.uuid {
                addedListIds.append(listId)
            }
        }

        return addedListIds
    }

    // MARK: - Private methods

    private func addList(
        _ list: List,
        completion: @escaping (List?, Error?) -> Void
    ) {
        var addedList: List?
        switch storageContext {
        case .remote:
            addedList = listRealmService?.addList(list)
        case .local:
            let response = localStorageService.saveList(list, ignoreItems: false)
            guard response.error == nil, let localList = response.list else {
                completion(nil, response.error)
                return
            }
            addedList = localList
        }

        MavenMixpanel.shared?.trackEvent(event: .list(.created), data: list)
        completion(addedList, nil)
    }

    private func trackItemUpdate(listItem updatedListItem: ListItem, onListId id: String) {
        let lists = getLists()
        guard
            let listIndex = lists.firstIndex(of: id),
            let savedListItem = lists[listIndex].items?.first(id: updatedListItem.uuid)
        else {
            return
        }
        MavenMixpanel.shared?.trackEvent(event: .item(.updated), data: (savedListItem, updatedListItem))
    }

    private func trackListUpdate(list updatedList: List) {
        let lists = getLists()
        guard let savedList = lists.first(id: updatedList.uuid) else {
            return
        }
        MavenMixpanel.shared?.trackEvent(event: .list(.updated), data: (savedList, updatedList))
    }
}

// MARK: - ListRealmServiceDelegate

extension ListManagementService: ListRealmServiceDelegate {
    func listRealmService(
        _ listRealmService: ListRealmService,
        listsUpdated lists: [ListRLM]
    ) {
        delegate?.listManagementService(self, listsUpdated: lists)
    }
}
