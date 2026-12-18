@testable import listMaven

class FakeListManagementService: ListManagementServiceProtocol {
    func updateQuantityTypeOnAllItems(uuid: String, to newType: listMaven.QuantityType) {}
    
    var storageContext: StorageContext = .local
    
    var listRealmService: ListRealmServiceProtocol?
    
    var getRealmListsCalled = false
    var getRealmListsStubReturn: [ListRLM]?

    func getRealmLists() -> [ListRLM] {
        getRealmListsCalled = true
        return getRealmListsStubReturn ?? []
    }
    
    var localStorageService: LocalListStorageServiceProtocol = FakeLocalListStorageService()
    
    var stubLocalDataExists: Bool?

    var localDataExists: Bool {
        stubLocalDataExists ?? false
    }
    
    var delegate: ListManagementServiceDelegate?
    
    var getListsCalled = false
    var getListsStubCompletion: [List]?
    
    func getLists(
        completion: @escaping ([List]) -> Void
    ) {
        getListsCalled = true
        completion(getListsStubCompletion ?? [])
    }
    
    var addNewListNameCapturedNameParam: String?
    var addNewListNameCapturedItemSortStyleParam: List.ItemSortStyle?
    var addNewListNameCapturedCategorySortStyleParam: List.CategorySortStyle?
    var addNewListNameStubCompletion: (List?, Error?)?
    
    func addNewList(
        name: String,
        itemSortStyle: List.ItemSortStyle?,
        categorySortStyle: List.CategorySortStyle?,
        completion: @escaping (List?, Error?) -> Void
    ) {
        addNewListNameCapturedNameParam = name
        addNewListNameCapturedItemSortStyleParam = itemSortStyle
        addNewListNameCapturedCategorySortStyleParam = categorySortStyle
        completion(
            addNewListNameStubCompletion?.0,
            addNewListNameStubCompletion?.1)
    }
    
    var addNewListCapturedListParam: List?
    var addNewListStubCompletion: (List?, Error?)?
    
    func addNewList(
        _ list: List,
        completion: @escaping (List?, Error?) -> Void
    ) {
        addNewListCapturedListParam = list
        completion(
            addNewListStubCompletion?.0,
            addNewListStubCompletion?.1)
    }
    
    var generateNewListCapturedNameParam: String?
    var generateNewListStubReturn: List?

    func generateNewList(
        name: String
    ) -> List {
        generateNewListCapturedNameParam = name
        return generateNewListStubReturn ?? ListFactory.stubList()
    }
    
    var updateListCapturedListParam: List?
    var updateListStubCompletion: Error?
    
    func updateList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    ) {
        updateListCapturedListParam = list
        completion(updateListStubCompletion)
    }
    
    var removeListCapturedListParam: List?
    var removeListStubCompletion: Error?
    
    func removeList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    ) {
        removeListCapturedListParam = list
        completion(removeListStubCompletion)
    }
    
    var removeAllListsCalled = false
    var removeAllListsStubCompletion: Error?

    func removeAllLists(
        completion: @escaping (Error?) -> Void
    ) {
        removeAllListsCalled = true
        completion(removeAllListsStubCompletion)
    }
    
    var renameListCapturedListParam: List?
    var renameListCapturedNameParam: String?
    var renameListStubCompletion: Error?
    
    func renameList(
        _ list: List,
        name: String,
        completion: @escaping (Error?) -> Void
    ) {
        renameListCapturedListParam = list
        renameListCapturedNameParam = name
        completion(renameListStubCompletion)
    }
    
    // TODO: move to user management service spec
