import Foundation

protocol SettingsViewModelQuantityTypesViewModelDelegate: AnyObject {
    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        quantityTypesUpdated: [QuantityType]
    )
}
