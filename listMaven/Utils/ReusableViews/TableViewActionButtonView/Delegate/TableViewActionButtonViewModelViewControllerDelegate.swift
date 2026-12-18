import Foundation

protocol TableViewActionButtonViewModelViewControllerDelegate: AnyObject {
    func tableViewActionButtonViewModelPresentBottomCardModalView(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        withViewModel: BottomCardModalViewModelProtocol
    )

    func tableViewActionButtonViewModelPresentCategorySortStyleView(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        viewModel: CategorySortStyleViewModelProtocol
    )

    func tableViewActionButtonViewModelPresentOkAlert(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        title: String,
        message: String?
    )

    func tableViewActionButtonViewModelPresentConfirmCancelAlert(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool?) -> Void
    )

    func tableViewActionButtonViewModelPresentTextfieldAlert(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        title: String,
        message: String?,
        defaultText: String?,
        completion: @escaping (String?) -> Void
    )

    func tableViewActionButtonViewModelUpdateTableView(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol
    )

    func tableViewActionButtonViewModelUpdateTitle(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol
    )

    func tableViewActionButtonViewModel(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        toggleActionButtonEnabled: Bool
    )

    func tableViewActionButtonViewModel(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        toggleCellFirstResponder: Bool,
        at indexPath: IndexPath
    )

    func tableViewActionButtonViewModelDismissSelf(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol
    )
}
