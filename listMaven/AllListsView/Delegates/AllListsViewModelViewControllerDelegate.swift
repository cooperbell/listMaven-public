import Foundation

protocol AllListsViewModelViewControllerDelegate: AnyObject {
    func allListsViewModelRefreshView(
        _ allListsViewModel: AllListsViewModel,
        completion: (() -> Void)?
    )

    func allListsViewModelShowErrorAlert(
        _ allListsViewModel: AllListsViewModel,
        message: String
    )

    func allListsViewModelShowInfoAlert(
        _ allListsViewModel: AllListsViewModel,
        message: String,
        onTap tapped: (() -> Void)?
    )

    func allListsViewModelShowVerifyDeleteAlert(
        _ allListsViewModel: AllListsViewModel,
        title: String,
        message: String,
        completion: @escaping (Bool) -> Void
    )

    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        scrollToListAt indexPath: IndexPath
    )

    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        navigateToListAt indexPath: IndexPath
    )

    func allListsViewModelPresentTableViewActionButtonView(
        _ allListsViewModel: AllListsViewModel,
        withViewModel viewModel: TableViewActionButtonViewModelProtocol
    )

    func allListsViewModelUpdateColorScheme(
        _ allListsViewModel: AllListsViewModel
    )

    func allListsViewModelDismissAnyPresentedViews(
        _ allListsViewModel: AllListsViewModel
    )

    func allListsViewModelPresentModalView(
        _ allListsViewModel: AllListsViewModel,
        withViewModel viewModel: BottomCardModalViewModelProtocol
    )

    func allListsViewModelPresentSettingsView(
        _ allListsViewModel: AllListsViewModel,
        withViewModel viewModel: SettingsViewModelProtocol
    )
}
