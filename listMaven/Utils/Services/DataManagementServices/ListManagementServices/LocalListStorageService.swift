import Foundation

protocol LocalListStorageServiceProtocol {
    var fileManagerService: FileManagerServiceProtocol { get set }

    func getLists() -> (lists: [List]?, error: Error?)

    func saveList(
        _ list: List,
        ignoreItems: Bool
    ) -> (list: List?, error: Error?)

    func removeList(id listId: String) -> Error?

    func saveListItem(
        _ listItem: ListItem,
        onListWithId listId: String
    ) -> Error?

    func removeListItem(
        id listItemId: String,
        fromListWithId listId: String
    ) -> Error?

    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String
    ) -> Error?

    func updateCategoryOnAllItems(
        id categoryId: String,
        to newCategory: Category?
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
}

enum LocalListStorageServiceError: Error {
    case notFound(String)
    case general(String)
    case badId
}

class LocalListStorageService: LocalListStorageServiceProtocol, MavenLoggerProtocol {
    // MARK: - Private Properties

    private var badIdError: LocalListStorageServiceError {
        .badId
    }

    private enum Filename {
        case list(String)
        case listsOrder

        var toString: String {
            switch self {
            case let .list(name):
                return "list_\(name)"
            case .listsOrder:
                return "listsOrder"
            }
        }
    }

    private enum DirName: String {
        case lists
    }

    private enum FileExt: String {
        case list
    }

    // MARK: - Public Properties

    var fileManagerService: FileManagerServiceProtocol = FileManagerService.shared

    // MARK: - Public Methods

    func getLists() -> (lists: [List]?, error: Error?) {
        let response = getAllListsFromDisk()
        guard
            response.error == nil,
            let lists = response.lists
        else {
            let msg = response.error?.toString ?? "Unable to get lists from disk"
            let error = LocalListStorageServiceError.general(msg)
            log(.error, message: error.toString, error: error)
            return (nil, error)
        }

        return (lists, nil)
    }

    func saveList(
        _ list: List,
        ignoreItems: Bool
    ) -> (list: List?, error: Error?) {
        guard let listId = list.uuid else {
            log(.error, message: badIdError.toString, error: badIdError)
            return (nil, badIdError)
        }

        let response = getAllListsFromDisk()
        guard
            response.error == nil,
            let lists = response.lists
        else {
            let msg = response.error?.toString ?? badIdError.toString
            let error = LocalListStorageServiceError.general(msg)
            log(.error, message: error.toString, error: error)
            return (nil, error)
        }

        var updatedList: List
        if var localSavedList = lists.first(id: listId) {
            localSavedList.overwriteDataFrom(list, ignoreItems: ignoreItems)
            updatedList = localSavedList
        } else {
            updatedList = list
        }

        if let error = saveListToDisk(updatedList) {
            log(.error, message: error.toString, error: error)
            return (nil, error)
        } else {
            return (updatedList, nil)
        }
    }

    func removeList(id listId: String) -> Error? {
        removeDataFromFile(
            .list(listId),
            dir: DirName.lists,
            ext: FileExt.list)
    }

    // MARK: - ListItem Operations

    func saveListItem(
        _ listItem: ListItem,
        onListWithId listId: String
    ) -> Error? {
        let response = getAllListsFromDisk()
        guard
            response.error == nil,
            let lists = response.lists,
            let list = lists.first(id: listId)
        else {
            let msg = response.error?.toString ?? badIdError.toString
            let error = LocalListStorageServiceError.general(msg)
            log(.error, message: error.toString, error: error)
            return error
        }

        if list.items?.contains(id: listItem.uuid) ?? false {
            return updateListItem(listItem, onListWithId: list.uuid)
        } else {
            return addListItem(listItem, toListWithId: list.uuid)
        }
    }

