import Foundation

protocol SettingsViewModelManageAccountViewDelegate: AnyObject {
    func settingsViewModelUserNameUpdated(
        _ settingsViewModel: SettingsViewModelProtocol
    )
}
