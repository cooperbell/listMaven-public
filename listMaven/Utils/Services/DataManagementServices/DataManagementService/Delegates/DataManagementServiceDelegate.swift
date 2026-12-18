import Foundation

protocol DataManagementServiceDelegate: AnyObject {
    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        allListsUpdated lists: [List]
    )

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        listOrderUpdated listOrder: [String]
    )

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        categoriesUpdated categories: [Category]
    )

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        quantityTypesUpdated: [QuantityType]
    )

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        firstNameUpdated firstName: String
    )
}
