import Foundation
import UIKit

protocol BigButtonTableViewCellViewModelProtocol {
    var buttonTitleText: String { get set }
    var buttonTitleTextColor: UIColor { get set }
    var buttonBackgroundColor: UIColor { get set }
    var centerYOffset: CGFloat? { get set }
    var subtitleText: String? { get set }
    var subtitleFont: UIFont? { get set }
}

class BigButtonTableViewCellViewModel: BigButtonTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        buttonTitle: String,
        buttonTitleColor: UIColor = .white,
        buttonBackgroundColor: UIColor = .mavenGreen,
        centerYOffset: CGFloat? = nil,
        subtitle: String? = nil,
        subtitleFont: UIFont? = nil
    ) {
        buttonTitleText = buttonTitle
        buttonTitleTextColor = buttonTitleColor
        self.buttonBackgroundColor = buttonBackgroundColor
        self.centerYOffset = centerYOffset
        subtitleText = subtitle
        self.subtitleFont = subtitleFont
    }

    // MARK: - Public Properties

    var buttonTitleText: String

    var buttonTitleTextColor: UIColor

    var buttonBackgroundColor: UIColor

    var centerYOffset: CGFloat?

    var subtitleText: String?

    var subtitleFont: UIFont?
}
