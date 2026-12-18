import Foundation
import UIKit

protocol ListDetailsViewModelDelegate: AnyObject {
    func listDetailsViewModel(
        _ listDetailsViewModel: ListDetailsViewModel,
        listNameUpdated: String
    )

    func listDetailsViewModel(
        _ listDetailsViewModel: ListDetailsViewModel,
        itemSortStyleUpdated: List.ItemSortStyle
    )

    func listDetailsViewModel(
        _ listDetailsViewModel: ListDetailsViewModel,
        sortStyleUpdated sortStyle: List.CategorySortStyle,
        categoryOrder: [String]?
    )

    func listDetailsViewModel(
        _ listDetailsViewModel: ListDetailsViewModel,
        hideDoneItemsToggled: Bool
    )

    func listDetailsViewModelShouldRemoveList(
        _ listDetailsViewModel: ListDetailsViewModel,
        completion: @escaping (Error?) -> Void
    )
}

class ListDetailsViewModel: TableViewActionButtonViewModelProtocol, MavenLoggerProtocol {
    // MARK: Init

    init(
        list: List,
        delegate: ListDetailsViewModelDelegate? = nil
    ) {
        self.list = list
        self.itemSortStyle = list.listItemSortStyle ?? .dateCreated
        self.categorySortStyle = list.categorySortStyle ?? .aToz
        self.delegate = delegate
    }

    // MARK: - Private Properties

    private var dataSource: [RowType] {
        [
            .itemCount,
            .createdDate,
            .rename,
            .itemSorting,
            .categorySorting,
            .doneItemVisibility,
            .remove
        ]
    }

    private var list: List

    private var itemSortStyle: List.ItemSortStyle {
        didSet {
            delegate?.listDetailsViewModel(self, itemSortStyleUpdated: itemSortStyle)
            viewControllerDelegate?.tableViewActionButtonViewModelUpdateTableView(self)
        }
    }

    private var categorySortStyle: List.CategorySortStyle {
        didSet {
            viewControllerDelegate?.tableViewActionButtonViewModelUpdateTableView(self)
        }
    }

    private var hideDoneItems: Bool {
        list.hideDoneItems ?? false
    }

    private var itemCountRowViewModel: TitleSubtitleTableViewCellViewModelProtocol {
        let title = RowType.itemCount.displayValue
        let subtitle = list.visibleItemCountDisplayValue

        return TitleSubtitleTableViewCellViewModel(
            title: title,
            subtitle: subtitle,
            maskedCorners: .top)
    }

    private var createdDateRowViewModel: TitleSubtitleTableViewCellViewModelProtocol {
        let title = RowType.createdDate.displayValue
        let subtitle = list.createdDate?.formatToMediumDateStyle ?? "n/a"

        return TitleSubtitleTableViewCellViewModel(
            title: title,
            subtitle: subtitle,
            maskedCorners: .bottom)
    }

    private var renameRowViewModel: TitleButtonTableViewCellViewModelProtocol {
        buildTitleButtonTableViewCellViewModel(
            title: "Rename",
            buttonType: nil,
            maskedCorners: .top)
    }

    private var itemSortingRowViewModel: TitleButtonTableViewCellViewModelProtocol {
        let title = RowType.itemSorting.displayValue
        let subtitle = itemSortStyle.toString
        let menuActions = List.ItemSortStyle.allCases.map { sortStyle in
            let state: UIMenuElement.State = sortStyle == itemSortStyle ? .on : .off
            return UIAction(title: sortStyle.toString, state: state) { _ in
                self.itemSortStyle = sortStyle
            }
        }

        return TitleButtonTableViewCellViewModel(
            title: title,
            subtitle: subtitle,
            buttonType: .sortVertical,
            buttonInteractionEnabled: true,
            menuActions: menuActions,
            maskedCorners: nil)
    }

    private var categorySortingRowViewModel: TitleButtonTableViewCellViewModelProtocol {
        let title = RowType.categorySorting.displayValue
        let subtitle = categorySortStyle.toString

        return buildTitleButtonTableViewCellViewModel(
            title: title,
            subtitle: subtitle,
            maskedCorners: nil)
    }

