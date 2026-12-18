import Foundation
import UIKit

class TrackedTableViewController: UITableViewController {
    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        MavenMixpanel.shared?.trackPageView(self)
    }
}
