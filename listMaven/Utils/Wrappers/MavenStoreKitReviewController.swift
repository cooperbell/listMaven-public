import Foundation
import StoreKit

protocol MavenStoreKitReviewControllerProtocol {
    func requestReview()
}

class MavenStoreKitReviewController: MavenStoreKitReviewControllerProtocol {
    func requestReview() {
        SKStoreReviewController.requestReview()
        MavenMixpanel.shared?.trackEvent(event: .reviewRequested)
    }
}
