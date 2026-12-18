import Foundation
import UIKit

protocol CreateNewListViewModelDelegate: AnyObject {
    func createNewListViewModel(
        _ createNewListViewModel: CreateNewListViewModel,
        createNewList: List
    )
}

class CreateNewListViewModel: TableViewActionButtonViewModelProtocol {
    // MARK: - Init

    init(
        itemSortStyle: List.ItemSortStyle,
        categorySortStyle: List.CategorySortStyle,
        delegate: CreateNewListViewModelDelegate? = nil
    ) {
        self.itemSortStyle = itemSortStyle
        self.categorySortStyle = categorySortStyle
        self.delegate = delegate
    }

    // MARK: - Private Properties

    private var dataSource: [RowType] {
        [
            .listName,
            .itemSorting,
            .categorySorting,
            .doneItemVisibility
        ]
    }

    private var currentListName: String? {
        didSet {
            let enableButton = !currentListName.isNilOrEmpty
            viewControllerDelegate?.tableViewActionButtonViewModel(
                self,
                toggleActionButtonEnabled: enableButton)
        }
    }

    private var itemSortStyle: List.ItemSortStyle {
        didSet {
            viewControllerDelegate?.tableViewActionButtonViewModelUpdateTableView(self)
        }
    }

    private var categorySortStyle: List.CategorySortStyle {
        didSet {
            viewControllerDelegate?.tableViewActionButtonViewModelUpdateTableView(self)
        }
    }

    private var hideDoneItems = true

    private var listNameRowViewModel: TextfieldTableViewCellViewModelProtocol {
        TextfieldTableViewCellViewModel(
            placeholderTitle: "Name",
            characterLimit: 40,
            maskedCorners: .all,
            delegate: self)
    }

    private var itemSortingRowViewModel: TitleButtonTableViewCellViewModelProtocol {
        let title = RowType.itemSorting.displayValue
        let subtitle = itemSortStyle.toString
        let menuActions = List.ItemSortStyle.nonCustomSortStyles.map { sortStyle in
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
            maskedCorners: .top)
    }

    private var categorySortingRowViewModel: TitleButtonTableViewCellViewModelProtocol {
        let title = RowType.categorySorting.displayValue
        let subtitle = categorySortStyle.toString
        let menuActions = List.CategorySortStyle.nonCustomSortStyles.map { sortStyle in
            let state: UIMenuElement.State = sortStyle == categorySortStyle ? .on : .off
            return UIAction(title: sortStyle.toString, state: state) { _ in
                self.categorySortStyle = sortStyle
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

    private var doneItemVisibilityRowViewModel: TitleSwitchTableViewCellViewModelProtocol {
        let title = "Hide done items"

        return TitleSwitchTableViewCellViewModel(
            titleText: title,
            maskedCorners: .bottom,
            toggleInitialValue: hideDoneItems,
            delegate: self)
    }

    // MARK: - Public Properties

    var hideNavBar: Bool = false

    var title: String? = "New List"

    var dismissButtonTitle: String? = "Cancel"

    var hideButton = false

    var buttonTitle = "Create"

    var buttonInitialEnabledState = false

    var cellTypes: [UITableViewCell.Type] = [
        TextfieldTableViewCell.self,
        TitleButtonTableViewCell.self,
        TitleSwitchTableViewCell.self
    ]

    weak var delegate: CreateNewListViewModelDelegate?

    weak var viewControllerDelegate: TableViewActionButtonViewModelViewControllerDelegate?

    // MARK: - Enum

    enum RowType {
        case listName
        case itemSorting
        case categorySorting
        case doneItemVisibility

        var displayValue: String {
            switch self {
            case .listName:
                return "Name"
            case .itemSorting:
                return "Item Sorting"
            case .categorySorting:
                return "Category Sorting"
            case .doneItemVisibility:
                return "Hide done items"
            }
        }
    }

    // MARK: - Public Methods

    func viewDidAppear() {
        makeNameCellFirstResponder()
    }

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
        let rowType = dataSource[indexPath.row]
        switch rowType {
        case .listName:
            return StandardRowHeight.tall.rawValue
        case .itemSorting, .doneItemVisibility:
            return StandardRowHeight.medium.rawValue
        case .categorySorting:
            return StandardRowHeight.short.rawValue
        }
    }

    func rowTapped(at indexPath: IndexPath) { }

    func actionButtonTapped() {
        guard let name = currentListName else {
            // show error?
            return
        }

        let newList = List.generateNewList(
            withName: name,
            itemSortStyle: itemSortStyle,
            categorySortStyle: categorySortStyle,
            hideDoneItems: hideDoneItems)

        delegate?.createNewListViewModel(self, createNewList: newList)
        viewControllerDelegate?.tableViewActionButtonViewModelDismissSelf(self)
    }

    func getCell(
        at indexPath: IndexPath,
        tableView: UITableView
    ) -> UITableViewCell {
        let rowType = dataSource[indexPath.row]

        switch rowType {
        case .listName:
            let cell: TextfieldTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = listNameRowViewModel
            return cell
        case .itemSorting:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = itemSortingRowViewModel
            return cell
        case .categorySorting:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = categorySortingRowViewModel
            return cell
        case .doneItemVisibility:
            let cell: TitleSwitchTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = doneItemVisibilityRowViewModel
            return cell
        }
    }

    // MARK: - Private Methods

    private func makeNameCellFirstResponder() {
        let indexPath = IndexPath(row: 0, section: 0)
        viewControllerDelegate?.tableViewActionButtonViewModel(
            self,
            toggleCellFirstResponder: true,
            at: indexPath)
    }
}

// MARK: - TextfieldTableViewCellViewModelDelegate

extension CreateNewListViewModel: TextfieldTableViewCellViewModelDelegate {
    func textfieldTableViewCellViewModel(
        _ textfieldTableViewCellViewModel: TextfieldTableViewCellViewModelProtocol,
        textfieldUpdated text: String
    ) {
        currentListName = text
    }
}

// MARK: - TitleSwitchTableViewCellViewModelDelegate

extension CreateNewListViewModel: TitleSwitchTableViewCellViewModelDelegate {
    func titleSwitchTableViewCellViewModel(
        _ titleSwitchTableViewCellViewModel: TitleSwitchTableViewCellViewModelProtocol,
        toggleValueChanged isOn: Bool
    ) {
        hideDoneItems = isOn
    }
}
