import Foundation
import UIKit

class TrackedViewController: UIViewController {
    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        MavenMixpanel.shared?.trackPageView(self)
    }
}
