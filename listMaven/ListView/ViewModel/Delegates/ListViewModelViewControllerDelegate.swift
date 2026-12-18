import UIKit

protocol ListViewModelViewControllerDelegate: AnyObject {
    func listViewModelShouldRefreshView(
        _ listViewModel: ListViewModelProtocol,
        animate: Bool
    )

    func listViewModelPresentItemView(
        _ listViewModel: ListViewModelProtocol,
        withViewModel: ItemViewModelProtocol
    )

    func listViewModel(
        _ listViewModel: ListViewModelProtocol,
        scrollToRowAt indexPath: IndexPath
    )

    func listViewModelShowConfirmCancelAlert(
        _ listViewModel: ListViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool) -> Void
    )

    func listViewModelShowOkAlert(
        _ listViewModel: ListViewModelProtocol,
        title: String,
        message: String?
    )

    func listViewModelUpdateListName(
        _ listViewModel: ListViewModelProtocol
    )

    func listViewModelShouldDismissView(
        _ listViewModel: ListViewModelProtocol
    )

    func listViewModelShouldDismissAnyPresentedViews(
        _ listViewModel: ListViewModelProtocol,
        completion: (() -> Void)?
    )

    func listViewModelShowAddRecentItemsView(
        _ listViewModel: ListViewModelProtocol,
        viewModel: AddFromRecentItemsViewModelProtocol
    )

    func listViewModelShowActionSheet(
        _ listViewModel: ListViewModelProtocol,
        title: String?,
        actions: [UIAlertAction]
    )

    func listViewModelPresentListDetailsView(
        _ listViewModel: ListViewModelProtocol,
        viewModel: TableViewActionButtonViewModelProtocol
    )

    func listViewModelPresentCategorySortStyleView(
        _ listViewModel: ListViewModelProtocol,
        viewModel: CategorySortStyleViewModelProtocol
    )

    func listViewModelToggleLoadingAnimation(
        _ listViewModel: ListViewModelProtocol,
        show: Bool,
        completion: (() -> Void)?
    )

    func listViewModelPresentActivityView(
        _ listViewModel: ListViewModelProtocol,
        withItems: [Any]
    )

    func listViewModelShowTitleUndoToast(
        _ listViewModel: ListViewModelProtocol,
        message: String,
        completion: @escaping (Bool) -> Void
    )
}
