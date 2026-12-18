import Foundation

protocol DynamicLinkServiceProtocol {
    var notificationCenter: MavenNotificationCenterProtocol { get set }
    var sendListService: MavenSendListServiceProtocol { get set }
    var networkManager: MavenNetworkManagerProtocol { get set }

    func getLinkForContext(
        _ context: DyanmicLinkContext,
        object: Any?,
        completion: @escaping (URL?, Error?) -> Void
    )
    func handleLink(_ url: URL)
}

enum DynamicLinkServiceError: Error {
    case invalidURL
    case invalidObject
    case networkNotConnectedError
}

enum DyanmicLinkContext {
    case sendList
}

class DynamicLinkService: DynamicLinkServiceProtocol, MavenLoggerProtocol {
    // MARK: - Public Properties

    var notificationCenter: MavenNotificationCenterProtocol = MavenNotificationCenter()

    var sendListService: MavenSendListServiceProtocol = MavenSendListService()

    var networkManager: MavenNetworkManagerProtocol = MavenNetworkManager.shared

    // MARK: - Public Methods

    func getLinkForContext(
        _ context: DyanmicLinkContext,
        object: Any?,
        completion: @escaping (URL?, Error?) -> Void
    ) {
        guard networkManager.isNetworkConnected else {
            let error = DynamicLinkServiceError.networkNotConnectedError
            completion(nil, error)
            log(.error, message: error.toString, error: error)
            return
        }

        if FeatureFlags.useFakeDynamicLinks {
            let str = "https://preview.page.link/listmaven.page.link/1ejMeQYSfKSmPMjD8"
            let url = URL(string: str)
            completion(url, nil)
            return
        }

        switch context {
        case .sendList:
            getLinkForSendListContext(object: object) { completion($0, $1) }
        }
    }

    func handleLink(_ url: URL) {
        guard
            let components = NSURLComponents(url: url, resolvingAgainstBaseURL: false),
            let params = components.queryItems
        else {
            let error = DynamicLinkServiceError.invalidURL
            notificationCenter.post(name: .dynamicLinkParsingError, object: error)
            log(.error, message: error.toString, error: error)
            return
        }

        sendListService.handleQueryItems(params)
    }

    // MARK: - Private Methods

    private func getLinkForSendListContext(
        object: Any?,
        completion: @escaping (URL?, Error?) -> Void
    ) {
        guard let list = object as? List else {
            let error = DynamicLinkServiceError.invalidObject
            log(.error, message: error.toString, error: error)
            completion(nil, error)
            return
        }

        sendListService.getLinkForList(list) { completion($0, $1) }
        MavenMixpanel.shared?.trackEvent(
            event: .sendListLinkCreated,
            data: list.uuid)
    }
}