    func removeListItem(
        id listItemId: String,
        fromListWithId listId: String
    ) -> Error? {
        let response = getAllListsFromDisk()
        guard
            response.error == nil,
            var list = response.lists?.first(id: listId),
            let index = list.items?.firstIndex(ofId: listItemId)
        else {
            let msg = response.error?.toString ?? badIdError.toString
            let error = LocalListStorageServiceError.general(msg)
            log(.error, message: error.toString, error: error)
            return error
        }

        if list.listItemSortStyle == .custom,
            let index = list.listItemOrder?.firstIndex(of: listItemId) {
            list.listItemOrder?.remove(at: index)
        }

        list.items?.remove(at: index)
        if let error = saveListToDisk(list) {
            log(.error, message: error.toString, error: error)
            return error
        } else {
            return nil
        }
    }

    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String
    ) -> Error? {
        guard let listItemId = listItem.uuid else {
            log(.error, message: badIdError.toString, error: badIdError)
            return badIdError
        }

        let removeError = removeListItem(id: listItemId, fromListWithId: srcListId)
        let saveError = saveListItem(listItem, onListWithId: destListId)

        if removeError != nil {
            log(.error, message: removeError.toStringElseNil, error: removeError)
            return removeError
        }

        if saveError != nil {
            log(.error, message: saveError.toStringElseNil, error: saveError)
            return saveError
        }

        return nil
    }

    func updateCategoryOnAllItems(
        id categoryId: String,
        to newCategory: Category?
    ) {
        filterListsAndItemsOnCategory(categoryId: categoryId) { filteredListsAndItems in
            self.updateCategoryOnEachItemFor(
                filteredListsAndItems,
                category: newCategory)
        }
    }

    func updateCategoryOnAllItemsMERGE(
        categoryName: String,
        to newCategory: Category,
        completion: @escaping (Error?) -> Void
    ) {
        let response = getLists()

        guard
            response.error == nil,
            let lists = response.lists
        else {
            completion(nil)
            return
        }

        let allItemsWithOldCategory = lists.allItems.filter { $0.category?.sanitized == categoryName.sanitized }

        guard !allItemsWithOldCategory.isEmpty else {
            completion(nil)
            return
        }

        let filteredListsAndItems: [(list: List, items: [ListItem])] = lists.compactMap { list in
            if let items = list.items?.filter({ allItemsWithOldCategory.contains($0) }) {
                return (list, items)
            } else {
                return nil
            }
        }

        self.updateCategoryOnEachItemFor(
            filteredListsAndItems,
            category: newCategory)
    }

    func updateQuantityTypeOnAllItems(
        uuid: String,
        to newType: QuantityType
    ) {
        let filteredListsAndItems = filterListsAndItemsOnQuantityType(quantityTypeId: uuid)
        filteredListsAndItems.forEach { list, items in
            updateQuantityType(onItems: items, list: list, quantityType: newType)
        }
    }

    // MARK: - Private Methods

    private func addListItem(
        _ listItem: ListItem,
        toListWithId listId: String?
    ) -> Error? {
        guard var list = getListFromDisk(id: listId) else {
            let msg = "List \(String(describing: listId))"
            let error = LocalListStorageServiceError.notFound(msg)
            return error
        }

        list.items?.append(listItem)
        if let error = saveListToDisk(list) {
            log(.error, message: error.toString, error: error)
            return error
        }
        return nil
    }

    private func updateListItem(
        _ listItem: ListItem,
        onListWithId listId: String?
    ) -> Error? {
        guard var list = getListFromDisk(id: listId) else {
            let msg = "List \(String(describing: listId))"
            let error = LocalListStorageServiceError.notFound(msg)
            return error
        }

        guard let index = list.items?.firstIndex(ofId: listItem.uuid) else {
            let errMsg = "Unable to find item \(listItem.uuid ?? "") in list \(list.uuid ?? "")"
            let error = LocalListStorageServiceError.general(errMsg)
            log(.error, message: error.toString, error: error)
            return error
        }

        list.items?[index] = listItem
        if let error = saveListToDisk(list) {
            log(.error, message: error.toString, error: error)
            return error
        }

        return nil
    }

    private func getAllListsFromDisk() -> (lists: [List]?, error: Error?) {
        do {
            let lists = try fileManagerService.retrieveAllListFiles(
                fromDirectory: DirName.lists.rawValue,
                withExtension: FileExt.list.rawValue,
                as: List.self)
            return (lists, nil)
        } catch {
            return (nil, error)
        }
    }

    private func saveListToDisk(_ list: List) -> Error? {
        guard let listId = list.uuid else {
            log(.error, message: badIdError.toString, error: badIdError)
            return badIdError
        }

        return saveDataToFile(
            list,
            dir: .lists,
            fileName: .list(listId),
            ext: .list)
    }

    private func getDataFromFile<T: Decodable>(
        _ fileName: Filename,
        as type: T.Type
    ) -> (data: T?, error: Error?) {
        do {
            let data = try fileManagerService.retrieve(
                fileName.toString,
                as: type)
            return (data, nil)
        } catch {
            return (nil, error)
        }
    }

    private func saveDataToFile<T: Encodable>(
        _ data: T,
        dir: DirName? = nil,
        fileName: Filename,
        ext: FileExt? = nil
    ) -> Error? {
        do {
            try fileManagerService.store(
                data,
                toDirectory: dir?.rawValue,
                withName: fileName.toString,
                withExtension: ext?.rawValue)
            return nil
        } catch {
            return error
        }
    }

    private func removeDataFromFile(
        _ fileName: Filename,
        dir: DirName? = nil,
        ext: FileExt? = nil
    ) -> Error? {
        do {
            try fileManagerService.remove(
                fromDirectory: dir?.rawValue,
                fileName: fileName.toString,
                withExtension: ext?.rawValue)
            return nil
        } catch {
            return error
        }
    }

    private func filterListsAndItemsOnCategory(
        categoryId id: String,
        completion: @escaping ([(list: List, items: [ListItem])]) -> Void
    ) {
        let response = getLists()

        guard
            response.error == nil,
            let lists = response.lists
        else {
            completion([])
            return
        }

        let filteredListsAndItems = lists.filterListsAndItemsOnCategory(categoryId: id)
        completion(filteredListsAndItems)
    }

    private func filterListsAndItemsOnQuantityType(
        quantityTypeId id: String
    ) -> [(list: List, items: [ListItem])] {
        let response = getLists()

        guard
            response.error == nil,
            let lists = response.lists
        else {
            return []
        }

        return lists.filterListsAndItemsOnQuantityType(quantityTypeId: id)
    }
    

    private func updateCategoryOnEachItemFor(
        _ listsAndItems: [(list: List, items: [ListItem])],
        category: Category?
    ) {
        listsAndItems.forEach {
            updateCategory(onItems: $0.items, list: $0.list, category: category)
        }
    }

    private func updateCategory(
        onItems items: [ListItem],
        list: List,
        category: Category?
    ) {
        items.forEach {
            var listItemCopy = $0
            listItemCopy.category = nil
            listItemCopy.categoryV2 = category
            _ = updateListItem(listItemCopy, onListWithId: list.uuid)
        }
    }

    private func updateQuantityType(
        onItems items: [ListItem],
        list: List,
        quantityType: QuantityType
    ) {
        items.forEach {
            var listItemCopy = $0
            listItemCopy.quantityType = quantityType
            _ = updateListItem(listItemCopy, onListWithId: list.uuid)
        }
    }

    private func getListFromDisk(id: String?) -> List? {
        let response = getAllListsFromDisk()
        guard
            response.error == nil,
            let list = response.lists?.first(id: id)
        else {
            let msg = response.error?.toString ?? badIdError.toString
            let error = LocalListStorageServiceError.general(msg)
            log(.error, message: error.toString, error: error)
            return nil
        }

        return list
    }
}
