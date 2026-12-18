import UIKit

@testable import listMaven

@objc(TestingAppDelegate)
class TestingAppDelegate: UIResponder, UIApplicationDelegate {
    override init() {
        print("using TestingAppDelegate")
        // fake out maven mixpanel here?
    }
    var window: UIWindow?
}

//class FakeMavenMixpanel: MavenMixpanel {
//    override func trackEvent(event: MavenMixpanel.Event, data: Any? = nil) {}
//    override func trackPageView(_ vc: UIViewController) { }
//}
