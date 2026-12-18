import Foundation

protocol ProfileOverviewTableViewCellViewModelProtocol {
    var titleText: NSAttributedString? { get }
}

class ProfileOverviewTableViewCellViewModel: ProfileOverviewTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        name: String?,
        email: String?
    ) {
        self.name = name
        self.email = email
    }

    // MARK: - Private properties

    private let name: String?

    private let email: String?

    // MARK: - Public properties

    var titleText: NSAttributedString? {
        StringUtils.createDynamicTitleSubtitleString(
            str1: name,
            str2: email)
    }
}
