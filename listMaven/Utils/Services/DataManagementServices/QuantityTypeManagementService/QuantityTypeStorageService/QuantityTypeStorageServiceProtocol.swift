import Foundation

protocol QuantityTypeStorageServiceProtocol {
    var delegate: QuantityTypeStorageServiceDelegate? { get set }

    func getAll() -> [QuantityType]
    func add(_ quantityType: QuantityType) -> Error?
    func updateName(uuid: String, newName: String) -> (updatedType: QuantityType?, error: Error?)
    func remove(uuid: String) -> Error?
}

protocol QuantityTypeStorageServiceDelegate: AnyObject {
    func quantityTypeStorageService(
        _ quantityTypeStorageService: QuantityTypeStorageServiceProtocol,
        typesUpdated: [QuantityType]
    )
}
