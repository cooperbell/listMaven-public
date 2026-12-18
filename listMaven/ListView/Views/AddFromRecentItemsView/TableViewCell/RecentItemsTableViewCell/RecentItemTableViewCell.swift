import UIKit

class RecentItemTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var separatorView: UIView!
    @IBOutlet weak var radioButtonBorderView: UIView!
    @IBOutlet weak var radioButtonFillerView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var removeButton: MavenButton!
    @IBOutlet weak var cellBackgroundViewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var cellBackgroundViewBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var radioButtonFillerViewWdithConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        radioButtonFillerView.applyMaxCornerRadius()
    }

    // MARK: - Private properties

    private let maxVerticalConstraint: CGFloat = 6

    private let minVerticalConstraint: CGFloat = 0

    // MARK: - Public properties

    var viewModel: RecentItemTableViewCellViewModelProtocol? {
        didSet {
            stylizeSubviews()
            setCellUI()
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Private functions

    private func stylizeSubviews() {
        stylizeCellBackgroundView()
        stylizeRadioButtonBorderView()
        stylizeRadioButtonFillerView()
        stylizeSeparatorView()
    }

    private func setCellUI() {
        setupBackgroundView()
        setupTitleLabel()
        setupRemoveButton()
        setSeparatorVisibility()
        setupRadioButtonViewForFillState()
    }

    private func stylizeCellBackgroundView() {
        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
    }

    private func stylizeRadioButtonBorderView() {
        radioButtonBorderView.backgroundColor = .clear
        radioButtonBorderView.layer.borderWidth = 2
        radioButtonBorderView.applyBorderColor(colors.get(.labelSecondary))
        radioButtonBorderView.applyMaxCornerRadius()
    }

    private func stylizeRadioButtonFillerView() {
        radioButtonFillerView.backgroundColor = colors.get(.labelPrimary)
    }

    private func stylizeSeparatorView() {
        separatorView.backgroundColor = colors.get(.separator)
    }

    private func setupBackgroundView() {
        guard let maskedCorners = viewModel?.maskedCorners else {
            cellBackgroundView.maskCorners(nil)
            cellBackgroundViewBottomConstraint.constant = 0
            cellBackgroundViewTopConstraint.constant = 0
            return
        }

        cellBackgroundView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        cellBackgroundView.maskCorners(maskedCorners)
        var topConstraint: CGFloat
        var bottomConstraint: CGFloat

        switch maskedCorners {
        case .top:
            topConstraint = maxVerticalConstraint
            bottomConstraint = minVerticalConstraint
        case .bottom:
            topConstraint = minVerticalConstraint
            bottomConstraint = maxVerticalConstraint
        case .all, .left, .right:
            topConstraint = maxVerticalConstraint
            bottomConstraint = maxVerticalConstraint
        }

        cellBackgroundViewTopConstraint.constant = topConstraint
        cellBackgroundViewBottomConstraint.constant = bottomConstraint
    }

    private func setupTitleLabel() {
        titleLabel.attributedText = viewModel?.titleText
    }

    private func setupRemoveButton() {
        removeButton.setImage(mavenImage.get(.close), for: .normal)
        removeButton.setImage(mavenImage.get(.closeHighlighted), for: .highlighted)
    }

    private func setSeparatorVisibility() {
        separatorView.isHidden = viewModel?.hideSeparator ?? false
    }

    private func setupRadioButtonViewForFillState() {
        let fill = viewModel?.fillRadioButton ?? false
        radioButtonFillerViewWdithConstraint.constant = fill ? 7 : 0

        let borderColor: UIColor = fill ? colors.get(.labelPrimary) : colors.get(.labelSecondary)
        radioButtonBorderView.applyBorderColor(borderColor)
    }

    // MARK: - Callbacks

    @IBAction func removeButtonTapped(_ sender: Any) {
        viewModel?.removeButtonTapped()
    }
}
