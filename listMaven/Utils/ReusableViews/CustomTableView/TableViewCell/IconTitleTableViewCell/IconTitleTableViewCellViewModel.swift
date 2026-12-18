import Foundation
import UIKit

protocol IconTitleTableViewCellViewModelProtocol {
    var iconImage: UIImage? { get set }
    var titleText: String { get set }
}

class IconTitleTableViewCellViewModel: IconTitleTableViewCellViewModelProtocol {
    // MARK: - Init

    init(icon: UIImage?, title: String) {
        iconImage = icon
        titleText = title
    }

    // MARK: - Public properties

    var iconImage: UIImage?

    var titleText: String
}
