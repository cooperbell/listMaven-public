import Foundation

protocol SettingsViewModelViewControllerDelegate: AnyObject {
    func settingsViewModelDisplayAlert(
        _ settingsViewModel: SettingsViewModelProtocol,
        withTitle title: String?,
        withMessage message: String
    )

    func settingsViewModelDisplayVerifyDeleteAlert(
        _ settingsViewModel: SettingsViewModelProtocol,
        withTitle title: String,
        withMessage message: String?,
        completionHandler: @escaping (Bool) -> Void
    )

    func settingsViewModelShowUIActivityViewController(
        _ settingsViewModel: SettingsViewModelProtocol,
        withItems items: [Any]
    )

    func settingsViewModelReloadTableView(
        _ settingsViewModel: SettingsViewModelProtocol
    )

    func settingsViewModelNavigateToCategoriesView(
        _ settingsViewModel: SettingsViewModelProtocol,
        withViewModel: CategoriesViewModelProtocol
    )

    func settingsViewModelNavigateToQuantityTypesView(
        _ settingsViewModel: SettingsViewModelProtocol,
        withViewModel: QuantityTypesViewModelProtocol
    )

    func settingsViewModelPresentChooseThemeView(
        _ settingsViewModel: SettingsViewModelProtocol,
        withViewModel: BottomCardModalViewModelProtocol
    )

    func settingsViewModelNavigateToManageAccountView(
        _ settingsViewModel: SettingsViewModelProtocol,
        withViewModel: ManageAccountViewModelProtocol
    )

    func settingsViewModelNavigateToListSettingsView(
        _ settingsViewModel: SettingsViewModelProtocol
    )

    func settingsViewModelUpdateColorScheme(
        _ settingsViewModel: SettingsViewModelProtocol
    )

    func settingsViewModelNavigateToAdvancedSettingsView(
        _ settingsViewModel: SettingsViewModelProtocol
    )

    func settingsViewModelDismissSelf(
        _ settingsViewModel: SettingsViewModelProtocol
    )

    func settingsViewModelPresentSafariVC(
        _ settingsViewModel: SettingsViewModelProtocol,
        url: URL
    )

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        openURL: URL
    )

    func settingsViewModelPresentMailComposeVC(
        _ settingsViewModel: SettingsViewModelProtocol,
        recipients: [String]
    )
}
