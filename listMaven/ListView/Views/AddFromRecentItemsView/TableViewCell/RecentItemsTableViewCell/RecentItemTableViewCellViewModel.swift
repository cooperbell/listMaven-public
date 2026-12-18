import Foundation

protocol RecentItemTableViewCellViewModelProtocol {
    var titleText: NSAttributedString { get set }
    var fillRadioButton: Bool { get }
    var maskedCorners: MaskedCorners? { get set }
    var hideSeparator: Bool { get }
    var delegate: RecentItemTableViewCellViewModelDelegate? { get set }

    func removeButtonTapped()
}

protocol RecentItemTableViewCellViewModelDelegate: AnyObject {
    func recentItemTableViewCellViewModelRemoveButtonTapped(
        _ recentItemTableViewCellViewModel: RecentItemTableViewCellViewModelProtocol,
        withId cellId: Int
    )
}

class RecentItemTableViewCellViewModel: RecentItemTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        cellId: Int,
        title: NSAttributedString,
        selected: Bool,
        maskedCorners: MaskedCorners? = nil,
        delegate: RecentItemTableViewCellViewModelDelegate?
    ) {
        self.cellId = cellId
        titleText = title
        self.selected = selected
        self.maskedCorners = maskedCorners
        self.delegate = delegate
    }

    // MARK: - Private properties

    private let cellId: Int

    private let selected: Bool

    // MARK: - Public properties

    var titleText: NSAttributedString

    var fillRadioButton: Bool {
        selected
    }

    var maskedCorners: MaskedCorners?

    var hideSeparator: Bool {
        switch maskedCorners {
        case .top, .all:
            return true
        default:
            return false
        }
    }

    weak var delegate: RecentItemTableViewCellViewModelDelegate?

    // MARK: - Public methods

    func removeButtonTapped() {
        delegate?.recentItemTableViewCellViewModelRemoveButtonTapped(self, withId: cellId)
    }
}
