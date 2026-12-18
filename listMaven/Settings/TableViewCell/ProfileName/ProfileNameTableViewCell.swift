import UIKit

class ProfileNameTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var bottomSeparatorView: UIView!
    @IBOutlet weak var cellBackgroundViewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var cellBackgroundViewBottomConstraint: NSLayoutConstraint!

    // MARK: - Public Properties

    var viewModel: ProfileNameTableViewCellViewModelProtocol? {
        didSet {
            stylizeView()
            setCellUI()
        }
    }

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Private functions

    private func stylizeView() {
        bottomSeparatorView.backgroundColor = colors.get(.separator)
        stylizeCellBackgroundView()
    }

    private func setCellUI() {
        setupCorners()
        setupNameLabel()
        setupNameTextfield()
    }

    private func stylizeCellBackgroundView() {
        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        cellBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
    }

    private func setupNameLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    private func setupNameTextfield() {
        nameTextField.delegate = self
        nameTextField.placeholder = viewModel?.textFieldPlaceholder
        nameTextField.text = viewModel?.nameTextfieldText
        nameTextField.textColor = colors.get(.labelPrimary)
        nameTextField.tintColor = colors.get(.green)
    }

    private func setupCorners() {
        bottomSeparatorView.isHidden = true
        if let maskedCorners = viewModel?.maskedCorners {
            cellBackgroundView.maskCorners(maskedCorners)
            if maskedCorners == .top {
                cellBackgroundViewBottomConstraint.constant = 0
                bottomSeparatorView.isHidden = false
            } else if maskedCorners == .bottom {
                cellBackgroundViewTopConstraint.constant = 0
            }
        } else {
            cellBackgroundView.layer.maskedCorners = []
            cellBackgroundViewBottomConstraint.constant = 0
            cellBackgroundViewTopConstraint.constant = 0
        }
    }
}

// MARK: - UITextFieldDelegate

extension ProfileNameTableViewCell: UITextFieldDelegate {
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        viewModel?.textfieldDidEndEditing(withText: textField.text)
        return true
    }

    func textField(
        _ textField: UITextField,
        shouldChangeCharactersIn range: NSRange,
        replacementString string: String
    ) -> Bool {
        guard
            textField == nameTextField,
            let oldString = textField.text
        else {
            return true
        }

        let newStart = oldString.index(oldString.startIndex, offsetBy: range.location)
        let newEnd = oldString.index(oldString.startIndex, offsetBy: range.location + range.length)
        let newString = oldString.replacingCharacters(in: newStart..<newEnd, with: string)
        textField.text = newString.replacingOccurrences(of: " ", with: "\u{00a0}")

        return false
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
