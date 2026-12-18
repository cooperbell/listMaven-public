import Foundation
import UIKit

protocol BottomCardModalViewModelProtocol {
    var titleText: String { get set }
    var showCloseButton: Bool { get }
    var numberOfSections: Int { get }
    var screenTimeoutMinutes: Double { get }
    var cellTypes: [UITableViewCell.Type] { get }
    var contentHeight: CGFloat { get }
    var tableViewTopConstraint: BottomCardModalViewController.TableViewTopConstraint { get }
    var viewControllerDelegate: BottomCardModalViewModelViewControllerDelegate? { get set }

    func numberOfRowsInSection(_ section: Int) -> Int
    func getCell(at indexPath: IndexPath, tableView: UITableView) -> UITableViewCell
    func heightForRow(at indexPath: IndexPath) -> CGFloat
    func rowSelected(at indexPath: IndexPath)
    func rowHighlighted(at indexPath: IndexPath)
    func rowUnhighlighted(at indexPath: IndexPath)
}

protocol BottomCardModalViewModelViewControllerDelegate: AnyObject {
    func bottomCardModalViewModelReloadTableView(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol
    )

    func bottomCardModalViewModelDismissSelf(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        completion: (() -> Void)?
    )

    func bottomCardModalViewModel(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        setCellBackgroundColorTo color: UIColor,
        at indexPath: IndexPath
    )

    func bottomCardModalViewModel(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        toggleLoadingAnimation show: Bool,
        completion: (() -> Void)?
    )

    func bottomCardModalViewModelShowOkayAlert(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        title: String,
        message: String?,
        completion: (() -> Void)?
    )
}
