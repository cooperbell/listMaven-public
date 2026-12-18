import UIKit

class AppInfoTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var versionLabel: UILabel!
    @IBOutlet weak var companyNameLabel: UILabel!
    @IBOutlet weak var logoImageView: UIImageView!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var viewModel: AppInfoTableViewCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup Methods

    private func setupSubviews() {
        setupLogoImageView()
        setupVersionLabel()
        setupCompanyNameLabel()
    }

    private func setupLogoImageView() {
        guard let imageName = viewModel?.logoImageName else {
            return
        }

        let image = mavenImage.get(imageName)
        logoImageView.image = image
    }

    private func setupVersionLabel() {
        versionLabel.text = viewModel?.versionText
        versionLabel.textColor = colors.get(.labelSecondary)
    }

    private func setupCompanyNameLabel() {
        companyNameLabel.text = viewModel?.companyNameText
        companyNameLabel.textColor = colors.get(.labelSecondary)
    }
}
