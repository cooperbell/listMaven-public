import UIKit

class ChooseAuthTypeTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var contentBackgroundView: UIView!
    @IBOutlet weak var authTypeimageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    override func setHighlighted(
        _ highlighted: Bool,
        animated: Bool
    ) {
        super.setHighlighted(highlighted, animated: animated)
        let backgroundColor = highlighted ?
            viewModel?.backgroundViewColorHighlighted :
            viewModel?.backgroundViewColor

        contentBackgroundView.backgroundColor = backgroundColor
    }
    // MARK: - Private properties

    private var contentWidth: CGFloat = 200

    private var contentBackgroundViewHConstraints: CGFloat = 20

    // MARK: - Public Properties

    var viewModel: ChooseAuthTypeTableViewCellViewModelProtocol? {
        didSet {
            setCellUI()
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup methods

    private func setCellUI() {
        setupContentBackgroundView()
        setupImageView()
        setupTitleLabel()
    }

    private func setupContentBackgroundView() {
        contentBackgroundView.applyCornerRadius(15)
        contentBackgroundView.backgroundColor = viewModel?.backgroundViewColor
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = viewModel?.titleTextColor
    }

    private func setupImageView() {
        guard let imageName = viewModel?.imageName else {
            return
        }

        authTypeimageView.image = mavenImage.get(imageName)
    }
}
