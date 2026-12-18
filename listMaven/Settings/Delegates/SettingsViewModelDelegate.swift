import Foundation

protocol SettingsViewModelDelegate: AnyObject {
    func settingsViewModelGetUserProfileData(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> (userName: String?, email: String?)

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        updateUserName userName: String
    ) -> Error?

    func settingsViewModelDeleteAllItemsHistory(
        _ settingsViewModel: SettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    )

    func settingsViewModelDeleteAllLists(
        _ settingsViewModel: SettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    )

    func settingsViewModelGetItemSortingDefault(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> List.ItemSortStyle

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        setItemSortingDefault: List.ItemSortStyle
    ) -> Error?

    func settingsViewModelGetCategorySortingDefault(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> List.CategorySortStyle

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        setCategorySortingDefault: List.CategorySortStyle
    ) -> Error?

    func settingsViewModelCanUserUploadLocalData(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> Bool

    func settingsViewModelUploadLocalData(
        _ settingsViewModel: SettingsViewModelProtocol,
        completion: @escaping () -> Void
    )

    func settingsViewModelGetAllCategories(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> [Category]

    func settingsViewModelAddCategory(
        _ settingsViewModel: SettingsViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    )

    func settingsViewModelUpdateCategory(
        _ settingsViewModel: SettingsViewModelProtocol,
        id: String,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Error?) -> Void
    )

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        removeCategory category: Category
    ) -> Error?

    func settingsViewModelGetQuantityTypes(
        _ settingsViewModel: SettingsViewModelProtocol
    ) -> [QuantityType]

    func settingsViewModelAddType(
        _ settingsViewModel: SettingsViewModelProtocol,
        name: String
    ) -> (newType: QuantityType?, error: Error?)

    func settingsViewModelUpdateQuantityTypeName(
        _ settingsViewModel: SettingsViewModelProtocol,
        uuid: String,
        newName: String
    ) -> Error?

    func settingsViewModelRemoveQuantityType(
        _ settingsViewModel: SettingsViewModelProtocol,
        uuid: String
    ) -> Error?
}
