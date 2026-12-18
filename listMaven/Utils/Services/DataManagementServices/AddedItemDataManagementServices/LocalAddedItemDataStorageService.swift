import Foundation

protocol LocalAddedItemDataStorageServiceProtocol {
    var fileManagerService: FileManagerServiceProtocol { get set }

    func getAddedItemData() -> [AddedItemData]

    func saveAddedItemData(
        _ addedItemData: [AddedItemData]
    ) -> Error?

    func removeAddedItemData(
        name: String
    ) -> Error?

    func removeAllAddedItemData() -> Error?
}

class LocalAddedItemDataStorageService: LocalAddedItemDataStorageServiceProtocol, MavenLoggerProtocol {
    // MARK: - Private properties

    private enum Filename: String {
        case addedItemData
        case allItemNamesHistory
    }

    // MARK: - Public properties

    var fileManagerService: FileManagerServiceProtocol = FileManagerService.shared

    // MARK: - Public methods

    func getAddedItemData() -> [AddedItemData] {
        let response = getAddedItemDataFromFile()
        guard
            response.1 == nil,
            let addedItemData = response.0
        else {
            return []
        }
        return addedItemData
    }

    func saveAddedItemData(
        _ addedItemData: [AddedItemData]
    ) -> Error? {
        saveDataToFile(addedItemData, fileName: .addedItemData)
    }

    func removeAddedItemData(
        name: String
    ) -> Error? {
        let response = getAddedItemDataFromFile()
        guard
            response.1 == nil,
            var addedItemData = response.0,
            let index = addedItemData.firstIndex(where: { $0.name?.sanitized == name.sanitized })
        else {
            return nil
        }

        addedItemData.remove(at: index)
        return saveAddedItemDataToFile(addedItemData)
    }

    func removeAllAddedItemData() -> Error? {
        removeDataFromFile(fileName: .addedItemData)
    }

    // MARK: - Private functions

    private func getAddedItemDataFromFile() -> (data: [AddedItemData]?, error: Error?) {
        do {
            if try !fileManagerService.fileExists(Filename.addedItemData.rawValue) {
                _ = saveDataToFile([AddedItemData](), fileName: .addedItemData)
                return ([], nil)
            } else {
                return getDataFromFile(.addedItemData, as: [AddedItemData].self)
            }
        } catch {
            log(.error, message: error.toString, error: error)
            _ = saveDataToFile([AddedItemData](), fileName: .addedItemData)
            return ([], nil)
        }
    }

    private func saveAddedItemDataToFile(_ data: [AddedItemData]) -> Error? {
        saveDataToFile(data, fileName: .addedItemData)
    }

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

    private func removeDataFromFile(fileName: Filename) -> Error? {
        do {
            try fileManagerService.remove(
                fromDirectory: nil,
                fileName: fileName.rawValue,
                withExtension: nil)
            return nil
        } catch {
            log(.error, message: error.toString, error: error)
            return error
        }
    }
}
