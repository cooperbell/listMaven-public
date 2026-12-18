import Foundation
@testable import listMaven

class FakeUserManagementService: UserManagementServiceProtocol {
    var storageContext: StorageContext = .local
    
    var userRealmService: UserRealmServiceProtocol?
    
    var stubHasUploadedLocalData: Bool?

    var hasUploadedLocalData: Bool {
        stubHasUploadedLocalData ?? false
    }
    
    var localStorageService: UserLocalStorageServiceProtocol = FakeUserLocalStorageService()
    
    var mavenUserDefaults: MavenUserDefaultsProtocol = FakeMavenUserDefaults()
    
    var userId: String?
    
    var delegate: UserManagementServiceDelegate?
    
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
    
    var getUserProfileDataCalled = false
    var getUserProfileDataStubReturn: (userName: String?, email: String?)?

    func getUserProfileData() -> (userName: String?, email: String?) {
        getUserProfileDataCalled = true
        return getUserProfileDataStubReturn ?? (userName: nil, email: nil)
    }
    
    var updateUserNameCapturedNameParam: String?
    var updateUserNameStubReturn: Error?

    func updateUserName(_ name: String) -> Error? {
        updateUserNameCapturedNameParam = name
        return updateUserNameStubReturn
    }

    var getDefaultListItemSortStyleCalled = false
    var getDefaultListItemSortStyleStubReturn: List.ItemSortStyle?

    func getDefaultListItemSortStyle() -> List.ItemSortStyle {
        getDefaultListItemSortStyleCalled = true
        return getDefaultListItemSortStyleStubReturn ?? .dateCreated
    }
    
    var updateDefaultListItemSortStyleCapturedSortStyle: List.ItemSortStyle?
    var updateDefaultListItemSortStyleStubReturn: Error?

    func updateDefaultListItemSortStyle(_ sortStyle: List.ItemSortStyle) -> Error? {
        updateDefaultListItemSortStyleCapturedSortStyle = sortStyle
        return updateDefaultListItemSortStyleStubReturn
    }
    
    var getDefaultCategorySortStyleCalled = false
    var getDefaultCategorySortStyleStubReturn: List.CategorySortStyle?

    func getDefaultCategorySortStyle() -> List.CategorySortStyle {
        getDefaultCategorySortStyleCalled = true
        return getDefaultCategorySortStyleStubReturn ?? .aToz
    }
    
    var updateDefaultCategorySortStyleCapturedSortStyle: List.CategorySortStyle?
    var updateDefaultCategorySortStyleStubReturn: Error?

    func updateDefaultCategorySortStyle(_ sortStyle: List.CategorySortStyle) -> Error? {
        updateDefaultCategorySortStyleCapturedSortStyle = sortStyle
        return updateDefaultCategorySortStyleStubReturn
    }
}
