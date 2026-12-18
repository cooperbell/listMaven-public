import UIKit

class LeftJustifiedTextTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var supportingButton: UIButton!
    @IBOutlet weak var separatorView: UIView!
    @IBOutlet weak var backgroundViewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var backgroundViewBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var backgroundViewLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var backgroundViewTrailingConstraint: NSLayoutConstraint!
    @IBOutlet weak var titleLabelLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var titleLabelCenterYConstraint: NSLayoutConstraint!
    @IBOutlet weak var supportingButtonTrailingConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Private properties

    private let maxVerticalConstraint: CGFloat = 6

    private let minVerticalConstraint: CGFloat = 0

    // MARK: - Public Properties

    var viewModel: LeftJustifiedTextTableViewCellViewModelProtocol? {
        didSet {
            stylizeView()
            setCellUI()
        }
    }

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Private methods

    private func stylizeView() {
        contentView.backgroundColor = .clear
        stylizeSupportingButton()
        stylizeSeparatorView()
    }

    private func setCellUI() {
        setupBackgroundView()
        setupTitleLabel()
        setupSupportingButton()
        setSeparatorVisibility()
    }

    private func stylizeSupportingButton() {
        supportingButton.titleLabel?.font = MavenFonts.latoSemiBold.withSize(17)
        supportingButton.setTitleColor(colors.get(.green), for: .normal)
        supportingButton.setTitleColor(colors.get(.greenHighlighted), for: .highlighted)
    }

    private func stylizeSeparatorView() {
        separatorView.backgroundColor = colors.get(.separator)
    }

    private func setupBackgroundView() {
        stylizeCellBackgroundView()
        if let horizConstraint = viewModel?.horizConstraint {
            backgroundViewLeadingConstraint.constant = horizConstraint
            backgroundViewTrailingConstraint.constant = horizConstraint
        }

        guard let maskedCorners = viewModel?.maskedCorners else {
            cellBackgroundView.maskCorners(nil)
            backgroundViewBottomConstraint.constant = 0
            backgroundViewTopConstraint.constant = 0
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

        backgroundViewTopConstraint.constant = topConstraint
        backgroundViewBottomConstraint.constant = bottomConstraint
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
        titleLabel.font = viewModel?.font
        titleLabel.numberOfLines = 0

        if let leadingOffset = viewModel?.titleLeadingOffset {
            titleLabelLeadingConstraint.constant = leadingOffset
        }

        if let centerYOffset = viewModel?.centerYOffset {
            titleLabelCenterYConstraint.constant = centerYOffset
        }
    }

    private func setupSupportingButton() {
        guard let title = viewModel?.supportingButtonTitle else {
            supportingButton.isHidden = true
            return
        }

        supportingButton.isHidden = false
        supportingButton.setTitle(title, for: .normal)

        if let offset = viewModel?.supportingButtonTrailingOffset {
            supportingButtonTrailingConstraint.constant = offset
        }
    }

    private func setSeparatorVisibility() {
        separatorView.isHidden = viewModel?.hideSeparator ?? false
    }

    private func stylizeCellBackgroundView() {
        guard viewModel?.showBackgroundView ?? true else {
            cellBackgroundView.backgroundColor = .clear
            return
        }

        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        cellBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
    }

    // MARK: - Callbacks

    @IBAction func supportingButtonTapped(_ sender: Any) {
        viewModel?.supportingButtonTapped()
    }
}
