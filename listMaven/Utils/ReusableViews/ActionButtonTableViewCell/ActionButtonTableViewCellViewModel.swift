import Foundation
import UIKit

protocol ActionButtonTableViewCellViewModelProtocol {
    var titleText: String? { get set }
    var attributedTitle: NSAttributedString? { get set }
    var titleTextColor: UIColor? { get set }
    var subtitleText: String? { get set }
    var backgroundColor: UIColor { get set }
    var cornerRadius: CGFloat { get set }
    var attachHighlightChangeCallback: Bool { get }
    var highlightColor: UIColor? { get set }
    var horizontalConstraintConstant: CGFloat { get set }
    var centerYOffset: CGFloat { get set }
    var initialEnabled: Bool { get set }
    var delegate: ActionButtonTableViewCellViewModelDelegate? { get set }

    func buttonTapped()
}

protocol ActionButtonTableViewCellViewModelDelegate: AnyObject {
    func actionButtonTableViewCellViewModelActionButtonTapped(
        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
        withTag tag: Int?
    )
}

class ActionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        title: String? = nil,
        attributedTitle: NSAttributedString? = nil,
        titleColor: UIColor? = .white,
        subtitleText: String? = nil,
        backgroundColor: UIColor = .mavenGreen,
        cornerRadius: CGFloat = 15,
        highlightColor: UIColor? = .mavenGreenHighlighted,
        horizontalConstraintConstant: CGFloat = 30,
        centerYOffset: CGFloat = 0,
        tag: Int? = nil,
        initialEnabled: Bool = true,
        delegate: ActionButtonTableViewCellViewModelDelegate? = nil
    ) {
        titleText = title
        self.attributedTitle = attributedTitle
        titleTextColor = titleColor
        self.subtitleText = subtitleText
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
        self.highlightColor = highlightColor
        self.horizontalConstraintConstant = horizontalConstraintConstant
        self.centerYOffset = centerYOffset
        self.tag = tag
        self.initialEnabled = initialEnabled
        self.delegate = delegate
    }

    // MARK: - Private properties

    private let tag: Int?

    // MARK: - Public properties

    var titleText: String?

    var attributedTitle: NSAttributedString?

    var titleTextColor: UIColor?

    var subtitleText: String?

    var backgroundColor: UIColor

    var cornerRadius: CGFloat

    var attachHighlightChangeCallback: Bool {
        highlightColor != nil
    }

    var highlightColor: UIColor?

    var horizontalConstraintConstant: CGFloat

    var centerYOffset: CGFloat

    var initialEnabled: Bool

    weak var delegate: ActionButtonTableViewCellViewModelDelegate?

    // MARK: - Public Methods

    func buttonTapped() {
        delegate?.actionButtonTableViewCellViewModelActionButtonTapped(self, withTag: tag)
    }
}
