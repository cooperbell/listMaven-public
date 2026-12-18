import UIKit

class IconTitleTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public properties

    var viewModel: IconTitleTableViewCellViewModelProtocol? {
        didSet {
            setup()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup functions

    private func setup() {
        iconImageView.image = viewModel?.iconImage
        setupTitleLabel()
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
        titleLabel.textAlignment = .left
    }
}
