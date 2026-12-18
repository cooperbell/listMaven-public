import Foundation
import StoreKit

class MavenReviewRequesterService {
    // MARK: - Singleton

    static var sharedInstance: MavenReviewRequesterService?

    // MARK: - Public properties

    var notificationCenter: MavenNotificationCenterProtocol

    var userDefaults: MavenUserDefaultsProtocol = MavenUserDefaults()

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    var storeKitReviewController: MavenStoreKitReviewControllerProtocol = MavenStoreKitReviewController()

    var appSessionService: AppSessionServiceProtocol = AppSessionService.shared

    // MARK: - Private properties

    var appSessionCountThreshold = 25
    var itemAddCountThreshold = 5
    var dateWeeksThreshold = 8

    // MARK: - Init

    class func configure() {
        #if DEBUG
        #else
        sharedInstance = MavenReviewRequesterService()
        #endif
    }

    init(
        notificationCenter: MavenNotificationCenterProtocol = MavenNotificationCenter()
    ) {
        self.notificationCenter = notificationCenter
        self.notificationCenter.addObserver(
            self,
            selector: #selector(itemAdded(_:)),
            name: .itemAdded,
            object: nil)
    }

    // MARK: - Callbacks

    @objc func itemAdded(_ notif: NSNotification) {
        recordItemAdd()
        checkIfReviewRequestNeeded()
    }

    // MARK: - Private methods

    private func recordItemAdd() {
        if let itemAddCount = userDefaults.getObject(forKey: .itemAddCount) as? Int {
            userDefaults.setObject(itemAddCount + 1, forKey: .itemAddCount)
        } else {
            userDefaults.setObject(1, forKey: .itemAddCount)
        }
    }

    private func checkIfReviewRequestNeeded() {
        guard
            let itemAddCount = userDefaults.getObject(forKey: .itemAddCount) as? Int,
            appSessionService.totalAppSessions > appSessionCountThreshold,
            itemAddCount > itemAddCountThreshold
        else {
            return
        }

        guard
            let dateOfLastReviewRequest = userDefaults.getObject(forKey: .dateOfLastReviewRequest) as? Date
        else {
            storeKitReviewController.requestReview()
            userDefaults.setObject(
                mavenUtils.getCurrentDate(),
                forKey: .dateOfLastReviewRequest)
            return
        }

        if dateOfLastReviewRequest.isLongerThan(weeks: dateWeeksThreshold) {
            storeKitReviewController.requestReview()
            userDefaults.setObject(
                mavenUtils.getCurrentDate(),
                forKey: .dateOfLastReviewRequest)
        }
    }
}
