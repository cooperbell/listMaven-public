import Foundation
import UIKit

protocol CenterTitleTableViewCellViewModelProtocol {
    var titleText: String? { get set }
    var titleFont: UIFont? { get set }
    var titleTextColor: MavenColor { get set }
    var attributedTitle: NSAttributedString? { get set }
    var yOffset: CGFloat? { get set }
    var horizontalConstraints: CGFloat? { get set }
    var selectionStyle: UITableViewCell.SelectionStyle { get set }
}

class CenterTitleTableViewCellViewModel: CenterTitleTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        title: String? = nil,
        font: UIFont? = nil,
        titleTextColor: MavenColor = .labelPrimary,
        attributedTitle: NSAttributedString? = nil,
        yOffset: CGFloat? = nil,
        horizontalConstraints: CGFloat? = nil,
        selectionStyle: UITableViewCell.SelectionStyle = .none
    ) {
        titleText = title
        titleFont = font
        self.titleTextColor = titleTextColor
        self.attributedTitle = attributedTitle
        self.yOffset = yOffset
        self.horizontalConstraints = horizontalConstraints
        self.selectionStyle = selectionStyle
    }

    // MARK: - Puclic properties

    var titleText: String?

    var titleFont: UIFont?

    var titleTextColor: MavenColor

    var attributedTitle: NSAttributedString?

    var yOffset: CGFloat?

    var horizontalConstraints: CGFloat?

    var selectionStyle: UITableViewCell.SelectionStyle
}
