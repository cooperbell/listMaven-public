@testable import listMaven

class FakeLocalListStorageService: LocalListStorageServiceProtocol {
    var fileManagerService: FileManagerServiceProtocol = FakeFileManagerService.shared
    
    var getListsCalled = false
    var getListsStubReturn: ([List]?, Error?)?

    func getLists() -> (lists: [List]?, error: Error?) {
        getListsCalled = true
        return ( getListsStubReturn?.0, getListsStubReturn?.1)
    }
    
    var saveListCapturedListParam: List?
    var saveListCapturedIgnoreItemsParam: Bool?
    var saveListStubReturn: (List?, Error?)?

    func saveList(
        _ list: List,
        ignoreItems: Bool
    ) -> (list: List?, error: Error?) {
        saveListCapturedListParam = list
        saveListCapturedIgnoreItemsParam = ignoreItems
        return (
            saveListStubReturn?.0,
            saveListStubReturn?.1)
    }
    
    var removeListCapturedIdParam: String?
    var removeListStubReturn: Error?

    func removeList(id listId: String) -> Error? {
        removeListCapturedIdParam = listId
        return removeListStubReturn
    }
    
    // TODO: move to local user storage service spec
    var getListsOrderCalled = false
    var getListsOrderStubReturn: (listOrder: [String]?, error: Error?)?

    func getListsOrder() -> (listOrder: [String]?, error: Error?) {
        getListsOrderCalled = true
        return (
            getListsOrderStubReturn?.0,
            getListsOrderStubReturn?.1)
    }
    
    // TODO: move to local user storage service spec
    var updateListsOrderCapturedOrderParam: [String]?
    var updateListsOrderStubReturn: Error?

    func updateListsOrder(_ order: [String]) -> Error? {
        updateListsOrderCapturedOrderParam = order
        return updateListsOrderStubReturn
    }
    
    var saveListItemCapturedListItemParam: ListItem?
    var saveListItemCapturedListIdParam: String?
    var saveListItemStubReturn: Error?

    func saveListItem(
        _ listItem: ListItem,
        onListWithId listId: String
    ) -> Error? {
        saveListItemCapturedListItemParam = listItem
        saveListItemCapturedListIdParam = listId
        return saveListItemStubReturn
    }
    
    var removeListItemCapturedListItemIdParam: String?
    var removeListItemCapturedListIdParam: String?
    var removeListItemStubReturn: Error?

    func removeListItem(
        id listItemId: String,
        fromListWithId listId: String
    ) -> Error? {
        removeListItemCapturedListItemIdParam = listItemId
        removeListItemCapturedListIdParam = listId
        return removeListItemStubReturn
    }
    
    var moveListItemToNewListCapturedListItemParam: ListItem?
    var moveListItemToNewListCapturedSrcListId: String?
    var moveListItemToNewListCapturedDestListId: String?
    var moveListItemToNewListStubReturn: Error?

    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String
    ) -> Error? {
        moveListItemToNewListCapturedListItemParam = listItem
        moveListItemToNewListCapturedSrcListId = srcListId
        moveListItemToNewListCapturedDestListId = destListId
        return moveListItemToNewListStubReturn
    }
    
    var updateCategoryOnAllItemsCapturedCategoryIdParam: String?
    var updateCategoryOnAllItemsCapturedNewCategoryParam: Category?

    func updateCategoryOnAllItems(
        id categoryId: String,
        to newCategory: Category?
    ) {
        updateCategoryOnAllItemsCapturedCategoryIdParam = categoryId
        updateCategoryOnAllItemsCapturedNewCategoryParam = newCategory
    }
    
    var updateCategoryOnAllItemsMERGECapturedCategoryNameParam: String?
    var updateCategoryOnAllItemsMERGECapturedNewCategoryParam: Category?
    var updateCategoryOnAllItemsMERGEStubCompletion: Error?
    
    func updateCategoryOnAllItemsMERGE(
        categoryName: String,
        to newCategory: Category,
        completion: @escaping (Error?) -> Void
    ) {
        updateCategoryOnAllItemsMERGECapturedCategoryNameParam = categoryName
        updateCategoryOnAllItemsMERGECapturedNewCategoryParam = newCategory
        completion(updateCategoryOnAllItemsMERGEStubCompletion)
    }

    func updateQuantityTypeOnAllItems(uuid: String, to newType: listMaven.QuantityType) {}
}
