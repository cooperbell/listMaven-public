import Foundation
import UIKit

protocol ListSettingsViewModelProtocol {
    var title: String { get }
    var delegate: ListSettingsViewModelDelegate? { get set }
    var viewControllerDelegate: ListSettingsViewModelViewControllerDelegate? { get set }

    func numberOfRowsInSection(_ section: Int) -> Int
    func getRowType(at indexPath: IndexPath) -> ListSettingsViewModel.RowType
    func getHeightForRow(at indexPath: IndexPath) -> CGFloat
    func rowTapped(at indexPath: IndexPath)

    func getInlineTableViewHeaderCellViewModel(at indexPath: IndexPath) -> InlineTableViewHeaderCellViewModelProtocol?
    func getItemSortingCellViewModel() -> TitleButtonTableViewCellViewModelProtocol
    func getCategorySortingCellViewModel() -> TitleButtonTableViewCellViewModelProtocol
}

protocol ListSettingsViewModelViewControllerDelegate: AnyObject {
    func listSettingsViewModelRefreshTableView(
        _ listSettingsViewModel: ListSettingsViewModelProtocol
    )

    func listSettingsViewModelPopSelf(
        _ listSettingsViewModel: ListSettingsViewModelProtocol
    )
}

protocol ListSettingsViewModelDelegate: AnyObject {
    func listSettingsViewModelGetItemSortingDefault(
        _ listSettingsViewModel: ListSettingsViewModelProtocol
    ) -> List.ItemSortStyle?

    func listSettingsViewModel(
        _ listSettingsViewModel: ListSettingsViewModelProtocol,
        setItemSortingDefault: List.ItemSortStyle
    ) -> Error?

    func listSettingsViewModelGetCategorySortingDefault(
        _ listSettingsViewModel: ListSettingsViewModelProtocol
    ) -> List.CategorySortStyle?

    func listSettingsViewModel(
        _ listSettingsViewModel: ListSettingsViewModelProtocol,
        setCategorySortingDefault: List.CategorySortStyle
    ) -> Error?
}

class ListSettingsViewModel: ListSettingsViewModelProtocol {
    // MARK: - Init

    init(delegate: ListSettingsViewModelDelegate? = nil) {
        self.delegate = delegate
    }

    // MARK: - Private properties

    private var dataSource: [RowType] {
        [.header, .itemSorting, .categorySorting]
    }

    private var itemSortStyleDefault: List.ItemSortStyle? {
        let sortStyle = delegate?.listSettingsViewModelGetItemSortingDefault(self)
        guard let sortStyle = sortStyle else {
            _ = delegate?.listSettingsViewModel(self, setItemSortingDefault: .dateCreated)
            return .dateCreated
        }

        return sortStyle
    }

    private var categorySortStyleDefault: List.CategorySortStyle? {
        let sortStyle = delegate?.listSettingsViewModelGetCategorySortingDefault(self)
        guard let sortStyle = sortStyle else {
            _ = delegate?.listSettingsViewModel(self, setCategorySortingDefault: .aToz)
            return .aToz
        }

        return sortStyle
    }

    // MARK: - Public properties

    var title = "List Settings"

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: ListSettingsViewModelDelegate?

    weak var viewControllerDelegate: ListSettingsViewModelViewControllerDelegate?

    // MARK: - Enum

    enum RowType {
        case header
        case itemSorting
        case categorySorting
    }

    // MARK: - Public methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getRowType(at indexPath: IndexPath) -> RowType {
        dataSource[indexPath.row]
    }

    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
        switch dataSource[indexPath.row] {
        case .header:
            return 30
        case .itemSorting, .categorySorting:
            return 56
        }
    }

    func rowTapped(at indexPath: IndexPath) { }

    func getInlineTableViewHeaderCellViewModel(
        at indexPath: IndexPath
    ) -> InlineTableViewHeaderCellViewModelProtocol? {
        InlineTableViewHeaderCellViewModel(title: "Defaults")
    }

    func getItemSortingCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
        let title = "Item Sorting"
        let subtitle = itemSortStyleDefault?.toString
        let menuActions = List.ItemSortStyle.nonCustomSortStyles.map { sortStyle in
            let state: UIMenuElement.State = sortStyle == itemSortStyleDefault ? .on : .off
            return UIAction(title: sortStyle.toString, state: state) { _ in
                _ = self.delegate?.listSettingsViewModel(self, setItemSortingDefault: sortStyle)
                self.viewControllerDelegate?.listSettingsViewModelRefreshTableView(self)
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

    func getCategorySortingCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
        let title = "Category Sorting"
        let subtitle = categorySortStyleDefault?.toString
        let menuActions = List.CategorySortStyle.nonCustomSortStyles.map { sortStyle in
            let state: UIMenuElement.State = sortStyle == categorySortStyleDefault ? .on : .off
            return UIAction(title: sortStyle.toString, state: state) { _ in
                _ = self.delegate?.listSettingsViewModel(self, setCategorySortingDefault: sortStyle)
                self.viewControllerDelegate?.listSettingsViewModelRefreshTableView(self)
            }
        }

        return TitleButtonTableViewCellViewModel(
            title: title,
            subtitle: subtitle,
            buttonType: .sortVertical,
            buttonInteractionEnabled: true,
            menuActions: menuActions,
            maskedCorners: .bottom)
    }
}
