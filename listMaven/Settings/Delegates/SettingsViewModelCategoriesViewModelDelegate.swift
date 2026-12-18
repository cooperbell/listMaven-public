import Foundation

protocol SettingsViewModelCategoriesViewModelDelegate: AnyObject {
    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        categoriesUpdated categories: [Category]
    )
}
