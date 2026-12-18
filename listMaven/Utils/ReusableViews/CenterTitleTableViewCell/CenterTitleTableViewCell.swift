import UIKit

class CenterTitleTableViewCell: BaseUITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var titleLabelCenterYConstraint: NSLayoutConstraint!
    @IBOutlet weak var titleLabelLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var titleLabelTrailingConstraint: NSLayoutConstraint!

    // MARK: - Public properties

    var viewModel: CenterTitleTableViewCellViewModelProtocol? {
        didSet {
            setup()
        }
    }

    // MARK: - Setup methods

    private func setup() {
        selectionStyle = viewModel?.selectionStyle ?? .none
        setupTitleLabel()
    }

    private func setupTitleLabel() {
        if let attrStr = viewModel?.attributedTitle {
            titleLabel.attributedText = attrStr
        } else {
            titleLabel.text = viewModel?.titleText
            titleLabel.font = viewModel?.titleFont
            if let titleTextColor = viewModel?.titleTextColor {
                titleLabel.textColor = colors.get(titleTextColor)
            }
        }

        if let yOffset = viewModel?.yOffset {
            titleLabelCenterYConstraint.constant = yOffset
        }

        if let hConstraint = viewModel?.horizontalConstraints {
            titleLabelLeadingConstraint.constant = hConstraint
            titleLabelTrailingConstraint.constant = hConstraint
        }
    }

    // MARK: - Public Methods

    func updateTitle(_ titleText: String?) {
        titleLabel.text = titleText
    }
}
