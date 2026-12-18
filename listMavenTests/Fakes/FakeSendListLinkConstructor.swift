import Foundation

@testable import listMaven

class FakeSendListLinkConstructor: SendListLinkConstructorProtocol {
    var buildLinkForListCapturedListParam: List?
    var buildLinkForListStubCompletion: (URL?, Error?)?

    func buildLinkForList(_ list: List, completion: @escaping (URL?, Error?) -> Void) {
        buildLinkForListCapturedListParam = list
        completion(
            buildLinkForListStubCompletion?.0,
            buildLinkForListStubCompletion?.1)
    }
    
    var deserializeListFromStrCapturedListParam: String?
    var deserializeListFromStrStubReturn: List?
    
    func deserializeListFromStr(
        _ encryptedListStr: String
    ) -> List? {
        deserializeListFromStrCapturedListParam = encryptedListStr
        return deserializeListFromStrStubReturn
    }
    
    var deserializeDateFromStrCapturedDateStrParam: String?
    var deserializeDateFromStrStubReturn: Date?
    
    func deserializeDateFromStr(
        _ encryptedDateStr: String
    ) -> Date? {
        deserializeDateFromStrCapturedDateStrParam = encryptedDateStr
        return deserializeDateFromStrStubReturn
    }
}
