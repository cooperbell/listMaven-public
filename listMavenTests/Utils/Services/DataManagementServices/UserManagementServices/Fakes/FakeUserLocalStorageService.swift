import Foundation

@testable import listMaven

class FakeUserLocalStorageService: UserLocalStorageServiceProtocol {
    var delegate: UserLocalStorageServiceDelegate?
    
    var getListsOrderCalled = false
    var getListsOrderStubReturn: (listOrder: [String]?, error: Error?)?

    func getListsOrder() -> (listOrder: [String]?, error: Error?) {
        getListsOrderCalled = true
        return getListsOrderStubReturn ?? (nil, nil)
    }
    
    var updateListsOrderCapturedOrderParam: [String]?
    var updateListsOrderStubReturn: Error?

    func updateListsOrder(_ order: [String]) -> Error? {
        updateListsOrderCapturedOrderParam = order
        return updateListsOrderStubReturn
    }
}
