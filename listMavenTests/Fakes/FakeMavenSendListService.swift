import Foundation

@testable import listMaven

class FakeMavenSendListService: MavenSendListServiceProtocol {
    var getLinkForListCapturedListParam: List?
    var getLinkForListStubCompletion: (URL?, Error?)?
    
    func getLinkForList(
        _ list: List,
        completion: @escaping (URL?, Error?) -> Void
    ) {
        getLinkForListCapturedListParam = list
        completion(
            getLinkForListStubCompletion?.0,
            getLinkForListStubCompletion?.1)
    }
    
    var handleQueryItemsCapturedURLQueryItems: [URLQueryItem]?

    func handleQueryItems(_ urlQueryItems: [URLQueryItem]) {
        handleQueryItemsCapturedURLQueryItems = urlQueryItems
    }
}