//    var getListOrderCalled = false
//    var getListOrderStubCompletion: [String]?
//
//    func getListOrder(completion: @escaping ([String]) -> Void) {
//        getListOrderCalled = true
//        completion(getListOrderStubCompletion ?? [])
//    }
//
//    var updateListOrderCapturedOrderParam: [String]?
//    var updateListOrderStubCompletion: Error?
//
//    func updateListOrder(
//        order: [String],
//        completion: @escaping (Error?) -> Void
//    ) {
//        updateListOrderCapturedOrderParam = order
//        completion(updateListOrderStubCompletion)
//    }
    
    var addListItemCapturedListItemParam: ListItem?
    var addListItemCapturedToListParam: List?
    var addListItemStubCompletion: Error?

    func addListItem(
        _ listItem: ListItem,
        toList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        addListItemCapturedListItemParam = listItem
        addListItemCapturedToListParam = list
        completion(addListItemStubCompletion)
    }
    
    var updateListItemCapturedListItemParam: ListItem?
    var updateListItemCapturedOnListParam: List?
    var updateListItemStubCompletion: Error?
    
    func updateListItem(
        _ listItem: ListItem,
        onList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        updateListItemCapturedListItemParam = listItem
        updateListItemCapturedOnListParam = list
        completion(updateListItemStubCompletion)
    }
    
    var removeListItemCapturedListItem: ListItem?
    var removeListItemCapturedFromListParam: List?
    var removeListItemStubCompletion: Error?
    
    func removeListItem(
        _ listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        removeListItemCapturedListItem = listItem
        removeListItemCapturedFromListParam = list
        completion(removeListItemStubCompletion)
    }
    
    var moveListItemToNewListCapturedListItemParam: ListItem?
    var moveListItemToNewListCapturedFromListWithIdParam: String?
    var moveListItemToNewListCapturedToListWithDataParam: String?
    var moveListItemToNewListStubCompletion: Error?
    
    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithData destListId: String,
        completion: @escaping (Error?) -> Void
    ) {
        moveListItemToNewListCapturedListItemParam = listItem
        moveListItemToNewListCapturedFromListWithIdParam = srcListId
        moveListItemToNewListCapturedToListWithDataParam = destListId
        completion(moveListItemToNewListStubCompletion)
    }

    var addRecentItemsCapturedRecentItemData: [(name: String, category: Category?)]?
    var addRecentItemsCapturedListParam: List?
    var addRecentItemsStubReturn: [ListItem]?

    func addRecentItems(
        _ recentItemData: [(name: String, category: Category?)],
        toList list: List
    ) -> [ListItem] {
        addRecentItemsCapturedRecentItemData = recentItemData
        addRecentItemsCapturedListParam = list
        return addRecentItemsStubReturn ?? []
    }

    var updateCategoryOnAllItemsCapturedIdParam: String?
    var updateCategoryOnAllItemsCapturedNewCategoryParam: Category?
    
    func updateCategoryOnAllItems(
        id categoryId: String,
        to newCategory: Category
    ) {
        updateCategoryOnAllItemsCapturedIdParam = categoryId
        updateCategoryOnAllItemsCapturedNewCategoryParam = newCategory
    }
    
    var updateCategoryOnAllItemsMERGECapturedIdParam: String?
    var updateCategoryOnAllItemsMERGECapturedNewCategoryParam: Category?
    var updateCategoryOnAllItemsMERGEStubCompletion: Error?

    func updateCategoryOnAllItemsMERGE(
        categoryName: String,
        to newCategory: Category,
        completion: @escaping (Error?) -> Void
    ) {
        updateCategoryOnAllItemsMERGECapturedIdParam = categoryName
        updateCategoryOnAllItemsMERGECapturedNewCategoryParam = newCategory
        completion(updateCategoryOnAllItemsMERGEStubCompletion)
    }
    
    var removeCategoryFromAllItemsCapturedIdParam: String?
    
    func removeCategoryFromAllItems(
        id: String
    ) {
        removeCategoryFromAllItemsCapturedIdParam = id
    }

    var mergeLocalDataToRealmCalled = false
    var mergeLocalDataToRealmStubReturn: [String]?

    func mergeLocalDataToRealm() -> [String] {
        mergeLocalDataToRealmCalled = true
        return mergeLocalDataToRealmStubReturn ?? []
    }
}
