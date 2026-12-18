import Foundation

@testable import listMaven

class FakeListRealmService: ListRealmServiceProtocol {
    var realmServices: [(listId: String, realmService: RealmServiceProtocol?)]?
    
    var delegate: ListRealmServiceDelegate?
    
    var getListsCalled = false
    var getListsStubReturn: [List]?
    
    func getLists() -> [List] {
        getListsCalled = true
        return getListsStubReturn  ?? []
    }
    
    var getRealmListsCalled = false
    var getRealmListsStubReturn: [ListRLM]?
    
    func getRealmLists() -> [ListRLM] {
        getRealmListsCalled = true
        return getRealmListsStubReturn ?? []
    }
    
    var addListCapturedListParam: List?
    var addListStubReturn: List?

    func addList(_ list: List) -> List? {
        addListCapturedListParam = list
        return addListStubReturn
    }
    
    var updateListCapturedListParam: List?
    var updateListStubReturn: Error?

    func updateList(_ list: List) -> Error? {
        updateListCapturedListParam = list
        return updateListStubReturn
    }
    
    var removeListCapturedListParam: List?
    var removeListStubReturn: Error?

    func removeList(_ list: List) -> Error? {
        removeListCapturedListParam = list
        return removeListStubReturn
    }
    
    var addListItemCapturedListItemParam: ListItem?
    var addListItemCapturedListParam: List?
    var addListItemStubReturn: Error?

    func addListItem(
        _ listItem: ListItem,
        toList list: List
    ) -> Error? {
        addListItemCapturedListItemParam = listItem
        addListItemCapturedListParam = list
        return addListItemStubReturn
    }
    
    var updateListItemCapturedListItemParam: ListItem?
    var updateListItemCapturedListParam: List?
    var updateListItemStubReturn: Error?

    func updateListItem(
        _ listItem: ListItem,
        onList list: List
    ) -> Error? {
        updateListItemCapturedListItemParam = listItem
        updateListItemCapturedListParam = list
        return updateListItemStubReturn
    }
    
    var removeListItemCapturedListItemParam: ListItem?
    var removeListItemCapturedListParam: List?
    var removeListItemStubReturn: Error?

    func removeListItem(
        _ listItem: ListItem,
        fromList list: List
    ) -> Error? {
        removeListItemCapturedListItemParam = listItem
        removeListItemCapturedListParam = list
        return removeListItemStubReturn
    }
    
    var moveListItemToNewListCapturedListItemParam: ListItem?
    var moveListItemToNewListCapturedSrcListIdParam: String?
    var moveListItemToNewListCapturedDestListIdParam: String?
    var moveListItemToNewListStubReturn: Error?

    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String
    ) -> Error? {
        moveListItemToNewListCapturedListItemParam = listItem
        moveListItemToNewListCapturedSrcListIdParam = srcListId
        moveListItemToNewListCapturedDestListIdParam = destListId
        return moveListItemToNewListStubReturn
    }
    
    var updateCategoryOnAllItemsCapturedCategoryIdParam: String?
    var updateCategoryOnAllItemsCapturedNewCategoryParam: listMaven.Category?

    func updateCategoryOnAllItems(
        id categoryId: String,
        to newCategory: listMaven.Category
    ) {
        updateCategoryOnAllItemsCapturedCategoryIdParam = categoryId
        updateCategoryOnAllItemsCapturedNewCategoryParam = newCategory
    }
    
    var removeCategoryFromAllItemsCapturedCategoryIdParam: String?

    func removeCategoryFromAllItems(id categoryId: String) {
        removeCategoryFromAllItemsCapturedCategoryIdParam = categoryId
    }

    func updateQuantityTypeOnAllItems(id quantityTypeId: String, to newType: listMaven.QuantityType) {}
}
