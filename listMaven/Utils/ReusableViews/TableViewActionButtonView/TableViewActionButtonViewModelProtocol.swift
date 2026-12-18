import Foundation
import UIKit

protocol TableViewActionButtonViewModelProtocol {
    var hideNavBar: Bool { get }
    var title: String? { get }
    var dismissButtonTitle: String? { get }
    var hideButton: Bool { get }
    var buttonTitle: String { get }
    var buttonInitialEnabledState: Bool { get }
    var cellTypes: [UITableViewCell.Type] { get }
    var viewControllerDelegate: TableViewActionButtonViewModelViewControllerDelegate? { get set }

    func viewDidAppear()
    func numberOfRowsInSection(_ section: Int) -> Int
    func getHeightForRow(at indexPath: IndexPath) -> CGFloat
    func rowTapped(at indexPath: IndexPath)
    func actionButtonTapped()
    func getCell(at indexPath: IndexPath, tableView: UITableView) -> UITableViewCell
}
