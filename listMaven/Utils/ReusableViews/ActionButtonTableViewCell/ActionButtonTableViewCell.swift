import UIKit
import NVActivityIndicatorView

class ActionButtonTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var actionButton: MavenButton!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var leadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var trailingConstraint: NSLayoutConstraint!
    @IBOutlet weak var centerYConstraint: NSLayoutConstraint!

    // MARK: - Lifecylce methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var viewModel: ActionButtonTableViewCellViewModelProtocol? {
        didSet {
            setCellUI()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Public methods

    func setEnabledState(
        _ isEnabled: Bool,
        animate: Bool = true
    ) {
        actionButton.isEnabled = isEnabled
        let block: () -> Void = {
            self.toggleButtonPropertiesForEnabledState(isEnabled)
        }

        animate ?
            UIView.animate(
                withDuration: MavenConstants.animationDuration,
                animations: block) :
            block()
    }

    // MARK: - Private methods

    private func setCellUI() {
        setupButton()
        setupSubtitleLabel()
    }

    private func setupButton() {
        setupActionButtonTitle()
        actionButton.applyCornerRadius(viewModel?.cornerRadius ?? 0)
        setupButtonHighlightChangeAnimation()
        setupHorizontalConstraints()
        setupCenterYOffset()

        let isEnabled = viewModel?.initialEnabled ?? true
        toggleButtonPropertiesForEnabledState(isEnabled)
    }

    private func setupActionButtonTitle() {
        if let attributedTitle = viewModel?.attributedTitle {
            actionButton.setAttributedTitle(attributedTitle, for: .normal)
        } else {
            actionButton.setTitle(viewModel?.titleText, for: .normal)
            actionButton.setTitleColor(viewModel?.titleTextColor, for: .normal)
        }
    }

    private func setupSubtitleLabel() {
        subtitleLabel.text = viewModel?.subtitleText
    }

    private func setupButtonHighlightChangeAnimation() {
        guard
            viewModel?.attachHighlightChangeCallback ?? false,
            let defaultColor = viewModel?.backgroundColor,
            let highlightColor = viewModel?.highlightColor
        else {
            return
        }

        actionButton.attachDefaultHighlightChangeAnimation(
            highlightShape: .fill,
            highlightColor: highlightColor,
            defaultColor: defaultColor)
    }

    private func setupHorizontalConstraints() {
        leadingConstraint.constant = viewModel?.horizontalConstraintConstant ?? 30
        trailingConstraint.constant = viewModel?.horizontalConstraintConstant ?? 30
    }

    private func setupCenterYOffset() {
        centerYConstraint.constant = viewModel?.centerYOffset ?? 0
    }

    // MARK: - Private methods

    private func toggleButtonPropertiesForEnabledState(_ isEnabled: Bool) {
        actionButton.isUserInteractionEnabled = isEnabled
        actionButton.backgroundColor = isEnabled ?
            viewModel?.backgroundColor :
            colors.get(.disabled)

        if isEnabled {
            actionButton.applyShadowProperties(for: .actionButton, theme: theme.theme)
        } else {
            actionButton.removeShadow()
        }
    }

    // MARK: - Callbacks

    @IBAction func actionButtonTapped(_ sender: Any) {
        viewModel?.buttonTapped()
    }
}
