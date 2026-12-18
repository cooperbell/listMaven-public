import UIKit

class ItemNotesViewTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var supportingImageView: UIImageView!
    @IBOutlet weak var label: UILabel!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var viewModel: ItemNotesViewTableViewCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup Methods

    private func setupSubviews() {
        setupSupportingImageView()
        setupLabel()
    }

    private func setupSupportingImageView() {
        supportingImageView.image = viewModel?.supportingImage
    }

    private func setupLabel() {
        label.text = viewModel?.labelText
        label.textColor = colors.get(.labelPrimary)
        label.font = MavenFonts.latoMedium.withSize(17)
    }
}
