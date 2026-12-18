import Foundation

enum StorageContext {
    case remote
    case local
}

enum DataManagmentServiceError: Error {
    case addListError(String)
    case saveError(String)
    case renameError(String)
    case retrieveError(String)
    case removeError(String)
    case badId(String)
    case general(String)
}

class DataManagementService: DataManagementServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        storageContext: StorageContext = SessionManager.shared.sessionType == .signedIn ? .remote : .local,
        userManagementService: UserManagementServiceProtocol? = nil,
        listManagementService: ListManagementServiceProtocol? = nil,
        categoryManagementService: CategoryManagementServiceProtocol? = nil,
        quantityTypeManagementService: QuantityTypeManagementServiceProtocol? = nil,
        addedItemDataManagementService: AddedItemDataManagementServiceProtocol? = nil
    ) {
        self.storageContext = storageContext
        self.userManagementService = userManagementService ?? UserManagementService(storageContext: storageContext)
        self.listManagementService = listManagementService ?? ListManagementService(storageContext: storageContext)
        self.categoryManagementService = categoryManagementService ?? CategoryManagementService(storageContext: storageContext)
        self.quantityTypeManagementService = quantityTypeManagementService ?? QuantityTypeManagementService(storageContext: storageContext)
        self.addedItemDataManagementService = addedItemDataManagementService ?? AddedItemDataManagementService(storageContext: storageContext)

        self.userManagementService.delegate = self
        self.listManagementService.delegate = self
        self.categoryManagementService.delegate = self
        self.quantityTypeManagementService.delegate = self

        // Impl date 3-11
        if !userDefaults.getBool(forKey: .categoryMergeCompleted) {
            performCategoryV2Merge()
            userDefaults.setObject(true, forKey: .categoryMergeCompleted)
        }
    }

    // MARK: - Private properties

    var anyLocalDataExists: Bool {
        listManagementService.localDataExists ||
        categoryManagementService.localDataExists ||
        addedItemDataManagementService.localDataExists
    }

    // MARK: - Public properties

    var storageContext: StorageContext

    var userManagementService: UserManagementServiceProtocol

    var listManagementService: ListManagementServiceProtocol

    var categoryManagementService: CategoryManagementServiceProtocol

    var quantityTypeManagementService: QuantityTypeManagementServiceProtocol

    var addedItemDataManagementService: AddedItemDataManagementServiceProtocol

    var userDefaults: MavenUserDefaultsProtocol = MavenUserDefaults()

    var badIdError: DataManagmentServiceError {
        .badId("list/listItem uuid missing or malformed")
    }

    weak var delegate: DataManagementServiceDelegate?

    // MARK: - User Operations

    var userCanUploadLocalData: Bool {
        let anyLocalDataExists = anyLocalDataExists
        let hasUserUploadedLocaData = !userManagementService.hasUploadedLocalData
        return anyLocalDataExists && hasUserUploadedLocaData
    }

    func getUserProfileData() -> (userName: String?, email: String?) {
        userManagementService.getUserProfileData()
    }

    func updateUserName(_ userName: String) -> Error? {
        userManagementService.updateUserName(userName)
    }

    func getListOrder(completion: @escaping ([String]) -> Void) {
        let listOrder = userManagementService.getListsOrder()
        completion(listOrder)
    }

    func updateListOrder(
        order: [String],
        completion: @escaping (Error?) -> Void
    ) {
        userManagementService.updateListOrder(order)
        completion(nil)
    }

    func getDefaultListItemSortStyle() -> List.ItemSortStyle {
        userManagementService.getDefaultListItemSortStyle()
    }

    func updateDefaultListItemSortStyle(_ sortStyle: List.ItemSortStyle) -> Error? {
        userManagementService.updateDefaultListItemSortStyle(sortStyle)
    }

    func getDefaultCategorySortStyle() -> List.CategorySortStyle {
        userManagementService.getDefaultCategorySortStyle()
    }

    func updateDefaultCategorySortStyle(_ sortStyle: List.CategorySortStyle) -> Error? {
        userManagementService.updateDefaultCategorySortStyle(sortStyle)
    }

    // MARK: - List Operations

    func getLists(completion: @escaping ([List]) -> Void) {
        let lists = listManagementService.getLists()
        completion(lists)
    }

    func addNewList(
        name: String,
        completion: @escaping (List?, Error?) -> Void
    ) {
        let itemSortStyle = userManagementService.getDefaultListItemSortStyle()
        let categorySortStyle = userManagementService.getDefaultCategorySortStyle()
        listManagementService.addNewList(
            name: name,
            itemSortStyle: itemSortStyle,
            categorySortStyle: categorySortStyle) { addedList, error in
            guard
                error == nil,
                let addedList = addedList,
                let addedListId = addedList.uuid
            else {
                self.log(.error, message: error.toStringElseNil, error: error)
                completion(nil, error)
                return
            }

            self.userManagementService.saveAddedListId(addedListId)
            completion(addedList, nil)
        }
    }

    func addNewList(
        _ list: List,
        completion: @escaping (List?, Error?) -> Void
    ) {
        listManagementService.addNewList(list) { addedList, error in
            guard
                error == nil,
                let addedList = addedList,
                let addedListId = addedList.uuid
            else {
                self.log(.error, message: error.toStringElseNil, error: error)
                completion(nil, error)
                return
            }

            self.userManagementService.saveAddedListId(addedListId)
            completion(addedList, nil)
        }
    }

    func updateList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    ) {
        listManagementService.updateList(list) { completion($0) }
    }

    func removeList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    ) {
        listManagementService.removeList(list) { error in
            guard error == nil else {
                completion(error)
                return
            }

            if let listId = list.uuid { // what happens if this fails?
                self.userManagementService.removeListId(listId)
            }

            completion(nil)
        }
    }

    func removeAllLists(
        completion: @escaping (Error?) -> Void
    ) {
        listManagementService.removeAllLists { completion($0) }
    }

    func generateNewList(name: String) -> List {
        listManagementService.generateNewList(name: name)
    }

    // MARK: - ListItem Operations

    func addListItem(
        _ listItem: ListItem,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        let updatedListItem = updateListItemCategoryIfNeeded(listItem)
        if let category = listItem.categoryV2 {
            _ = self.categoryManagementService.addCategory(category)
            // watch this^^ -- might cause problems in remote context
        }

        self.listManagementService.addListItem(updatedListItem, toList: list) { error in
            guard error == nil else {
                completion(nil, error)
                return
            }

            self.recordAddedItemData(listItem, completion: nil)

            completion(listItem, nil)
        }
    }

    func addListItem(
        fromProperties props: ListItem.Properties,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        let listItem = ListItem.generate(properties: props)
        addListItem(listItem, toList: list) { completion($0, $1) }
    }

    func updateListItem(
        _ listItem: ListItem,
        onList list: List
    ) -> (ListItem?, Error?) {
        let updatedListItem = updateListItemCategoryIfNeeded(listItem)
        let listItemUpdateError = listManagementService.updateListItem(updatedListItem, onList: list)

        if let category = updatedListItem.categoryV2 { // catch all
            let categoryAddError = categoryManagementService.addCategory(category)
            return (updatedListItem, categoryAddError)
        }

        return (updatedListItem, listItemUpdateError)
    }

    func removeListItem(
        _ listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        listManagementService.removeListItem(listItem, fromList: list) { error in
            completion(error)
        }
    }

    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String,
        completion: @escaping (Error?) -> Void
    ) {
        listManagementService.moveListItemToNewList(
            listItem,
            fromListWithId: srcListId,
            toListWithData: destListId) { completion($0) }
    }

    // MARK: - Category Operations

    func getCategories() -> [Category] {
        categoryManagementService.getCategories()
    }

    func addCategory(
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        categoryManagementService.addCategory(
            name: name,
            commonCategory: commonCategory) { completion($0, $1) }
    }

    func addCategory(
        _ category: Category,
        completion: @escaping (Error?) -> Void
    ) {
        let error = categoryManagementService.addCategory(category)
        completion(error)
    }

    func updateCategory(
        id: String,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Error?) -> Void
    ) {
        categoryManagementService.updateCategory(
            id: id,
            name: name,
            commonCategory: commonCategory) { updatedCategory, error in
            guard
                error == nil,
                let updatedCategory = updatedCategory
            else {
                self.log(.error, message: error.toStringElseNil, error: error)
                completion(error)
                return
            }

            self.listManagementService.updateCategoryOnAllItems(
                id: id,
                to: updatedCategory)
            completion(nil)
        }
    }

    func removeCategory(
        _ category: Category
    ) -> Error? {
        guard let categoryId = category.uuid else {
            self.log(.error, message: badIdError.toString, error: badIdError)
            return badIdError
        }

        let error = categoryManagementService.removeCategory(id: categoryId)
        guard error == nil else {
            return error
        }

        self.listManagementService.removeCategoryFromAllItems(id: categoryId)
        return nil
    }

    // MARK: - Quantity Type Operations

    func getQuantityTypes() -> [QuantityType] {
        quantityTypeManagementService.getQuantityTypes()
    }

    func addQuantityType(
        name: String
    ) -> (newType: QuantityType?, error: Error?) {
        quantityTypeManagementService.add(name: name)
    }

    func updateQuantityTypeName(
        uuid: String,
        newName: String
    ) -> Error? {
        let response = quantityTypeManagementService.update(uuid: uuid, newName: newName)
        guard let updatedType = response.updatedType, response.error == nil else {
            return response.error
        }

        listManagementService.updateQuantityTypeOnAllItems(uuid: uuid, to: updatedType)
        return nil
    }

    func removeQuantityType(uuid: String) -> Error? {
        quantityTypeManagementService.remove(uuid: uuid)
    }

    // MARK: - Added Item Data Operations

    func getItemNamesForRootSubstring(
        _ query: String,
        completion: @escaping ([String]) -> Void
    ) {
        addedItemDataManagementService.getItemNamesForRootSubstring(query) { completion($0) }
    }

    func removeSuggestedItem(
        name: String,
        completion: @escaping (Error?) -> Void
    ) {
        let error = addedItemDataManagementService.removeAddedItemData(name: name)
        completion(error)
    }

    func removeAllAddedItemData(completion: @escaping (Error?) -> Void) {
        let error = addedItemDataManagementService.removeAllAddedItemData()
        completion(error)
    }

    func getRecentItemCount() -> Int {
        addedItemDataManagementService.recentItemCount
    }

    func getRecentItems(query: String?) -> [RecentItemData] {
        addedItemDataManagementService.getRecentItems(query: query)
    }

    func addRecentItems(
        _ recentItemData: [RecentItemData],
        toList list: List
    ) {
        let categories = categoryManagementService.getCategories()
        let mappedRecentItemData = self.mapRecentItemDataCategories(
            recentItemData,
            categories: categories)

        let addedItems = self.listManagementService.addRecentItems(
            mappedRecentItemData,
            toList: list)

        addedItems.forEach {
            self.recordAddedItemData($0, completion: nil)
        }
    }

    // MARK: - Misc

    func mergeLocalDataToRealm() {
        guard
            FeatureFlags.realmEnabled,
            let userId = userManagementService.userId
        else {
            return
        }

        let key = MavenUserDefaults.Key.mergeLocalDataToRealmCompleted.appending(userId)
        guard !userDefaults.getBool(forKey: key) else {
            return
        }

        log(.info, message: "Performing data merge from local -> remote")

        let addedListIds = listManagementService.mergeLocalDataToRealm()
        addedListIds.forEach { userManagementService.saveAddedListId($0) }
        categoryManagementService.mergeLocalDataToRealm()
        addedItemDataManagementService.mergeLocalDataToRealm()

        userDefaults.setObject(true, forKey: key)
    }

    // MARK: - Private functions

    private func recordAddedItemData(
        _ listItem: ListItem,
        completion: (() -> Void)?
    ) {
        _ = addedItemDataManagementService.recordAddedItemData(listItem)
        completion?()
    }

    private func updateListItemCategoryIfNeeded(
        _ listItem: ListItem
    ) -> ListItem {
        var listItemCopy = listItem
        let categories = categoryManagementService.getCategories()
        if let existingCategory = categories.first(name: listItemCopy.categoryV2?.name) {
            listItemCopy.categoryV2 = existingCategory
        }

        return listItemCopy
    }

    private func performCategoryV2Merge() {
        let oldCategories = categoryManagementService.getUserDefinedCategories()
        oldCategories.forEach { name in
            let convertedCategory = Category.generate(name: name)
            _ = categoryManagementService.addCategory(convertedCategory)
            self.listManagementService.updateCategoryOnAllItemsMERGE(
                categoryName: name,
                to: convertedCategory) { _ in }
        }
    }

    private func mapRecentItemDataCategories(
        _ recentItemData: [RecentItemData],
        categories: [Category]
    ) -> [(String, Category?)] {
        recentItemData.map {
            let existingCategory = categories.first(name: $0.categoryName)
            return ($0.itemName, existingCategory)
        }
    }
}

