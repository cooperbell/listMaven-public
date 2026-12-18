import Foundation
import UIKit

protocol MoveListItemViewModelProtocol {
    var title: String { get }
    var subtitle: String? { get }
    var actionButtonTitle: String { get set }
    var actionButtonEnabled: Bool { get }
    var delegate: MoveListItemViewModelDelegate? { get set }
    var viewControllerDelegate: MoveListItemViewModelViewControllerDelegate? { get set }

    func numberOfRowsInSection(_ section: Int) -> Int
    func heightForRow(at indexPath: IndexPath) -> CGFloat
    func rowSelected(at indexPath: IndexPath)
    func actionButtonTapped()
    func getMoveListItemViewTableViewCellViewModel(at indexPath: IndexPath) -> TitleCheckmarkTableViewCellViewModelProtocol
}

protocol MoveListItemViewModelDelegate: AnyObject {
    func moveListItemViewModel(
        _ moveListItemViewModel: MoveListItemViewModelProtocol,
        moveItemToNewListWithId: String
    )
}

protocol MoveListItemViewModelViewControllerDelegate: AnyObject {
    func moveListItemViewModelReloadTableView(_ moveListItemViewModel: MoveListItemViewModelProtocol)
    func moveListItemViewModelDismissSelf(
        _ moveListItemViewModel: MoveListItemViewModelProtocol,
        completion: (() -> Void)?
    )
}

struct MoveItemViewRowData: Hashable {
    let listId: String
    let listName: String
    var selected: Bool
    let maskedCorners: MaskedCorners?
}

class MoveListItemViewModel: MoveListItemViewModelProtocol {
    // MARK: - Init

    init(
        listItemName: String? = nil,
        listNamesAndIds: [(listName: String, listId: String)],
        delegate: MoveListItemViewModelDelegate? = nil
    ) {
        self.listItemName = listItemName
        self.listNamesAndIds = listNamesAndIds
        self.delegate = delegate
        setupDataSource()
    }

    // MARK: - Private Properties

    private let listItemName: String?

    private let listNamesAndIds: [(listName: String, listId: String)]

    private var dataSource: [MoveItemViewRowData] = []

    private var currentlySelectedListId: String?

    // MARK: - Public Properties

    var title = "Move to new list"

    var subtitle: String? {
        listItemName
    }

    var actionButtonTitle: String = "Move"

    var actionButtonEnabled: Bool {
        dataSource
            .filter { $0.selected }
            .isNotEmpty
    }

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: MoveListItemViewModelDelegate?

    weak var viewControllerDelegate: MoveListItemViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        50
    }

    func rowSelected(at indexPath: IndexPath) {
        dataSource.enumerated().forEach { index, _ in
            guard index == indexPath.row else {
                dataSource[index].selected = false
                return
            }

            dataSource[index].selected.toggle()
            currentlySelectedListId = dataSource[index].selected ?
                dataSource[index].listId : nil
        }

        viewControllerDelegate?.moveListItemViewModelReloadTableView(self)
    }

    func actionButtonTapped() {
        guard let listId = currentlySelectedListId else {
            return
        }

        viewControllerDelegate?.moveListItemViewModelDismissSelf(self) {
            self.delegate?.moveListItemViewModel(self, moveItemToNewListWithId: listId)
        }
    }

    func getMoveListItemViewTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> TitleCheckmarkTableViewCellViewModelProtocol {
        let rowData = dataSource[indexPath.row]
        return TitleCheckmarkTableViewCellViewModel(
            title: rowData.listName,
            showCheckmark: rowData.selected,
            hideSeparator: false)
    }

    // MARK: - Private methods

    private func setupDataSource() {
        dataSource = listNamesAndIds.enumerated().map { index, element in
            MoveItemViewRowData(
                listId: element.listId,
                listName: element.listName,
                selected: false,
                maskedCorners: getMaskedCorners(at: index))
        }
    }

    private func buildAttributedTitle(for string: String) -> NSAttributedString {
        StringUtils.createTitleAttrStr(
            title: string,
            textColor: colors.get(.labelPrimary),
            font: MavenFonts.latoMedium.withSize(16))
    }

    private func getMaskedCorners(
        at index: Int
    ) -> MaskedCorners? {
        guard listNamesAndIds.count > 1 else {
            return .all
        }

        switch index {
        case 0:
            return .top
        case listNamesAndIds.count - 1:
            return .bottom
        default:
            return nil
        }
    }
}
