import Foundation

class LocalQuantityTypeStorageService: QuantityTypeStorageServiceProtocol, MavenLoggerProtocol {
    // MARK: - Private Properties

    private enum Filename: String {
        case quantityTypes
    }

    // MARK: - Public Properties

    var fileManagerService: FileManagerServiceProtocol = FileManagerService.shared

    weak var delegate: QuantityTypeStorageServiceDelegate?

    // MARK: - Public Properties

    func getAll() -> [QuantityType] {
        let response = getDataFromFile(.quantityTypes, as: [QuantityType].self)

        if let error = response.error {
            log(.error, message: error.toString, error: error)
            return []
        }

        return response.data ?? []
    }

    func add(_ quantityType: QuantityType) -> Error? {
        var types = getAll()

        guard
            !types.contains(where: { $0.name == quantityType.name })
        else {
            let msg = "Quantity Type \(quantityType) already exists by. Not adding."
            log(.info, message: msg)
            return nil
        }

        types.append(quantityType)
        if let error = saveDataToFile(types, fileName: .quantityTypes) {
            log(.error, message: error.toString, error: error)
            return error
        }

        delegateOutNewData()
        return nil
    }

    func updateName(uuid: String, newName: String) -> (updatedType: QuantityType?, error: Error?) {
        var types = getAll()

        guard
            let index = types.firstIndexOf(id: uuid)
        else {
            let error = LocalCategoryStorageServiceError.notFoundError(uuid)
            log(.error, message: error.toString, error: error)
            return (updatedType: nil, error: error)
        }

        types[index].name = newName

        if let error = saveDataToFile(types, fileName: .quantityTypes) {
            log(.error, message: error.toString, error: error)
            return (updatedType: nil, error: error)
        }

        delegateOutNewData()
        return (updatedType: types[index], error: nil)
    }

    func remove(uuid: String) -> Error? {
        var types = getAll()

        guard
            let index = types.firstIndexOf(id: uuid)
        else {
            let error = LocalCategoryStorageServiceError.notFoundError(uuid)
            log(.error, message: error.toString, error: error)
            return error
        }

        types.remove(at: index)

        if let error = saveDataToFile(types, fileName: .quantityTypes) {
            log(.error, message: error.toString, error: error)
            return error
        }

        delegateOutNewData()
        return nil
    }

    // MARK: - Private Methods

    private func getDataFromFile<T: Decodable>(
        _ fileName: Filename,
        as type: T.Type
    ) -> (data: T?, error: Error?) {
        do {
            let data = try fileManagerService.retrieve(
                fileName.rawValue,
                as: type)
            return (data, nil)
        } catch {
            log(.error, message: error.toString, error: error)
            return (nil, error)
        }
    }

    private func saveDataToFile<T: Encodable>(
        _ data: T,
        fileName: Filename
    ) -> Error? {
        do {
            try fileManagerService.store(
                data,
                toDirectory: nil,
                withName: fileName.rawValue,
                withExtension: nil)
            return nil
        } catch {
            log(.error, message: error.toString, error: error)
            return error
        }
    }

    private func delegateOutNewData() {
        let types = getAll()
        delegate?.quantityTypeStorageService(self, typesUpdated: types)
    }
}
