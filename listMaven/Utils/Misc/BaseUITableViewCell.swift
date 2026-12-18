import Foundation
import UIKit

class BaseUITableViewCell: UITableViewCell {
    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var mavenImage: MavenImageProtocol = MavenImage()
}
