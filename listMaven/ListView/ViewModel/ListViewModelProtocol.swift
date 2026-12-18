import Foundation
import UIKit

protocol ListViewModelProtocol {
    var listNameText: String { get }
    var optionsButtonMenu: UIMenu { get }
    var emptyStateTitleText: NSAttributedString { get }
    var emptyStateImageName: ImageName { get }

    var delegate: ListViewModelDelegate? { get set }
    var viewControllerDelegate: ListViewModelViewControllerDelegate? { get set }
    var categorySortStyleViewDelegate: ListViewModelCategorySortStyleViewDelegate? { get set }
    var itemSortStyleViewDelegate: ListViewModelItemSortStyleViewDelegate? { get set }

    func getDataSource() -> ListViewModelDataSourceProtocol.DataSource
    func getHeightForHeaderInSection(_ section: Int) -> CGFloat
    func showHeaderForSection(_ section: Int) -> Bool
    func getRowHeight(at indexPath: IndexPath) -> CGFloat
    func rowSwipedDestructiveAction(at indexPath: IndexPath, completion: @escaping (Bool) -> Void)
    func addButtonTapped()
    func optionsButtonTapped()
    func rowSelected(at indexPath: IndexPath)

    func getListItemViewModel(at indexPath: IndexPath) -> ListItemViewModelProtocol?
    func getListTableViewSectionHeaderViewModel(for section: Int) -> ListTableViewSectionHeaderViewModelProtocol

    func itemRowMoved(from sourceIndexPath: IndexPath, to destIndexPath: IndexPath)
}
