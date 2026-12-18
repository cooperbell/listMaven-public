import Foundation

protocol QuantityTypeManagementServiceProtocol {
    var delegate: QuantityTypeManagementServiceDelegate? { get set }

    func getQuantityTypes() -> [QuantityType]
    func add(name: String) -> (newType: QuantityType?, error: Error?)
    func update(uuid: String, newName: String) -> (updatedType: QuantityType?, error: Error?)
    func remove(uuid: String) -> Error?
}

protocol QuantityTypeManagementServiceDelegate: AnyObject {
    func quantityTypeManagementService(
        _ quantityTypeManagementService: QuantityTypeManagementServiceProtocol,
        typesUpdated: [QuantityType]
    )
}

// MARK: - Public Properties

class QuantityTypeManagementService: QuantityTypeManagementServiceProtocol {
    // MARK: - Init

    init(storageContext: StorageContext) {
        storageService = storageContext == .local ? LocalQuantityTypeStorageService() : QuantityTypeRealmService()
        storageService.delegate = self
    }

    // MARK: - Public Properties

    var storageService: QuantityTypeStorageServiceProtocol

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    weak var delegate: QuantityTypeManagementServiceDelegate?

    // MARK: - Public Methods

    func getQuantityTypes() -> [QuantityType] {
        storageService.getAll()
    }

    func add(name: String) -> (newType: QuantityType?, error: Error?) {
        let quantityType = QuantityType(
            uuid: mavenUtils.generateUUIDString(),
            name: name)

        if let error = storageService.add(quantityType) {
            return (newType: nil, error: error)
        }

        return (newType: quantityType, error: nil)
    }

    func update(uuid: String, newName: String) -> (updatedType: QuantityType?, error: Error?) {
        storageService.updateName(uuid: uuid, newName: newName)
    }

    func remove(uuid: String) -> Error? {
        storageService.remove(uuid: uuid)
    }
}

// MARK: - QuantityTypeStorageServiceDelegate

extension QuantityTypeManagementService: QuantityTypeStorageServiceDelegate {
    func quantityTypeStorageService(
        _ quantityTypeStorageService: QuantityTypeStorageServiceProtocol,
        typesUpdated types: [QuantityType]
    ) {
        delegate?.quantityTypeManagementService(self, typesUpdated: types)
    }
}
