import Foundation

protocol MavenSendListServiceProtocol {
    func getLinkForList(
        _ list: List,
        completion: @escaping (URL?, Error?) -> Void
    )

    func handleQueryItems(_ urlQueryItems: [URLQueryItem])
}

enum MavenSendListServiceError: Error {
    case missingParams
    case badParams
    case expired
}

class MavenSendListService: MavenSendListServiceProtocol, MavenLoggerProtocol {
    // MARK: - Private properties

    private let weekExpiryThreshold = 1

    // MARK: - Public properties

    var sendListLinkConstructor: SendListLinkConstructorProtocol = SendListLinkConstructor()

    var notificationCenter: MavenNotificationCenterProtocol = MavenNotificationCenter()

    // MARK: - Public methods

    func getLinkForList(
        _ list: List,
        completion: @escaping (URL?, Error?) -> Void
    ) {
        sendListLinkConstructor.buildLinkForList(list) { url, error in
            completion(url, error)
        }
    }

    func handleQueryItems(_ urlQueryItems: [URLQueryItem]) {
        guard
            let listDataParam = urlQueryItems.first(ofKey: .listData)?.value,
            let sendDateParam = urlQueryItems.first(ofKey: .sendDate)?.value
        else {
            let error = MavenSendListServiceError.missingParams
            notificationCenter.post(name: .receivedListDataError, object: error)
            log(.error, message: error.toString, error: error)
            return
        }

        guard
            let list = sendListLinkConstructor.deserializeListFromStr(listDataParam),
            let sendDate = sendListLinkConstructor.deserializeDateFromStr(sendDateParam)
        else {
            let error = MavenSendListServiceError.badParams
            notificationCenter.post(name: .receivedListDataError, object: error)
            log(.error, message: error.toString, error: error)
            return
        }

        guard !sendDate.isLongerThan(weeks: weekExpiryThreshold) else {
            let error = MavenSendListServiceError.expired
            notificationCenter.post(name: .receivedListDataError, object: error)
            log(.error, message: error.toString, error: error)
            return
        }

        notificationCenter.post(name: .recievedListData, object: list)
    }
}
