import Foundation

@testable import listMaven

class FakeDynamicLinkService: DynamicLinkServiceProtocol {
    var notificationCenter: MavenNotificationCenterProtocol = FakeMavenNotificationCenter()
    
    var sendListService: MavenSendListServiceProtocol = FakeMavenSendListService()
    
    var networkManager: MavenNetworkManagerProtocol = FakeMavenNetworkManager()
    
    var getLinkForContextCapturedContext: DyanmicLinkContext?
    var getLinkForContextCapturedObject: Any?
    var getLinkForContextStubCompletion: (URL?, Error?)?
    
    func getLinkForContext(
        _ context: DyanmicLinkContext,
        object: Any?,
        completion: @escaping (URL?, Error?) -> Void
    ) {
        getLinkForContextCapturedContext = context
        getLinkForContextCapturedObject = object
        completion(getLinkForContextStubCompletion?.0, getLinkForContextStubCompletion?.1)
    }
    
    var handleLinkCapturedURL: URL?

    func handleLink(_ url: URL) {
        handleLinkCapturedURL = url
    }
}
