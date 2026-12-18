import UIKit

class InlineTableViewHeaderCell: BaseUITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var supportingButton: UIButton!
    @IBOutlet weak var titleLabelLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var supportingButtonTrailingConstraint: NSLayoutConstraint!
    
    // MARK: - Lifecyle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public properties

    var viewModel: InlineTableViewHeaderCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    // MARK: - Setup Methods

    private func setupSubviews() {
        setupTitleLabel()
        setupSupportingButton()
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelSecondary)
        titleLabel.font = MavenFonts.latoSemiBold.withSize(14)

        if let leadingConstraint = viewModel?.titleLabelLeadingConstraint {
            titleLabelLeadingConstraint.constant = leadingConstraint
        }
    }

    private func setupSupportingButton() {
        guard let imageName = viewModel?.supportingButtonImageName else {
            supportingButton.isHidden = true
            return
        }

        let image = mavenImage.get(imageName)
        supportingButton.isHidden = false
        supportingButton.setImage(image, for: .normal)
    }

    // MARK: - Callbacks

    @IBAction func supportingButtonTapped(_ sender: Any) {
        viewModel?.supportingButtonTapped()
    }
}