    private var doneItemVisibilityRowViewModel: TitleSwitchTableViewCellViewModelProtocol {
        TitleSwitchTableViewCellViewModel(
            titleText: "Hide done items",
            maskedCorners: .bottom,
            toggleInitialValue: hideDoneItems,
            delegate: self)
    }

    private var removeRowViewModel: TitleButtonTableViewCellViewModelProtocol {
        buildTitleButtonTableViewCellViewModel(
            title: "Remove",
            buttonType: .trash,
            actionType: .destructive,
            maskedCorners: .all)
    }

    private var categorySortStyleViewModel: CategorySortStyleViewModelProtocol {
        var categories = list.items?.uniqueCategories ?? []
        if categories.count < 2 {
            categories = []
        }

        let viewModel = CategorySortStyleViewModel(
            categories: categories,
            categorySortStyle: list.categorySortStyle,
            categorySortOrder: list.categoryOrder,
            listName: list.name,
            dismissButtonStyle: .backArrow,
            delegate: self)

        return viewModel
    }

    // MARK: - Enum

    enum RowType {
        case createdDate
        case itemCount
        case rename
        case itemSorting
        case categorySorting
        case doneItemVisibility
        case remove

        var displayValue: String {
            switch self {
            case .createdDate:
                return "Created on"
            case .itemCount:
                return "Item count"
            case .rename:
                return "Rename"
            case .itemSorting:
                return "Item sorting"
            case .categorySorting:
                return "Category sorting"
            case .doneItemVisibility:
                return "Hide done items"
            case .remove:
                return "Remove"
            }
        }
    }

    // MARK: - Public Properties

    var hideNavBar: Bool = false

    var title: String? {
        list.name ?? "List Details"
    }

    var dismissButtonTitle: String? = "Close"

    var hideButton = true

    var buttonTitle: String = ""

    var buttonInitialEnabledState = false

    var cellTypes: [UITableViewCell.Type] = [
        TitleSubtitleTableViewCell.self,
        TextfieldTableViewCell.self,
        TitleButtonTableViewCell.self,
        TitleSwitchTableViewCell.self
    ]

    var viewControllerDelegate: TableViewActionButtonViewModelViewControllerDelegate?

    weak var delegate: ListDetailsViewModelDelegate?

    // MARK: - Public Properties

    func viewDidAppear() {}

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getHeightForRow(
        at indexPath: IndexPath
    ) -> CGFloat {
        let rowType = dataSource[indexPath.row]
        var rowHeight: StandardRowHeight

        switch rowType {
        case .createdDate, .itemCount, .rename, .doneItemVisibility:
            rowHeight = .medium
        case .itemSorting, .categorySorting:
            rowHeight = .short
        case .remove:
            rowHeight = .tall
        }

        return rowHeight.rawValue
    }

    func rowTapped(at indexPath: IndexPath) {
        let rowType = dataSource[indexPath.row]
        switch rowType {
        case .rename:
            renameRowTapped()
        case .categorySorting:
            categorySortingRowTapped()
        case .remove:
            removeRowTapped()
        default:
            return
        }
    }

    func actionButtonTapped() {}

    func getCell(
        at indexPath: IndexPath,
        tableView: UITableView
    ) -> UITableViewCell {
        let rowType = dataSource[indexPath.row]
        switch rowType {
        case .itemCount, .createdDate:
            let cell: TitleSubtitleTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = getTitleSubtitleTableViewCellViewModel(for: rowType)
            return cell
        case .rename, .itemSorting, .categorySorting:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = getTitleButtonTableViewCellViewModel(for: rowType)
            return cell
        case .doneItemVisibility:
            let cell: TitleSwitchTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = doneItemVisibilityRowViewModel
            return cell
        case .remove:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = removeRowViewModel
            return cell
        }
    }

    // MARK: - Private Methods

