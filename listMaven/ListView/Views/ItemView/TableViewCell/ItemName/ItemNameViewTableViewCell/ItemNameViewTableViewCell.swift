import UIKit

class ItemNameViewTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var checkmarkButton: UIButton!
    @IBOutlet weak var itemNameLabel: UILabel!
    @IBOutlet weak var closeButton: MavenButton!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var viewModel: ItemNameViewTableViewCellViewModelProtocol? {
        didSet {
            viewModel?.viewControllerDelegate = self
            setupSubviews()
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    var impactFeedbackGenerator: MavenImpactFeedbackGeneratorProtocol = MavenImpactFeedBackGenerator()

    // MARK: - Setup Methods

    private func setupSubviews() {
        setupCheckmarkButton()
        setupItemNameLabel()
        setupCloseButton()
    }

    private func setupCheckmarkButton() {
        guard
            let imageName = viewModel?.checkmarkButtonImageName,
            let image = mavenImage.get(imageName)
        else {
            return
        }

        checkmarkButton.setImage(image, for: .normal)
    }

    private func setupItemNameLabel() {
        itemNameLabel.text = viewModel?.itemNameText
        itemNameLabel.textColor = colors.get(.labelPrimary)
        itemNameLabel.font = MavenFonts.latoSemiBold.withSize(20)
    }

    private func setupCloseButton() {
        closeButton.setImage(ImageName.close, for: .normal)
        closeButton.setImage(ImageName.closeHighlighted, for: .highlighted)
    }

    // MARK: - Callbacks

    @IBAction func checkmarkButtonTapped(_ sender: Any) {
        impactFeedbackGenerator.generate(style: .light)
        viewModel?.checkmarkButtonTapped()
    }

    @IBAction func closedButtonTapped(_ sender: Any) {
        viewModel?.closeButtonTapped()
    }
}

// MARK: - ItemNameViewTableViewCellViewModelViewControllerDelegate

extension ItemNameViewTableViewCell: ItemNameViewTableViewCellViewModelViewControllerDelegate {
    func itemNameViewTableViewCellViewModelReloadCheckmarkButton(
        _ itemNameViewTableViewCellViewModel: ItemNameViewTableViewCellViewModelProtocol
    ) {
        setupCheckmarkButton()
    }
}
