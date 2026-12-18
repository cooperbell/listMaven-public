import Foundation

protocol ProfileNameTableViewCellViewModelProtocol {
    var titleText: String { get }
    var nameTextfieldText: String { get set }
    var textFieldPlaceholder: String { get }
    var maskedCorners: MaskedCorners? { get }
    var delegate: ProfileNameTableViewCellViewModelDelegate? { get set }

    func textfieldDidEndEditing(withText text: String?)
}

protocol ProfileNameTableViewCellViewModelDelegate: AnyObject {
    func profileNameTableViewCellViewModelUpdateUserName(
        _ profileNameTableViewViewModelCell: ProfileNameTableViewCellViewModelProtocol,
        withName name: String
    )
}

class ProfileNameTableViewCellViewModel: ProfileNameTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        name: String?,
        maskedCorners: MaskedCorners? = nil,
        delegate: ProfileNameTableViewCellViewModelDelegate? = nil
    ) {
        nameTextfieldText = name ?? ""
        self.delegate = delegate
        self.maskedCorners = maskedCorners
    }

    // MARK: - Public Properties

    var titleText: String = "Name"

    var nameTextfieldText: String

    var textFieldPlaceholder: String {
        return "Name not set"
    }

    var maskedCorners: MaskedCorners?

    weak var delegate: ProfileNameTableViewCellViewModelDelegate?

    // MARK: - Public methods

    func textfieldDidEndEditing(withText text: String?) {
        guard let text = text else {
            return
        }

        delegate?.profileNameTableViewCellViewModelUpdateUserName(self, withName: text)
    }
}
