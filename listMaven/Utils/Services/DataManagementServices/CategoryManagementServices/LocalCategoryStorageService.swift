import Foundation

protocol LocalCategoryStorageServiceProtocol {
    var fileManagerService: FileManagerServiceProtocol { get set }
    var delegate: LocalCategoryStorageServiceDelegate? { get set }

    func getCategories() -> [Category]
    func getUserDefinedCategories() -> [String]
    func addCategory(_ category: Category) -> Error?
    func updateCategory(_ category: Category) -> Error?
    func removeCategory(byId uuid: String) -> Error?
}

protocol LocalCategoryStorageServiceDelegate: AnyObject {
    func localCategoryStorageService(
        _ localCategoryStorageService: LocalCategoryStorageServiceProtocol,
        categoriesUpdated categories: [Category]
    )
}

enum LocalCategoryStorageServiceError: Error {
    case general(String)
    case notFoundError(String?)
}

class LocalCategoryStorageService: LocalCategoryStorageServiceProtocol, MavenLoggerProtocol {
    // MARK: - Private Properties

    private enum Filename: String {
        case categories
        case oldCategories = "userDefinedCategories"
    }

    // MARK: - Public Properties

    var fileManagerService: FileManagerServiceProtocol = FileManagerService.shared

    weak var delegate: LocalCategoryStorageServiceDelegate?

    // MARK: - Public methods

    func getCategories() -> [Category] {
        getCategoriesFromDisk()
    }

    func getUserDefinedCategories() -> [String] {
        let response = getDataFromFile(.oldCategories, as: [String].self)
        guard
            response.error == nil,
            let categories = response.data
        else {
            return []
        }

        return categories
    }

    func addCategory(_ category: Category) -> Error? {
        var categories = getCategoriesFromDisk()
        guard
            !categories.contains(name: category.name),
            !categories.contains(id: category.uuid)
        else {
            let msg = "Category \(category) already exists by uuid or name. Not adding."
            log(.info, message: msg)
            return nil
        }

        categories.append(category)
        if let error = storeCategoriesToDisk(categories) {
            log(.error, message: error.toString, error: error)
            return error
        }

        delegateOutCategories()
        return nil
    }

    func updateCategory(_ category: Category) -> Error? {
        var categories = getCategoriesFromDisk()

        guard
            let index = categories.firstIndexOf(id: category.uuid)
        else {
            let error = getNotFoundError(category.uuid)
            log(.error, message: error.toString, error: error)
            return error
        }

        categories[index] = category

        if let error = storeCategoriesToDisk(categories) {
            log(.error, message: error.toString, error: error)
            return error
        }

        delegateOutCategories()
        return nil
    }

    func removeCategory(
        byId uuid: String
    ) -> Error? {
        var categories = getCategoriesFromDisk()
        guard let index = categories.firstIndexOf(id: uuid) else {
            let error = getNotFoundError(uuid)
            log(.error, message: error.toString, error: error)
            return error
        }

        categories.remove(at: index)

        if let error = storeCategoriesToDisk(categories) {
            log(.error, message: error.toString, error: error)
            return error
        }

        delegateOutCategories()
        return nil
    }

    // MARK: - Private methods

    private func getCategoriesFromDisk() -> [Category] {
        let response = getDataFromFile(.categories, as: [Category].self)

        if let error = response.error {
            log(.error, message: error.toString, error: error)
            return []
        }

        return response.data ?? []
    }

    private func storeCategoriesToDisk(
        _ categories: [Category]
    ) -> Error? {
        saveDataToFile(categories, fileName: .categories)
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

    private func delegateOutCategories() {
        let categories = getCategoriesFromDisk()
        delegate?.localCategoryStorageService(
            self,
            categoriesUpdated: categories)
    }

    private func getNotFoundError(_ id: String?) -> LocalCategoryStorageServiceError {
        .notFoundError(id)
    }
}
