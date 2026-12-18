import UIKit

class CredentialFieldTableViewCell: BaseUITableViewCell {
    // MARK: - IBOutlet

    @IBOutlet weak var credentialTextfield: UITextField!
    @IBOutlet weak var textfieldSupportingButton: UIButton!
    @IBOutlet weak var supportingTextLabel: UILabel!
    @IBOutlet weak var underlineView: UIView!
    @IBOutlet weak var supportingButtonWidthConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        stylizeView()
        selectionStyle = .none
    }

    // MARK: - Public properties

    var viewModel: CredentialFieldTableViewCellViewModelProtocol? {
        didSet {
            viewModel?.viewControllerDelegate = self
            setCellUI()
        }
    }

    // MARK: - Private methods

    private func setCellUI() {
        setupTextfield()
        setupSupportingButton()
        setupSupportingTextLabel()
    }

    private func stylizeView() {
        underlineView.backgroundColor = colors.get(.labelSecondary)
        underlineView.applyCornerRadius(underlineView.frame.height / 2)
    }

    private func setupTextfield() {
        credentialTextfield.text = nil
        credentialTextfield.textColor = colors.get(.labelPrimary)
        credentialTextfield.attributedPlaceholder = viewModel?.textfieldPlaceholderText
        credentialTextfield.autocapitalizationType = .none
        credentialTextfield.autocorrectionType = .no
        credentialTextfield.isSecureTextEntry = viewModel?.isTextfieldSecureTextEntry ?? false
        credentialTextfield.returnKeyType = .done
        credentialTextfield.addTarget(
            self,
            action: #selector(textFieldDidChange),
            for: .editingChanged)

        if let textContextType = viewModel?.textContextType {
            credentialTextfield.textContentType = textContextType
        }
    }

    private func setupSupportingButton() {
        textfieldSupportingButton.isHidden = viewModel?.hideSupportingButton ?? true

        if textfieldSupportingButton.isHidden {
            supportingButtonWidthConstraint.constant = 0
        } else {
            supportingButtonWidthConstraint.constant = 44
            if let imageName = viewModel?.supportingButtonImageName {
                let image = mavenImage.get(imageName)
                textfieldSupportingButton.setImage(image, for: .normal)
            }
        }
    }

    private func setupSupportingTextLabel() {
        supportingTextLabel.text = viewModel?.supportingText
        supportingTextLabel.textColor = colors.get(.labelSecondary)
        supportingTextLabel.font = MavenFonts.latoMediumItalic.withSize(12)
    }

    // MARK: - Callbacks

    @objc func textFieldDidChange(_ sender: UITextField) {
        viewModel?.textfieldUpdatedText(sender.text)
    }

    @IBAction func supportingButtonTapped(_ sender: Any) {
        viewModel?.supportingButtonSelected()
    }
}

// MARK: - CredentialFieldTableViewCellViewModelViewControllerDelegate

extension CredentialFieldTableViewCell: CredentialFieldTableViewCellViewModelViewControllerDelegate {
    func credentialFieldTableViewCellViewModelRefreshButtonImage(
        _ credentialFieldTableViewCellViewModel: CredentialFieldTableViewCellViewModelProtocol
    ) {
        if let imageName = viewModel?.supportingButtonImageName {
            let image = mavenImage.get(imageName)
            textfieldSupportingButton.setImage(image, for: .normal)
        }
    }

    func credentialFieldTableViewCellViewModelRefreshTextfieldSecureEntry(
        _ credentialFieldTableViewCellViewModel: CredentialFieldTableViewCellViewModelProtocol
    ) {
        credentialTextfield.isSecureTextEntry = viewModel?.isTextfieldSecureTextEntry ?? false
    }
}
