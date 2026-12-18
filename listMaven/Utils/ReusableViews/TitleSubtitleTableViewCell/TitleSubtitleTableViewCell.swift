import UIKit

class TitleSubtitleTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var separatorView: UIView!
    @IBOutlet weak var cellBackgroundViewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var cellBackgroundViewBottomConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Private properties

    private let maxVerticalConstraint: CGFloat = 6

    private let minVerticalConstraint: CGFloat = 0

    // MARK: - Public properties

    var viewModel: TitleSubtitleTableViewCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Private methods

    private func setupSubviews() {
        setupBackgroundView()
        setupLabels()
        setupSeparatorView()
    }

    private func setupLabels() {
        setupTitleLabel()
        setupSubtitleLabel()
    }

    private func setupBackgroundView() {
        stylizeCellBackgroundView()

        if let maskedCorners = viewModel?.maskedCorners {
            cellBackgroundView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
            switch maskedCorners {
            case .top:
                cellBackgroundView.maskCorners(.top)
                cellBackgroundViewTopConstraint.constant = maxVerticalConstraint
                cellBackgroundViewBottomConstraint.constant = minVerticalConstraint
            case .bottom:
                cellBackgroundView.maskCorners(.bottom)
                cellBackgroundViewTopConstraint.constant = minVerticalConstraint
                cellBackgroundViewBottomConstraint.constant = maxVerticalConstraint
            case .all, .left, .right:
                cellBackgroundView.maskCorners(.all)
                cellBackgroundViewTopConstraint.constant = maxVerticalConstraint
                cellBackgroundViewBottomConstraint.constant = maxVerticalConstraint
            }
        } else {
            cellBackgroundView.layer.maskedCorners = []
            cellBackgroundViewBottomConstraint.constant = minVerticalConstraint
            cellBackgroundViewTopConstraint.constant = minVerticalConstraint
        }
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
        titleLabel.font = MavenFonts.latoMedium.withSize(15)
    }

    private func setupSubtitleLabel() {
        subtitleLabel.text = viewModel?.subtitleText
        subtitleLabel.textColor = colors.get(.labelSecondary)
        subtitleLabel.font = MavenFonts.latoMedium.withSize(15)
    }

    private func setupSeparatorView() {
        separatorView.backgroundColor = colors.get(.separator)
        separatorView.isHidden = !(viewModel?.showBottomSeparator ?? true)
    }

    private func stylizeCellBackgroundView() {
        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
    }
}
