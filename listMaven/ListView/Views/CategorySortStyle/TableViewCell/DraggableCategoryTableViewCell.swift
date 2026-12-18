import UIKit

class DraggableCategoryTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var handleImageView: UIImageView!
    @IBOutlet weak var categoryImageView: UIImageView!
    
    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public properties

    var viewModel: DraggableCategoryTableViewCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Private functions

    private func setupSubviews() {
        setupTitleLabel()
        setupCategoryImageView()
        setupHandleImageView()
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.title.localizedCapitalized
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    private func setupCategoryImageView() {
        guard let imageName = viewModel?.categoryImageName else {
            return
        }

        categoryImageView.image = mavenImage.get(imageName)
    }

    private func setupHandleImageView() {
        handleImageView.image = mavenImage.get(.handle)
    }
}
