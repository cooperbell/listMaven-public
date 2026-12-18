import Foundation
import UIKit

protocol ChooseAuthTypeTableViewCellViewModelProtocol {
    var imageName: ImageName? { get }
    var titleText: String { get }
    var titleTextColor: UIColor? { get }
    var backgroundViewColor: UIColor { get }
    var backgroundViewColorHighlighted: UIColor { get }
}

class ChooseAuthTypeTableViewCellViewModel: ChooseAuthTypeTableViewCellViewModelProtocol {
    // MARK: - Init

    init(authOptionData: AuthOptionData) {
        self.authOptionData = authOptionData
    }

    // MARK: - Private properties

    let authOptionData: AuthOptionData

    // MARK: - Public Properties

    var imageName: ImageName? { authOptionData.imageName }

    var titleText: String { authOptionData.title }

    var titleTextColor: UIColor? { authOptionData.titleColor }

    var backgroundViewColor: UIColor { authOptionData.backgroundColor }

    var backgroundViewColorHighlighted: UIColor {
        authOptionData.backgroundColorHighlighted
    }
}
