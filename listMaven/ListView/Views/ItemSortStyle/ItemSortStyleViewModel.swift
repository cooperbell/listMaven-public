import Foundation
import UIKit

protocol ItemSortStyleViewModelProtocol {
    typealias DataSourceElement = (itemSortStyle: List.ItemSortStyle, selected: Bool)

    var dataSource: [DataSourceElement] { get set }
    var cellHeight: CGFloat { get }
    var delegate: ItemSortStyleViewModelDelegate? { get set }
    var viewControllerDelegate: ItemSortStyleViewModelViewControllerDelegate? { get set }

    func optionSelected(at indexPath: IndexPath)
    func getItemSortStyleOptionViewModel(
        at indexPath: IndexPath
    ) -> RadioButtonOptionTableViewCellViewModelProtocol
}

protocol ItemSortStyleViewModelDelegate: AnyObject {
    func itemSortStyleViewModel(
        _ itemSortStyleViewModel: ItemSortStyleViewModelProtocol,
        sortStyleUpdated sortStyle: List.ItemSortStyle
    )
}

protocol ItemSortStyleViewModelViewControllerDelegate: AnyObject {
    func itemSortStyleViewModelReloadTableView(
        _ itemSortStyleViewModel: ItemSortStyleViewModelProtocol
    )
}

class ItemSortStyleViewModel: ItemSortStyleViewModelProtocol {
    // MARK: - Init

    init(
        delegate: ItemSortStyleViewModelDelegate?,
        listSortStyle: List.ItemSortStyle?
    ) {
        self.delegate = delegate
        self.itemSortStyle = listSortStyle
        setupDataSource()
    }

    // MARK: - private

    private var itemSortStyle: List.ItemSortStyle?

    // MARK: - Public properties

    var dataSource: [DataSourceElement] = []

    var cellHeight: CGFloat = 40

    weak var delegate: ItemSortStyleViewModelDelegate?

    weak var viewControllerDelegate: ItemSortStyleViewModelViewControllerDelegate?

    // MARK: - Public methods

    func optionSelected(at indexPath: IndexPath) {
        guard isOptionNotAlreadySelected(at: indexPath) else {
            return
        }

        let itemSortStyle = dataSource[indexPath.row].itemSortStyle
        delegate?.itemSortStyleViewModel(self, sortStyleUpdated: itemSortStyle)
    }

    func getItemSortStyleOptionViewModel(
        at indexPath: IndexPath
    ) -> RadioButtonOptionTableViewCellViewModelProtocol {
        let optionData = dataSource[indexPath.row]
        let radioOption = getRadioOption(from: optionData)
        return RadioButtonOptionTableViewCellViewModel(radioOption: radioOption)
    }

    // MARK: - Private functions

    private func setupDataSource() {
        dataSource = List.ItemSortStyle.allCases.map { sortStyle in
            let selected = sortStyle == itemSortStyle
            return (itemSortStyle: sortStyle, selected: selected)
        }

        if dataSource.filter({ $0.selected == true }).isEmpty ||
            dataSource.filter({ $0.selected == true }).count > 1 {
            dataSource[1].selected = true
            delegate?.itemSortStyleViewModel(self, sortStyleUpdated: .dateCreated)
        }
    }

    private func updateItemSortStyle(_ itemSortStyle: List.ItemSortStyle) {
        self.itemSortStyle = itemSortStyle
        setupDataSource()
        viewControllerDelegate?.itemSortStyleViewModelReloadTableView(self)
    }

    private func isOptionNotAlreadySelected(at indexPath: IndexPath) -> Bool {
        !dataSource[indexPath.row].selected
    }

    private func getRadioOption(
        from dataSourceElement: DataSourceElement
    ) -> RadioOption {
        let selected = dataSourceElement.selected
        let title = dataSourceElement.itemSortStyle == .custom ?
            "Custom (Drag & Drop)" :
            dataSourceElement.itemSortStyle.toString

        return RadioOption(id: 0, title: title, selected: selected)
    }
}

// MARK: - ListViewModelItemSortStyleViewDelegate

extension ItemSortStyleViewModel: ListViewModelItemSortStyleViewDelegate {
    func listViewModel(
        _ listViewModel: ListViewModelProtocol,
        sortStyleUpdated sortStyle: List.ItemSortStyle
    ) {
        updateItemSortStyle(sortStyle)
    }
}
