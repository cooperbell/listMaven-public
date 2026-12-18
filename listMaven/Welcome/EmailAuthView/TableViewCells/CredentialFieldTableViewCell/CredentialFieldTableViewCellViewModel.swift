import Foundation
import UIKit

protocol CredentialFieldTableViewCellViewModelProtocol {
    var textfieldPlaceholderText: NSAttributedString { get }
    var textContextType: UITextContentType { get }
    var isTextfieldSecureTextEntry: Bool { get }
    var supportingText: String? { get }
    var hideSupportingButton: Bool { get }
    var supportingButtonImageName: ImageName? { get }
    var delegate: CredentialFieldTableViewCellViewModelDelegate? { get set }
    var viewControllerDelegate: CredentialFieldTableViewCellViewModelViewControllerDelegate? { get set }

    func textfieldUpdatedText(_ text: String?)
    func supportingButtonSelected()
}

protocol CredentialFieldTableViewCellViewModelDelegate: AnyObject {
    func credentialFieldTableViewCellViewModel(
        _ credentialFieldTableViewCellViewModel: CredentialFieldTableViewCellViewModelProtocol,
        textFieldUpdated text: String?,
        forType credentialType: CredentialFieldType
    )
}

protocol CredentialFieldTableViewCellViewModelViewControllerDelegate: AnyObject {
    func credentialFieldTableViewCellViewModelRefreshButtonImage(
        _ credentialFieldTableViewCellViewModel: CredentialFieldTableViewCellViewModelProtocol
    )

    func credentialFieldTableViewCellViewModelRefreshTextfieldSecureEntry(
        _ credentialFieldTableViewCellViewModel: CredentialFieldTableViewCellViewModelProtocol
    )
}

struct CredentialFieldData {
    var credentialType: CredentialFieldType
    var textContextType: UITextContentType
    var required: Bool
    var supportingText: String?
    var supportingButtonImage: ImageName?
    var supportingButtonImageSelected: ImageName?
}

class CredentialFieldTableViewCellViewModel: CredentialFieldTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        credentialFieldData: CredentialFieldData,
        delegate: CredentialFieldTableViewCellViewModelDelegate? = nil
    ) {
        self.credentialFieldData = credentialFieldData
        self.delegate = delegate
    }

    // MARK: - Private properties

    private let credentialFieldData: CredentialFieldData

    private var buttonSelected = false

    private var showSecureText = false

    // MARK: - Public properties

    var textfieldPlaceholderText: NSAttributedString {
        var str = credentialFieldData.credentialType.rawValue.localizedCapitalized
        if credentialFieldData.required {
            str.append("*")
        }

        return NSAttributedString(
            string: str,
            attributes: [.foregroundColor: colors.get(.labelSecondary)])
    }

    var textContextType: UITextContentType {
        credentialFieldData.textContextType
    }

    var isTextfieldSecureTextEntry: Bool {
        (
            credentialFieldData.credentialType == .password ||
            credentialFieldData.credentialType == .confirmPassword
        )
        && !showSecureText
    }

    var supportingText: String? {
        credentialFieldData.supportingText
    }

    var hideSupportingButton: Bool {
        credentialFieldData.supportingButtonImage == nil
    }

    var supportingButtonImageName: ImageName? {
        buttonSelected ?
            credentialFieldData.supportingButtonImageSelected :
            credentialFieldData.supportingButtonImage
    }

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: CredentialFieldTableViewCellViewModelDelegate?

    weak var viewControllerDelegate: CredentialFieldTableViewCellViewModelViewControllerDelegate?

    // MARK: - Public methods

    func textfieldUpdatedText(_ text: String?) {
        delegate?.credentialFieldTableViewCellViewModel(
            self,
            textFieldUpdated: text,
            forType: credentialFieldData.credentialType)
    }

    func supportingButtonSelected() {
        buttonSelected.toggle()
        viewControllerDelegate?.credentialFieldTableViewCellViewModelRefreshButtonImage(self)

        if credentialFieldData.credentialType == .password {
            showSecureText.toggle()
            viewControllerDelegate?.credentialFieldTableViewCellViewModelRefreshTextfieldSecureEntry(self)
        }
    }
}