// MARK: - UserManagementServiceDelegate

extension DataManagementService: UserManagementServiceDelegate {
    func userManagementService(
        _ userManagementService: UserManagementServiceProtocol,
        listOrderUpdated listOrder: [String]
    ) {
        delegate?.dataManagementService(self, listOrderUpdated: listOrder)
    }

    func userManagementService(
        _ userManagementService: UserManagementServiceProtocol,
        firstNameUpdated firstName: String?
    ) {
        // does this need to guard against empty strings?
        let name = firstName ?? ""
        delegate?.dataManagementService(self, firstNameUpdated: name)
    }
}

// MARK: - ListManagementServiceDelegate

extension DataManagementService: ListManagementServiceDelegate {
    func listManagementService(
        _ listManagementService: ListManagementServiceProtocol,
        listsUpdated lists: [List]
    ) {
        delegate?.dataManagementService(self, allListsUpdated: lists)
    }

    func listManagementService(
        _ listManagementService: ListManagementServiceProtocol,
        listsUpdated realmLists: [ListRLM]
    ) {
        let categories = getCategories()
        let quantityTypes = quantityTypeManagementService.getQuantityTypes()
        let lists = self.mapRealmDataToLists(
            realmLists: realmLists,
            categories: categories,
            quantityTypes: quantityTypes)

        self.delegate?.dataManagementService(
            self,
            allListsUpdated: lists)
    }
}

