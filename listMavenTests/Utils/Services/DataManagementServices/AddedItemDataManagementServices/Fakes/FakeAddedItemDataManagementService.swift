@testable import listMaven

class FakeAddedItemDataManagementService: AddedItemDataManagementServiceProtocol {
    var localDataExists: Bool {
        false
    }
    
    func mergeLocalDataToRealm() { }
    
    var recentItemDataService: RecentItemDataServiceProtocol = FakeRecentItemDataService()
    
    var stubRecentItemCount: Int?

    var recentItemCount: Int {
        stubRecentItemCount ?? 0
    }
    
    var storageContext: StorageContext = .local
    
    var realmService: AddedItemDataRealmServiceProtocol?

    var localStorageService: LocalAddedItemDataStorageServiceProtocol = FakeLocalAddedItemDataStorageService()
    
    var getAddedItemDataCalled = false
    var getAddedItemDataStubReturn: [AddedItemData]?
    
    func getAddedItemData() -> [AddedItemData] {
        getAddedItemDataCalled = true
        return getAddedItemDataStubReturn ?? []
    }
    
    var getItemNamesForRootSubstringCapturedQueryParam: String?
    var getItemNamesForRootSubstringStubCompletion: [String]?
    
    func getItemNamesForRootSubstring(
        _ query: String,
        completion: @escaping ([String]) -> Void
    ) {
        getItemNamesForRootSubstringCapturedQueryParam = query
        completion(getItemNamesForRootSubstringStubCompletion ?? [])
    }
    
    var recordAddedItemDataCapturedListItem: ListItem?
    var recordAddedItemDataStubReturn: Error?
    
    func recordAddedItemData(
        _ listItem: ListItem
    ) -> Error? {
        recordAddedItemDataCapturedListItem = listItem
        return recordAddedItemDataStubReturn
    }
    
    var removeAddedItemDataCapturedNameParam: String?
    var removeAddedItemDataStubReturn: Error?

    func removeAddedItemData(name: String) -> Error? {
        removeAddedItemDataCapturedNameParam = name
        return removeAddedItemDataStubReturn
    }
    
    var removeAllAddedItemDataCalled = false
    var removeAllAddedItemDataStubReturn: Error?
    
    func removeAllAddedItemData() -> Error? {
        removeAllAddedItemDataCalled = true
        return removeAllAddedItemDataStubReturn
    }
    
    var getRecentItemsCapturedQueryParam: String?
    var getRecentItemsStubReturn: [RecentItemData]?
    
    func getRecentItems(query: String?) -> [RecentItemData] {
        getRecentItemsCapturedQueryParam = query
        return getRecentItemsStubReturn ?? []
    }
}

class FakeRecentItemDataService: RecentItemDataServiceProtocol {
    var getRecentItemsCapturedQueryParam: String?
    var getRecentItemsCapturedAddedItemData: [AddedItemData]?
    var getRecentItemsStubReturn: [RecentItemData]?

    func getRecentItems(
        _ query: String?,
        addedItemData: [AddedItemData]
    ) -> [RecentItemData] {
        getRecentItemsCapturedQueryParam = query
        getRecentItemsCapturedAddedItemData = addedItemData
        return getRecentItemsStubReturn ?? []
    }
    
    var getRecentItemCountCapturedAddedItemData: [AddedItemData]?
    var getRecentItemCountStubReturn: Int?

    func getRecentItemCount(
        _ addedItemData: [AddedItemData]
    ) -> Int {
        getRecentItemCountCapturedAddedItemData = addedItemData
        return getRecentItemCountStubReturn ?? 0
    }
}
