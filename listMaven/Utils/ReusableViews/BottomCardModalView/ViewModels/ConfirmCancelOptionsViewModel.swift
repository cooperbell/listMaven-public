import Foundation
import UIKit

class ConfirmCancelOptionsViewModel: BottomCardModalViewModelProtocol {
    // MARK: - Init

    init(
        title: String,
        subtitle: String,
        subtitleRowHeight: CGFloat = 44,
        cancelButtonTitle: String = "Cancel",
        confirmButtonTitle: String = "Confirm"
    ) {
        titleText = title
        subtitleText = subtitle
        self.subtitleRowHeight = subtitleRowHeight
        self.cancelButtonTitle = cancelButtonTitle
        self.confirmButtonTitle = confirmButtonTitle
    }

    // MARK: - Private properties

    private var spacingUnderneathTableView: CGFloat {
        let safeAreaBottomHeight = mavenUtils.getSafeAreaBottomHeight()
        return safeAreaBottomHeight == 0 ? 15 : safeAreaBottomHeight
    }

    private let subtitleText: String

    private let subtitleRowHeight: CGFloat

    private let cancelButtonTitle: String

    private let confirmButtonTitle: String

    private let buttonRowHeight: CGFloat = 64

    // MARK: - Public properties

    private var dataSource: [RowType] = [ .subtitle, .cancelButton, .confirmButton ]

    var titleText: String

    var titleColor: MavenColor = .labelPrimaryReversed

    var confirmButtonBackgroundColor: MavenColor = .green

    var confirmButtonHighlightedColor: MavenColor = .greenHighlighted

    var numberOfSections: Int = 1

    var showCloseButton = false

    var screenTimeoutMinutes: Double = 1

    var cellTypes: [UITableViewCell.Type] {
        [
            LeftJustifiedTextTableViewCell.self,
            ActionButtonTableViewCell.self
        ]
    }

    var contentHeight: CGFloat {
        var compositeHeight = 0.0
        dataSource.enumerated().forEach { index, _ in
            let indexPath = IndexPath(row: index, section: 0)
            compositeHeight += self.heightForRow(at: indexPath)
        }

        return compositeHeight + spacingUnderneathTableView
    }

    var tableViewTopConstraint: BottomCardModalViewController.TableViewTopConstraint = .shrunk

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    var colors: MavenColorsProtocol = MavenColors()

    weak var viewControllerDelegate: BottomCardModalViewModelViewControllerDelegate?

    weak var actionButtonDelegate: ActionButtonTableViewCellViewModelDelegate?

    // MARK: - Enum

    enum RowType {
        case subtitle
        case cancelButton
        case confirmButton
    }

    // MARK: - Public Methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getCell(at indexPath: IndexPath, tableView: UITableView) -> UITableViewCell {
        switch dataSource[indexPath.row] {
        case .subtitle:
            let cell: LeftJustifiedTextTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = getLeftJustifiedTextTableViewCellViewModel()
            return cell
        case .cancelButton:
            let cell: ActionButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = getCancelButtonTableViewCellViewModel()
            return cell
        case .confirmButton:
            let cell: ActionButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = getConfirmButtonTableViewCellViewModel()
            return cell
        }
    }

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        switch dataSource[indexPath.row] {
        case .subtitle:
            return subtitleRowHeight
        case .cancelButton, .confirmButton:
            return buttonRowHeight
        }
    }

    func rowSelected(at indexPath: IndexPath) { }

    func rowHighlighted(at indexPath: IndexPath) { }

    func rowUnhighlighted(at indexPath: IndexPath) { }

    func toggleLoadingAnimation(
        _ bool: Bool,
        completion: (() -> Void)? = nil
    ) {
        viewControllerDelegate?.bottomCardModalViewModel(
            self,
            toggleLoadingAnimation: bool) { completion?() }
    }

    func showErrorIfNeeded(_ error: Error?) {
        guard error != nil else {
            return
        }

        let title = "An error occured"
        let message = "Please try again."
        self.viewControllerDelegate?.bottomCardModalViewModelShowOkayAlert(
            self,
            title: title,
            message: message,
            completion: nil)
    }

    // MARK: - Private Methods

    private func getLeftJustifiedTextTableViewCellViewModel() -> LeftJustifiedTextTableViewCellViewModelProtocol {
        LeftJustifiedTextTableViewCellViewModel(
            title: subtitleText,
            font: MavenFonts.latoMedium.withSize(14),
            titleLeadingOffset: 20,
            centerYOffset: -10,
            showBackgroundView: false)
    }

    private func getCancelButtonTableViewCellViewModel() -> ActionButtonTableViewCellViewModelProtocol {
        ActionButtonTableViewCellViewModel(
            title: cancelButtonTitle,
            titleColor: colors.get(.labelPrimary),
            backgroundColor: colors.get(.disabled),
            highlightColor: colors.get(.highlightedPrimary),
            tag: RowType.cancelButton.hashValue,
            delegate: actionButtonDelegate)
    }

    private func getConfirmButtonTableViewCellViewModel() -> ActionButtonTableViewCellViewModelProtocol {
        ActionButtonTableViewCellViewModel(
            title: confirmButtonTitle,
            titleColor: colors.get(titleColor),
            backgroundColor: colors.get(confirmButtonBackgroundColor),
            highlightColor: colors.get(confirmButtonHighlightedColor),
            tag: RowType.confirmButton.hashValue,
            delegate: actionButtonDelegate)
    }
}
