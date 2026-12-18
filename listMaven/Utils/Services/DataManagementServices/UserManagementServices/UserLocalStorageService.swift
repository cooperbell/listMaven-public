import Foundation

protocol UserLocalStorageServiceProtocol {
    var delegate: UserLocalStorageServiceDelegate? { get set }

    func getListsOrder() -> (listOrder: [String]?, error: Error?)
    func updateListsOrder(_ order: [String]) -> Error?
}

protocol UserLocalStorageServiceDelegate: AnyObject {
    func userLocalStorageService(
        _ userLocalStorageService: UserLocalStorageServiceProtocol,
        listOrderUpdated listOrder: [String]
    )
}

class UserLocalStorageService: UserLocalStorageServiceProtocol, MavenLoggerProtocol {
    // MARK: - Private enum

    private enum Filename: String {
        case listsOrder
    }

    // MARK: - Public Properties

    var fileManagerService: FileManagerServiceProtocol = FileManagerService.shared

    weak var delegate: UserLocalStorageServiceDelegate?

    // MARK: - Public Methods

    func getListsOrder() -> (listOrder: [String]?, error: Error?) {
        let response = getDataFromFile(.listsOrder, as: [String].self)
        return (response.data, response.error)
    }

    func updateListsOrder(_ order: [String]) -> Error? {
        let error = saveDataToFile(order, fileName: .listsOrder)

        if let error = error {
            log(.error, message: error.toString, error: error)
            return error
        }

        let listsOrder = getListsOrder().listOrder ?? []
        delegate?.userLocalStorageService(self, listOrderUpdated: listsOrder)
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
}
