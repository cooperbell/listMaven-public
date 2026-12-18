import Foundation

protocol AllListsViewModelSettingsViewModelDelegate: AnyObject {
    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        categoriesUpdated categories: [Category]
    )

    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        quantityTypesUpdated: [QuantityType]
    )

    func allListsViewModelUserNameUpdated(
        _ allListsViewModel: AllListsViewModelProtocol
    )

    func allListsViewModelUpdateColorScheme(
        _ allListsViewModel: AllListsViewModelProtocol
    )
}
