@testable import listMaven

class FakeLocalAddedItemDataStorageService: LocalAddedItemDataStorageServiceProtocol {
    var fileManagerService: FileManagerServiceProtocol = FakeFileManagerService.shared

    var getAddedItemDataCalled = false
    var getAddedItemDataStubReturn: [AddedItemData]?
    
    func getAddedItemData() -> [AddedItemData] {
        getAddedItemDataCalled = true
        return getAddedItemDataStubReturn ?? []
    }
    
    var saveAddedItemDataCapturedAddedItemDataParam: [AddedItemData]?
    var saveAddedItemDataStubReturn: Error?
    
    func saveAddedItemData(_ addedItemData: [AddedItemData]) -> Error? {
        saveAddedItemDataCapturedAddedItemDataParam = addedItemData
        return saveAddedItemDataStubReturn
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
