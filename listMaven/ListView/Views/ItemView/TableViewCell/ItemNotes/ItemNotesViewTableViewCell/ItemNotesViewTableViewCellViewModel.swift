import Foundation
import UIKit

protocol ItemNotesViewTableViewCellViewModelProtocol {
    var labelText: String { get set }
    var supportingImage: UIImage? { get }
}

class ItemNotesViewTableViewCellViewModel: ItemNotesViewTableViewCellViewModelProtocol {
    // MARK: - Init

    init(note: String) {
        self.labelText = note
    }

    // MARK: - Public Properties

    var labelText: String

    var supportingImage: UIImage? {
        mavenImage.get(.notesPrimary)
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared
}