// MARK: - CategoryManagementServiceDelegate

extension DataManagementService: CategoryManagementServiceDelegate {
    func categoryManagementService(
        _ categoryManagementService: CategoryManagementServiceProtocol,
        categoriesUpdated categories: [Category]
    ) {
        delegate?.dataManagementService(
            self,
            categoriesUpdated: categories)

        guard
            FeatureFlags.realmEnabled,
            storageContext == .remote
        else {
            return
        }

        let realmLists = listManagementService.getRealmLists()
        let quantityTypes = quantityTypeManagementService.getQuantityTypes()
        let lists = mapRealmDataToLists(
            realmLists: realmLists,
            categories: categories,
            quantityTypes: quantityTypes)

        delegate?.dataManagementService(
            self,
            allListsUpdated: lists)
    }

    private func mapRealmDataToLists(
        realmLists: [ListRLM],
        categories: [Category],
        quantityTypes: [QuantityType]
    ) -> [List] {
        realmLists.map { realmList -> List in
            let items = realmList.items.asArray.map { realmItem -> ListItem in
                let category = categories.first(id: realmItem.category)
                let quantityType = quantityTypes.first(id: realmItem.quantityType)
                return ListItem(realmItem, category: category, quantityType: quantityType)
            }
            return List(realmList, items: items)
        }
    }
}

// MARK: - QuantityTypeManagementServiceDelegate

extension DataManagementService: QuantityTypeManagementServiceDelegate {
    func quantityTypeManagementService(
        _ quantityTypeManagementService: QuantityTypeManagementServiceProtocol,
        typesUpdated types: [QuantityType]
    ) {
        delegate?.dataManagementService(self, quantityTypesUpdated: types)
    }
}
