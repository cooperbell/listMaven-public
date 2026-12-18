import Foundation
import UIKit

protocol AddFromRecentItemsViewModelProtocol {
    var dataSource: [RecentItemRowData] { get set }
    var numberOfSections: Int { get }
    var titleText: String { get }
    var actionButtonTitle: String { get }
    var enableActionButton: Bool { get }
    var delegate: AddFromRecentItemViewModelDelegate? { get set }
    var viewControllerDelegate: AddFromRecentItemsViewModelViewControllerDelegate? { get set }

    func numberOfRowsInSection(_ section: Int) -> Int
    func heightForRow(at indexPath: IndexPath) -> CGFloat
    func rowSelected(at indexPath: IndexPath)
    func actionButtonTapped()
    func getSearchBarTableviewCellViewModel() -> SearchBarTableViewHeaderViewModelProtocol
    func getRecentItemTableViewCellViewModel(at indexPath: IndexPath) -> RecentItemTableViewCellViewModelProtocol?
}

enum RecentItemsViewSection: Hashable {
    case lone
}

struct RecentItemRowData: Hashable {
    let itemData: RecentItemData
    var selected: Bool
    let maskedCorners: MaskedCorners?
}

protocol AddFromRecentItemViewModelDelegate: AnyObject {
    func addFromRecentItemsViewModelGetRecentItems(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol,
        query: String?
    ) -> [RecentItemData]

    func addFromRecentItemsViewModel(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol,
        removeRecentItem itemName: String,
        completion: @escaping (Error?) -> Void
    )

    func addFromRecentItemsViewModel(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol,
        addRecentItems: [RecentItemData]
    )
}

protocol AddFromRecentItemsViewModelViewControllerDelegate: AnyObject {
    func addFromRecentItemsViewModelRefreshView(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol
    )

    func addFromRecentItemsViewModelDismissSelf(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol
    )

    func addFromRecentItemsViewModelShowConfirmCancelAlert(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool) -> Void
    )
}

class AddFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol {
    // MARK: - Init

    init(
        items: [RecentItemData],
        delegate: AddFromRecentItemViewModelDelegate? = nil
    ) {
        self.items = items
        self.delegate = delegate
        setupDataSource()
    }

    // MARK: - Private properties

    private var items: [RecentItemData]

    // MARK: - Public properties

    var dataSource: [RecentItemRowData] = []

    var numberOfSections: Int = 1

    var titleText: String = "Add from recent items"

    var actionButtonTitle: String {
        var str = "Add"

        if dataSource.numberOfSelectedRows > 1 {
            str += " (\(dataSource.numberOfSelectedRows))"
        }

        return str
    }

    var enableActionButton: Bool {
        dataSource.numberOfSelectedRows > 0
    }

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: AddFromRecentItemViewModelDelegate?

    weak var viewControllerDelegate: AddFromRecentItemsViewModelViewControllerDelegate?

