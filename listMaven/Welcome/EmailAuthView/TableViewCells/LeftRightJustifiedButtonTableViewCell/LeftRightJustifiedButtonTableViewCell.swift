import UIKit

class LeftRightJustifiedButtonTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var leftButton: MavenButton!
    @IBOutlet weak var rightButton: MavenButton!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var viewModel: LeftRightJustifiedButtonViewCellViewModelProtocol? {
        didSet {
            setCellUI()
        }
    }

    // MARK: - Setup methods

    private func setCellUI() {
        setupLeftButton()
        setupRightButton()
    }

    private func setupLeftButton() {
        leftButton.setAttributedTitle(viewModel?.leftButtonTitleText, for: .normal)
    }

    private func setupRightButton() {
        rightButton.setAttributedTitle(viewModel?.rightButtonTitleText, for: .normal)
    }

    // MARK: - Callbacks

    @IBAction func leftButtonTapped(_ sender: Any) {
        viewModel?.buttonTapped(.left)
    }

    @IBAction func rightButtonTapped(_ sender: Any) {
        viewModel?.buttonTapped(.right)
    }
}
