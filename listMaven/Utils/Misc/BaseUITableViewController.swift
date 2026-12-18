import Foundation
import UIKit

class BaseUITableViewController: TrackedTableViewController {
    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    override var preferredStatusBarStyle: UIStatusBarStyle {
        theme.isLight ? .darkContent : .lightContent
    }
}
