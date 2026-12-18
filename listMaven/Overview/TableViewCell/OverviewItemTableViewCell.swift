import UIKit

class OverviewItemTableViewCell: BaseUITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var uiImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var viewModel: OverviewItemTableViewCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    // MARK: - Private Methods

    private func setupSubviews() {
        setupImageView()
        setupTitleLabel()
        setupSubtitleLabel()
    }

    private func setupImageView() {
        guard let imageName = viewModel?.imageName else {
            return
        }

        uiImageView.image = mavenImage.get(imageName)
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.title
        titleLabel.textColor = colors.get(.labelPrimary)
        titleLabel.font = MavenFonts.latoSemiBold.withSize(17)
    }

    private func setupSubtitleLabel() {
        subtitleLabel.text = viewModel?.subtitle
        subtitleLabel.textColor = colors.get(.labelSecondary)
        subtitleLabel.font = MavenFonts.latoSemiBold.withSize(15)
    }
}
