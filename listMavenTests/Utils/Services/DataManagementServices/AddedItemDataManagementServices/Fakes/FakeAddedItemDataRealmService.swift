@testable import listMaven

class FakeAddedItemDataRealmService: AddedItemDataRealmServiceProtocol {
    var realmService: RealmServiceProtocol?
    
    var delegate: AddedItemDataRealmServiceDelegate?
    
    var getAddedItemDataCalled = false
    var getAddedItemDataStubReturn: [AddedItemData]?

    func getAddedItemData() -> [AddedItemData] {
        getAddedItemDataCalled = true
        return getAddedItemDataStubReturn ?? []
    }
    
    var saveAddedItemDataCapturedAddedItemDataParam: AddedItemData?
    var saveAddedItemDataStubReturn: Error?
    
    func saveAddedItemData(_ addedItemData: AddedItemData) -> Error? {
        saveAddedItemDataCapturedAddedItemDataParam = addedItemData
        return saveAddedItemDataStubReturn
    }
    
    var updateAddedItemDataCapturedAddedItemDataParam: AddedItemData?
    var updateAddedItemDataStubReturn: Error?

    func updateAddedItemData(_ addedItemData: AddedItemData) -> Error? {
        updateAddedItemDataCapturedAddedItemDataParam = addedItemData
        return updateAddedItemDataStubReturn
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
}
