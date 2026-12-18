import UIKit

class RadioButtonOptionTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var radioButtonBorderView: UIView!
    @IBOutlet weak var radioButtonFillerView: UIView!
    @IBOutlet weak var optionNameLabel: UILabel!
    @IBOutlet weak var radioButtonFillerViewWdithConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        stylizeSubviews()
        selectionStyle = .none
    }

    // MARK: - Private properties

    private var radioButtonFillerViewWidth: CGFloat {
        guard let fill = viewModel?.fillRadioButton else {
            return 0
        }

        return fill ? 10 : 0
    }

    // MARK: - Public properties

    var viewModel: RadioButtonOptionTableViewCellViewModelProtocol? {
        didSet {
            setCellUI()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Private functions

    private func stylizeSubviews() {
        radioButtonBorderView.backgroundColor = .clear
        radioButtonBorderView.layer.borderWidth = 2
        radioButtonBorderView.applyMaxCornerRadius()

        radioButtonFillerView.applyMaxCornerRadius()
    }

    private func setCellUI() {
        setupOptionNameLabel()
        setupRadioButtonView()
    }

    private func setupOptionNameLabel() {
        optionNameLabel.text = viewModel?.optionTitle
        optionNameLabel.textColor = colors.get(.labelPrimary)
    }

    private func setupRadioButtonView() {
        radioButtonFillerViewWdithConstraint.constant = radioButtonFillerViewWidth
        radioButtonBorderView.layer.borderColor = colors.get(.labelPrimary).cgColor
        radioButtonFillerView.backgroundColor = colors.get(.labelPrimary)
    }
}
