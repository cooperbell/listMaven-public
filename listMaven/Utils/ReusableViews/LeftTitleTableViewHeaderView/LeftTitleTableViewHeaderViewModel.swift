import UIKit

protocol LeftTitleTableViewHeaderViewModelProtocol {
    var titleText: String { get set }
    var titleFontSize: CGFloat { get set }
    var backgroundColor: UIColor { get set }
    var showBottomSeparatorView: Bool { get set }
}

class LeftTitleTableViewHeaderViewModel: LeftTitleTableViewHeaderViewModelProtocol {
    // MARK: - Init

    init(
        title: String,
        titleFontSize: CGFloat = 18,
        backgroundColor: UIColor = .backgroundPrimaryLight,
        showBottomSeparatorView: Bool = false
    ) {
        titleText = title
        self.titleFontSize = titleFontSize
        self.backgroundColor = backgroundColor
        self.showBottomSeparatorView = showBottomSeparatorView
    }

    // MARK: - Public properties

    var titleText: String

    var titleFontSize: CGFloat

    var backgroundColor: UIColor

    var showBottomSeparatorView: Bool
}
