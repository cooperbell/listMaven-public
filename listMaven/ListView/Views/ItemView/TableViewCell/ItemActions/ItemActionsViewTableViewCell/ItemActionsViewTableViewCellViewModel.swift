import Foundation

protocol ItemActionsViewTableViewCellViewModelProtocol {
    var delegate: ItemActionsViewTableViewCellViewModelDelegate? { get set }

    func numberOfItemsInSection(_ section: Int) -> Int
    func getItemViewOptionCellViewModel(
        at indexPath: IndexPath
    ) -> ItemActionsViewActionCellViewModelProtocol?
}

protocol ItemActionsViewTableViewCellViewModelDelegate: AnyObject {
    func itemActionsViewTableViewCellViewModel(
        _ itemActionsViewTableViewCellViewModel: ItemActionsViewTableViewCellViewModel,
        optionSelected: ItemActionsViewOption
    )

    func itemActionsViewTableViewCellViewModelGetOtherListsCount(
        _ itemActionsViewTableViewCellViewModel: ItemActionsViewTableViewCellViewModel
    ) -> Int
}

enum ItemActionsViewOption: CaseIterable {
    case edit
    case move
    case remove

    var displayValue: String {
        switch self {
        case .edit:
            return "Edit"
        case .move:
            return "Move to new list"
        case .remove:
            return "Remove"
        }
    }

    var style: ItemActionsViewButtonStyle {
        switch self {
        case .edit, .move:
            return .normal
        case .remove:
            return .destructive
        }
    }
}

enum ItemActionsViewButtonStyle {
    case normal
    case destructive
}

struct ItemActionsViewOptionData {
    var type: ItemActionsViewOption
    var title: String
    var style: ItemActionsViewButtonStyle
}

class ItemActionsViewTableViewCellViewModel: ItemActionsViewTableViewCellViewModelProtocol {
    // MARK: - Init

    init(delegate: ItemActionsViewTableViewCellViewModelDelegate? = nil) {
        self.delegate = delegate
    }

    // MARK: - Private Properties

    private var dataSource: [ItemActionsViewOptionData] {
        ItemActionsViewOption.allCases.compactMap {
            if $0 == .move, otherListsCount < 1 {
                return nil
            }

            return ItemActionsViewOptionData(
                type: $0,
                title: $0.displayValue,
                style: $0.style)
        }
    }

    private var otherListsCount: Int {
        delegate?.itemActionsViewTableViewCellViewModelGetOtherListsCount(self) ?? 0
    }

    // MARK: - Public Properties

    weak var delegate: ItemActionsViewTableViewCellViewModelDelegate?

    // MARK: - Public Methods

    func numberOfItemsInSection(
        _ section: Int
    ) -> Int {
        dataSource.count
    }

    func getItemViewOptionCellViewModel(
        at indexPath: IndexPath
    ) -> ItemActionsViewActionCellViewModelProtocol? {
        let optionData = dataSource[indexPath.row]

        return ItemActionsViewActionCellViewModel(
            hashId: optionData.type.hashValue,
            title: optionData.title,
            style: optionData.style,
            delegate: self)
    }
}

// MARK: - ItemViewOptionCellViewModelDelegate

extension ItemActionsViewTableViewCellViewModel: ItemActionsViewActionCellViewModelDelegate {
    func itemActionsViewActionCellViewModelActionChosen(
        _ itemViewOptionCellViewModel: ItemActionsViewActionCellViewModelProtocol,
        withHashId hash: Int
    ) {
        guard
            let option = dataSource.first(where: { $0.type.hashValue == hash })
        else {
            return
        }

        delegate?.itemActionsViewTableViewCellViewModel(self, optionSelected: option.type)
    }
}
