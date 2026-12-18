import UIKit

protocol BigButtonTableViewCellDelegate: AnyObject {
    func bigButtonTableViewCellButtonTapped(_ bigButtonTableViewCell: BigButtonTableViewCell)
}

class BigButtonTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var bigButton: MavenButton!
    @IBOutlet weak var bigButtonCenterYConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public properties

    var viewModel: BigButtonTableViewCellViewModelProtocol? {
        didSet {
            setCellUI()
        }
    }

    weak var delegate: BigButtonTableViewCellDelegate?

    // MARK: - Private functions

    private func setCellUI() {
        contentView.backgroundColor = .clear
        setupButton()
        setupSubtitle()
    }

    private func setupButton() {
        bigButton.backgroundColor = viewModel?.buttonBackgroundColor
        bigButton.setTitle(viewModel?.buttonTitleText, for: .normal)
        bigButton.setTitleColor(viewModel?.buttonTitleTextColor, for: .normal)
        bigButton.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        bigButton.attachDefaultHighlightChangeAnimation(
            highlightShape: .fill,
            highlightColor: .mavenGreenHighlighted,
            defaultColor: .mavenGreen)
        if let centerYOffset = viewModel?.centerYOffset {
            bigButtonCenterYConstraint.constant = centerYOffset
        }
    }

    private func setupSubtitle() {
        subtitleLabel.text = viewModel?.subtitleText
        subtitleLabel.font = viewModel?.subtitleFont
    }

    // MARK: - Callbacks

    @IBAction func bigButtonTapped(_ sender: Any) {
        delegate?.bigButtonTableViewCellButtonTapped(self)
    }

    @objc func bigButtonHighlightChanged(_ sender: MavenButton) {
        UIView.animate(withDuration: MavenConstants.animationDuration) {
            self.bigButton.backgroundColor = sender.isHighlighted ?
                .mavenGreenHighlighted :
                .mavenGreen
        }
    }
}
