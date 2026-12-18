import UIKit

class TitleSwitchTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var toggle: UISwitch!
    @IBOutlet weak var cellBackgroundViewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var cellBackgroundViewBottomConstraint: NSLayoutConstraint!

    // MARK: - Private properties

    private let maxVerticalConstraint: CGFloat = 6

    private let minVerticalConstraint: CGFloat = 0

    // MARK: - Public Properties

    var viewModel: TitleSwitchTableViewCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Lifecyle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Setup Methods

    private func setupSubviews() {
        setupBackgroundView()
        setupTitleLabel()
        setupToggle()
    }

    private func setupBackgroundView() {
        stylizeCellBackgroundView()

        guard let maskedCorners = viewModel?.maskedCorners else {
            cellBackgroundView.layer.maskedCorners = []
            cellBackgroundViewBottomConstraint.constant = minVerticalConstraint
            cellBackgroundViewTopConstraint.constant = minVerticalConstraint
            return
        }

        cellBackgroundView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        cellBackgroundView.maskCorners(maskedCorners)
        
        switch maskedCorners {
        case .top:
            cellBackgroundViewTopConstraint.constant = maxVerticalConstraint
            cellBackgroundViewBottomConstraint.constant = minVerticalConstraint
        case .bottom:
            cellBackgroundViewTopConstraint.constant = minVerticalConstraint
            cellBackgroundViewBottomConstraint.constant = maxVerticalConstraint
        case .all, .left, .right:
            cellBackgroundViewTopConstraint.constant = maxVerticalConstraint
            cellBackgroundViewBottomConstraint.constant = maxVerticalConstraint
        }
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
        titleLabel.font = MavenFonts.latoMedium.withSize(15)
    }

    private func setupToggle() {
        toggle.onTintColor = colors.get(.green)
        toggle.isOn = viewModel?.toggleInitialValue ?? true
        toggle.addTarget(self, action: #selector(toggleValueChanged), for: .valueChanged)
    }

    private func stylizeCellBackgroundView() {
        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
    }

    // MARK: - Callbacks

    @objc func toggleValueChanged(_ sender: Any) {
        viewModel?.toggleValueChanged(toggle.isOn)
    }
}
