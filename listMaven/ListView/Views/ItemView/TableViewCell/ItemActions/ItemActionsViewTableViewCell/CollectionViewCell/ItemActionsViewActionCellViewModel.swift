import Foundation

protocol ItemActionsViewActionCellViewModelProtocol {
    var titleText: String { get set }
    var titleTextColor: MavenColor { get }
    var backgroundColor: MavenColor { get }
    var delegate: ItemActionsViewActionCellViewModelDelegate? { get set }

    func buttonTapped()
}

protocol ItemActionsViewActionCellViewModelDelegate: AnyObject {
    func itemActionsViewActionCellViewModelActionChosen(
        _ itemActionsViewActionCellViewModel: ItemActionsViewActionCellViewModelProtocol,
        withHashId: Int
    )
}

class ItemActionsViewActionCellViewModel: ItemActionsViewActionCellViewModelProtocol {
    // MARK: - Init

    init(
        hashId: Int,
        title: String,
        style: ItemActionsViewButtonStyle,
        delegate: ItemActionsViewActionCellViewModelDelegate? = nil
    ) {
        self.hashId = hashId
        self.titleText = title
        self.style = style
        self.delegate = delegate
    }

    // MARK: - Private Propeties

    private let hashId: Int

    private var style: ItemActionsViewButtonStyle

    // MARK: - Public Propeties

    var titleText: String

    var titleTextColor: MavenColor {
        style == .destructive ? .white : .labelPrimary
    }

    var backgroundColor: MavenColor {
        style == .destructive ? .destructive : .backgroundSecondary
    }

    weak var delegate: ItemActionsViewActionCellViewModelDelegate?

    // MARK: - Public Methods

    func buttonTapped() {
        delegate?.itemActionsViewActionCellViewModelActionChosen(self, withHashId: hashId)
    }
}
