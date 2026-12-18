import Foundation
import UIKit

protocol MavenNotificationCenterProtocol {
    func addObserver(
        _ observer: Any,
        selector: Selector,
        name: MavenNotificationName,
        object: Any?
    )

    func addObserver(
        _ observer: Any,
        selector: Selector,
        name: MavenNSNotificationName,
        object: Any?
    )

    func removeObserver(
        _ observer: Any,
        name: MavenNSNotificationName,
        object: Any?
    )

    func post(
        name: MavenNotificationName,
        object: Any?
    )
}

enum MavenNotificationName: String {
    case dynamicLinkParsingError
    case recievedListData
    case receivedListDataError
    case itemAdded
    case themeUpdated
}

enum MavenNSNotificationName {
    case keyboardWillShow
    case keyboardWillHide
    case appWillEnterForeground
    case custom(NSNotification.Name)

    var rawValue: NSNotification.Name {
        switch self {
        case .keyboardWillShow:
            return UIResponder.keyboardWillShowNotification
        case .keyboardWillHide:
            return UIResponder.keyboardWillHideNotification
        case .appWillEnterForeground:
            return UIApplication.willEnterForegroundNotification
        case let .custom(notificationName):
            return notificationName
        }
    }
}

class MavenNotificationCenter: MavenNotificationCenterProtocol {
    // MARK: - Private properties

    private var notificationCenter = NotificationCenter.default

    // MARK: - Public methods

    func addObserver(
        _ observer: Any,
        selector: Selector,
        name: MavenNotificationName,
        object: Any?
    ) {
        let notifName = name.rawValue
        notificationCenter.addObserver(
            observer,
            selector: selector,
            name: Notification.Name(notifName),
            object: object)
    }

    func addObserver(
        _ observer: Any,
        selector: Selector,
        name: MavenNSNotificationName,
        object: Any?
    ) {
        notificationCenter.addObserver(
            observer,
            selector: selector,
            name: name.rawValue,
            object: object)
    }

    func removeObserver(
        _ observer: Any,
        name: MavenNSNotificationName,
        object: Any?
    ) {
        NotificationCenter.default.removeObserver(
            observer,
            name: name.rawValue,
            object: object)
    }

    func post(
        name: MavenNotificationName,
        object: Any?
    ) {
        let notifName = name.rawValue
        notificationCenter.post(
            name: Notification.Name(notifName),
            object: object)
    }
}