    private func buildTitleButtonTableViewCellViewModel(
        title: String,
        subtitle: String? = nil,
        buttonType: TitleButtonTableViewCellViewModel.ButtonType? = .arrow,
        actionType: TitleButtonTableViewCellViewModel.ActionType = .normal,
        maskedCorners: MaskedCorners?
    ) -> TitleButtonTableViewCellViewModelProtocol {
        TitleButtonTableViewCellViewModel(
            title: title,
            subtitle: subtitle,
            buttonType: buttonType,
            actionType: actionType,
            maskedCorners: maskedCorners)
    }

    private func getTitleSubtitleTableViewCellViewModel(
        for rowType: RowType
    ) -> TitleSubtitleTableViewCellViewModelProtocol? {
        switch rowType {
        case .itemCount:
            return itemCountRowViewModel
        case .createdDate:
            return createdDateRowViewModel
        default:
            return nil
        }
    }

    private func getTitleButtonTableViewCellViewModel(
        for rowType: RowType
    ) -> TitleButtonTableViewCellViewModelProtocol? {
        switch rowType {
        case .rename:
            return renameRowViewModel
        case .itemSorting:
            return itemSortingRowViewModel
        case .categorySorting:
            return categorySortingRowViewModel
        default:
            return nil
        }
    }

    private func renameRowTapped() {
        viewControllerDelegate?.tableViewActionButtonViewModelPresentTextfieldAlert(
            self,
            title: "Rename List",
            message: nil,
            defaultText: list.name) { newName in
                guard let newName = newName, !newName.isEmpty else {
                    return
                }

                self.list.name = newName
                self.delegate?.listDetailsViewModel(self, listNameUpdated: newName)
                self.viewControllerDelegate?.tableViewActionButtonViewModelUpdateTitle(self)
        }
    }

    func categorySortingRowTapped() {
        viewControllerDelegate?.tableViewActionButtonViewModelPresentCategorySortStyleView(
            self,
            viewModel: categorySortStyleViewModel)
    }

    private func removeRowTapped() {
        let title = "Remove \(list.name ?? "this list")?"
        let message = "You cannot undo this action"
        viewControllerDelegate?.tableViewActionButtonViewModelPresentConfirmCancelAlert(
            self,
            title: title,
            message: message) { deleteConfirmed in
                guard deleteConfirmed ?? false else {
                    return
                }

                self.removeList()
        }
    }

    private func removeList() {
        self.delegate?.listDetailsViewModelShouldRemoveList(self) { error in
            if let error = error {
                self.log(.error, message: error.toString)
                self.viewControllerDelegate?.tableViewActionButtonViewModelPresentOkAlert(
                    self,
                    title: "Error",
                    message: "Error removing this list. Please try again.")
                return
            }
        }
    }
}

// MARK: - CategorySortStyleViewModelDelegate

extension ListDetailsViewModel: CategorySortStyleViewModelDelegate {
    func categorySortStyleViewModel(
        _ categorySortStyleViewModel: CategorySortStyleViewModelProtocol,
        sortStyleUpdated sortStyle: List.CategorySortStyle,
        categoryOrder: [String]?
    ) {
        categorySortStyle = sortStyle
        delegate?.listDetailsViewModel(
            self,
            sortStyleUpdated: sortStyle,
            categoryOrder: categoryOrder)
    }
}

// MARK: - TitleSwitchTableViewCellViewModelDelegate

extension ListDetailsViewModel: TitleSwitchTableViewCellViewModelDelegate {
    func titleSwitchTableViewCellViewModel(
        _ titleSwitchTableViewCellViewModel: TitleSwitchTableViewCellViewModelProtocol,
        toggleValueChanged value: Bool
    ) {
        delegate?.listDetailsViewModel(self, hideDoneItemsToggled: value)
    }
}

extension ListDetailsViewModel: ListViewModelDetailsViewModelDelegate {
    func listViewModel(
        _ listViewModel: ListViewModelProtocol,
        listUpdated list: List
    ) {
        self.list = list
        viewControllerDelegate?.tableViewActionButtonViewModelUpdateTableView(self)
    }
}
