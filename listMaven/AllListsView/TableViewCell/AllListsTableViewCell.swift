import UIKit

class AllListsTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var listNameLabel: UILabel!
    @IBOutlet weak var itemCountLabel: UILabel!
    @IBOutlet weak var itemsPreviewLabel: UILabel!
    @IBOutlet weak var backgroundViewBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var backgroundViewLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var backgroundViewTrailingConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Private properties

    private enum ConstraintConstant {
        case normal
        case shrunk

        var horizontal: CGFloat {
            switch self {
            case .normal:
                return 25
            case .shrunk:
                return 30
            }
        }

        var vertical: CGFloat {
            switch self {
            case .normal:
                return 5
            case .shrunk:
                return 10
            }
        }
    }

    // MARK: - Public properties

    var viewModel: AllListsTableViewCellViewModelProtocol? {
        didSet {
            stylizeView()
            setCellUI()
        }
    }

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Public methods

    func setupCellForSelectedState(
        completion: (() -> Void)? = nil
    ) {
        setViewConstraints(.shrunk)

        UIView.animate(
            withDuration: 0.075,
            animations: { self.layoutIfNeeded() },
            completion: { _ in
                self.setViewConstraints(.normal)
                completion?()
            })
    }

    func animateIn() {
        cellBackgroundView.alpha = 0
        UIView.animate(withDuration: MavenConstants.animationDuration * 2) {
            self.cellBackgroundView.alpha = 1
        }
    }

    // MARK: - Private methods

    private func stylizeView() {
        contentView.backgroundColor = .clear
        stylizeCellBackgroundView()
    }

    private func setCellUI() {
        setupLabels()
    }

    private func stylizeCellBackgroundView() {
        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyCornerRadius(15)
        cellBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
    }

    private func setupLabels() {
        setupTitleLabel()
        setupItemCountLabel()
        setupItemsPreviewLabel()
    }

    private func setupTitleLabel() {
        listNameLabel.text = viewModel?.listNameText
        listNameLabel.textColor = colors.get(.labelPrimary)
        listNameLabel.font = MavenFonts.latoSemiBold.withSize(22)
    }

    private func setupItemCountLabel() {
        itemCountLabel.text = viewModel?.itemCountText
        itemCountLabel.textColor = colors.get(.labelSecondary)
        itemCountLabel.font = MavenFonts.latoSemiBold.withSize(16)
        itemCountLabel.textAlignment = .right
    }

    private func setupItemsPreviewLabel() {
        itemsPreviewLabel.text = viewModel?.itemsPreviewText
        itemsPreviewLabel.textColor = colors.get(.labelSecondary)
        itemsPreviewLabel.font = MavenFonts.latoMedium.withSize(14)
    }

    private func setViewConstraints(_ constant: ConstraintConstant) {
        backgroundViewBottomConstraint.constant = constant.vertical
        backgroundViewLeadingConstraint.constant = constant.horizontal
        backgroundViewTrailingConstraint.constant = constant.horizontal
    }
}
