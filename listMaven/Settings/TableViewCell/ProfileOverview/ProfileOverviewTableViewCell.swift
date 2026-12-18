import UIKit

class ProfileOverviewTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var contentBackgroundView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var separatorView: UIView!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public properties

    var viewModel: ProfileOverviewTableViewCellViewModelProtocol? {
        didSet {
            stylizeSubviews()
            setup()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Private methods

    private func stylizeSubviews() {
        stylizeCellBackgroundView()
        separatorView.backgroundColor = colors.get(.separator)
    }

    private func setup() {
        titleLabel.attributedText = viewModel?.titleText
    }

    private func stylizeCellBackgroundView() {
        contentBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        contentBackgroundView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        contentBackgroundView.maskCorners(.top)
        contentBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
    }
}