    // MARK: - Public methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        let rowData = dataSource[indexPath.row]
        return StandardRowHeight.getForMaskedCorners(rowData.maskedCorners).rawValue
    }

    func rowSelected(at indexPath: IndexPath) {
        dataSource[indexPath.row].selected.toggle()
        refreshView()
    }

    func actionButtonTapped() {
        let selectedRecentItems = dataSource.selectedItems.asRecentItemData
        delegate?.addFromRecentItemsViewModel(self, addRecentItems: selectedRecentItems)
        viewControllerDelegate?.addFromRecentItemsViewModelDismissSelf(self)
    }

    func getSearchBarTableviewCellViewModel() -> SearchBarTableViewHeaderViewModelProtocol {
        SearchBarTableViewHeaderViewModel(
            delegate: self,
            placeholderText: "Search by item or category"
        )
    }

    func getRecentItemTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> RecentItemTableViewCellViewModelProtocol? {
        let rowData = dataSource[indexPath.row]
        let itemName = rowData.itemData.itemName
        let cellId = rowData.hashValue
        let categoryName = rowData.itemData.categoryName
        let title = createRecentItemViewCellTitleString(itemName: itemName, categoryName: categoryName)
        let maskedCorners = rowData.maskedCorners

        return RecentItemTableViewCellViewModel(
            cellId: cellId,
            title: title,
            selected: rowData.selected,
            maskedCorners: maskedCorners,
            delegate: self)
    }

    // MARK: - Private methods

    private func setupDataSource() {
        dataSource = items.enumerated().map { index, itemData in
            let maskedCorners = getMaskedCorners(at: index)
            return RecentItemRowData(
                itemData: itemData,
                selected: false,
                maskedCorners: maskedCorners)
        }
    }

    private func updateDataSource(completion: @escaping () -> Void) {
        items = delegate?.addFromRecentItemsViewModelGetRecentItems(self, query: nil) ?? []
        setupDataSource()
        completion()
    }

    private func createRecentItemViewCellTitleString(
        itemName: String,
        categoryName: String?
    ) -> NSAttributedString {
        let prefix = StringUtils.createTitleAttrStr(
            title: itemName,
            textColor: colors.get(.labelPrimary),
            font: MavenFonts.latoMedium.withSize(15))

        let str = NSMutableAttributedString(attributedString: prefix)

        if let categoryName = categoryName?.localizedCapitalized {
            let suffix = StringUtils.createTitleAttrStr(
                title: "\n\(categoryName)",
                textColor: colors.get(.labelSecondary),
                font: MavenFonts.latoMediumItalic.withSize(14))
            str.append(suffix)

            let range = (str.string as NSString).range(of: str.string)
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.lineSpacing = 2
            str.addAttribute(.paragraphStyle, value: paragraphStyle, range: range)
        }

        return str
    }

    private func getMaskedCorners(
        at index: Int
    ) -> MaskedCorners? {
        guard items.count > 1 else {
            return .all
        }

        switch index {
        case 0:
            return .top
        case items.count - 1:
            return .bottom
        default:
            return nil
        }
    }

    private func refreshView() {
        viewControllerDelegate?.addFromRecentItemsViewModelRefreshView(self)
    }
}

// MARK: - SearchBarTableViewHeaderViewModelDelegate

extension AddFromRecentItemsViewModel: SearchBarTableViewHeaderViewModelDelegate {
    func searchBarTableViewHeaderViewModel(
        _ searchBarTableViewHeaderViewModel: SearchBarTableViewHeaderViewModelProtocol,
        textfieldUpdatedText text: String
    ) {
        let query = text.isEmpty ? nil : text
        items = delegate?.addFromRecentItemsViewModelGetRecentItems(self, query: query) ?? []
        setupDataSource()
        refreshView()
    }
}

// MARK: - RecentItemTableViewCellViewModelDelegate

extension AddFromRecentItemsViewModel: RecentItemTableViewCellViewModelDelegate {
    func recentItemTableViewCellViewModelRemoveButtonTapped(
        _ recentItemTableViewCellViewModel: RecentItemTableViewCellViewModelProtocol,
        withId cellId: Int
    ) {
        guard
            let rowData = dataSource.first(where: { $0.hashValue == cellId })
        else {
            return
        }

        let itemName = rowData.itemData.itemName
        confirmItemRemoval(itemName) { confirmed in
            if confirmed {
                self.delegate?.addFromRecentItemsViewModel(
                    self,
                    removeRecentItem: itemName) { _ in
                        self.updateDataSource {
                            self.refreshView()
                        }
                }
            }
        }
    }

    private func confirmItemRemoval(
        _ itemName: String,
        completion: @escaping (Bool) -> Void
    ) {
        let title = "Remove \(itemName)?"
        let message = "This shows because you have added it recently"
        viewControllerDelegate?.addFromRecentItemsViewModelShowConfirmCancelAlert(
            self,
            title: title,
            message: message) { completion($0) }
    }
}

extension Array where Element == RecentItemRowData {
    var numberOfSelectedRows: Int {
        filter { $0.selected }.count
    }

    var selectedItems: [RecentItemRowData] {
        filter { $0.selected }
    }

    var asRecentItemData: [RecentItemData] {
        map { $0.itemData }
    }
}
