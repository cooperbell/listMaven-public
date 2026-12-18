import Foundation

@testable import listMaven

class FakeMavenStoreKitReviewController: MavenStoreKitReviewControllerProtocol {
    
    var requestReviewCalled = false
    
    func requestReview() {
        requestReviewCalled = true
    }
}
