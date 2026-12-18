import Foundation

@testable import listMaven

class FakeUserRealmService: UserRealmServiceProtocol {
    var userId: String?
    
    var realmService: RealmServiceProtocol?
    
    var delegate: UserRealmServiceDelegate?
    
    var firstName: String?
    
    var email: String?

    var defaultListSortStyle: List.ItemSortStyle?
    
    var defaultCategorySortStyle: List.CategorySortStyle?

    var saveAddedListIdCapturedListIdParam: String?

    func saveAddedListId(_ listId: String) {
        saveAddedListIdCapturedListIdParam = listId
    }
    
    var removeListIdCapturedListIdParam: String?

    func removeListId(_ listId: String) {
        removeListIdCapturedListIdParam = listId
    }
    
    var getListsOrderCalled = false
    var getListsOrderStubReturn: [String]?
    
    func getListsOrder() -> [String] {
        getListsOrderCalled = true
        return getListsOrderStubReturn ?? []
    }
    
    var updateListOrderCapturedListOrderParam: [String]?
    
    func updateListOrder(_ listOrder: [String]) {
        updateListOrderCapturedListOrderParam = listOrder
    }
    
    var updateNameCapturedNameParam: String?
    var updateNameStubReturn: Error?

    func updateName(_ name: String?) -> Error? {
        updateNameCapturedNameParam = name
        return updateNameStubReturn
    }

    var updateDefaultListItemSortStyleCapturedSortStyle: List.ItemSortStyle?
    var updateDefaultListItemSortStyleStubReturn: Error?

    func updateDefaultListItemSortStyle(_ sortStyle: List.ItemSortStyle) -> Error? {
        updateDefaultListItemSortStyleCapturedSortStyle = sortStyle
        return updateDefaultListItemSortStyleStubReturn
    }
    
    var updateDefaultCategorySortStyleCapturedSortStyle: List.CategorySortStyle?
    var updateDefaultCategorySortStyleStubReturn: Error?

    func updateDefaultCategorySortStyle(_ sortStyle: List.CategorySortStyle) -> Error? {
        updateDefaultCategorySortStyleCapturedSortStyle = sortStyle
        return updateDefaultCategorySortStyleStubReturn
    }
}
