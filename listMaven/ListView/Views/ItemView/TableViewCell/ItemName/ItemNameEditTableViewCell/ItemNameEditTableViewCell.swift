import UIKit

class ItemNameEditTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var closeButton: MavenButton!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public properties

    var viewModel: ItemNameEditTableViewCellViewModelProtocol? {
        didSet {
            viewModel?.viewControllerDelegate = self
            setupSubviews()
        }
    }

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup Methods

    private func setupSubviews() {
        setupTextfield()
        setupCloseButton()
    }

    private func setupTextfield() {
        textField.delegate = self
        textField.text = viewModel?.textFieldText
        textField.textColor = colors.get(.labelPrimary)
        textField.font = MavenFonts.latoSemiBold.withSize(20)
        textField.returnKeyType = .done
        textField.autocapitalizationType = .sentences
        textField.attributedPlaceholder = viewModel?.textfieldPlaceholder

        textField.tintColor = colors.get(.green)
        textField.addTarget(
            self,
            action: #selector(textFieldDidChange),
            for: .editingChanged)
    }

    private func setupCloseButton() {
        closeButton.setImage(ImageName.close, for: .normal)
        closeButton.setImage(ImageName.closeHighlighted, for: .highlighted)
    }

    // MARK: - Callbacks

    @objc func textFieldDidChange(_ sender: UITextField) {
        guard let text = sender.text else {
            return
        }

        viewModel?.textfieldTextUpdated(text)
    }

    @IBAction func closeButtonTapped(_ sender: Any) {
        viewModel?.closeButtonTapped()
    }
}

// MARK: - ItemNameTableViewCellViewModeViewControllerDelegate

extension ItemNameEditTableViewCell: ItemNameEditTableViewCellViewModeViewControllerDelegate {
    func itemNameEditTableViewCellViewModelUpdateTextfield(
        _ itemNameTableViewCellViewModel: ItemNameEditTableViewCellViewModelProtocol,
        text: String?
    ) {
        textField.text = text
    }

    func itemNameEditTableViewCellViewModelMakeFirstResponder(
        _ itemNameTableViewCellViewModel: ItemNameEditTableViewCellViewModelProtocol
    ) {
        textField.becomeFirstResponder()
    }
}

// MARK: - UITextFieldDelegate

extension ItemNameEditTableViewCell: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }

    func textField(
        _ textField: UITextField,
        shouldChangeCharactersIn range: NSRange,
        replacementString string: String
    ) -> Bool {
        guard let text = textField.text else {
            return true
        }

        return viewModel?.shouldReplaceTextInTextfield(
            text,
            range: range,
            replacementText: string) ?? true
    }
}
