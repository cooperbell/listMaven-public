import UIKit

class TitleCheckmarkTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var titleImageView: UIImageView!
    @IBOutlet weak var checkmarkImageView: UIImageView!
    @IBOutlet weak var separatorView: UIView!
    @IBOutlet weak var titleImageViewWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var titleLabelLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var checkmarkImageViewWidthConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle methods

    override func setSelected(
        _ selected: Bool,
        animated: Bool
    ) {
        super.setSelected(selected, animated: animated)
        contentView.backgroundColor = selected ? colors.get(.highlightedPrimary) : .clear
    }

    // MARK: - Public properties

    var viewModel: TitleCheckmarkTableViewCellViewModelProtocol? {
        didSet {
            stylizeView()
            setCellUI()
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Private functions

    private func stylizeView() {
        contentView.backgroundColor = .clear
        stylizeSeparatorView()
    }

    private func setCellUI() {
        setupTitleLabel()
        setupTitleImageView()
        setupCheckmarkImageView()
        setSeparatorVisibility()
    }

    private func stylizeSeparatorView() {
        separatorView.backgroundColor = colors.get(.listViewSeparator)
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.font = MavenFonts.latoMedium.withSize(17)
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    private func setupTitleImageView() {
        guard let imageName = viewModel?.titleImageName else {
            titleImageView.isHidden = true
            titleImageViewWidthConstraint.constant = 0
            titleLabelLeadingConstraint.constant = 0
            return
        }

        titleImageView.isHidden = false
        titleImageViewWidthConstraint.constant = 30
        titleLabelLeadingConstraint.constant = 15
        titleImageView.image = mavenImage.get(imageName)
    }

    private func setupCheckmarkImageView() {
        guard let imageName = viewModel?.checkmarkImageName else {
            checkmarkImageView.isHidden = true
            checkmarkImageViewWidthConstraint.constant = 0
            return
        }

        checkmarkImageView.isHidden = false
        checkmarkImageViewWidthConstraint.constant = 17
        checkmarkImageView.image = mavenImage.get(imageName)
    }

    private func setSeparatorVisibility() {
        separatorView.isHidden = viewModel?.hideSeparator ?? false
    }
}
