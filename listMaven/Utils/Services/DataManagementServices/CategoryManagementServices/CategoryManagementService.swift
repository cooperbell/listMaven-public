import Foundation

protocol CategoryManagementServiceProtocol {
    var storageContext: StorageContext { get set }
    var categoryRealmService: CategoryRealmServiceProtocol? { get set }
    var localStorageService: LocalCategoryStorageServiceProtocol { get set }
    var localDataExists: Bool { get }
    var delegate: CategoryManagementServiceDelegate? { get set }

    func getCategories() -> [Category]
    func getUserDefinedCategories() -> [String]
    func addCategory(
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    )
    
    func addCategory(
        _ category: Category
    ) -> Error?
    
    func updateCategory(
        id: String,
        name newName: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    )
    
    func removeCategory(
        id: String
    ) -> Error?

    func mergeLocalDataToRealm()
}

protocol CategoryManagementServiceDelegate: AnyObject {
    func categoryManagementService(
        _ categoryManagementService: CategoryManagementServiceProtocol,
        categoriesUpdated categories: [Category]
    )
}

enum CategoryManagementServiceError: Error {
    case notFoundError(String)
}

class CategoryManagementService: CategoryManagementServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        storageContext: StorageContext,
        categoryRealmService: CategoryRealmServiceProtocol? = nil
    ) {
        self.localStorageService = LocalCategoryStorageService()
        self.storageContext = storageContext

        localStorageService.delegate = self

        if storageContext == .remote {
            self.categoryRealmService = categoryRealmService ?? CategoryRealmService()
            self.categoryRealmService?.delegate = self
        }
    }

    // MARK: - Public Properties

    var storageContext: StorageContext

    var categoryRealmService: CategoryRealmServiceProtocol?

    var localStorageService: LocalCategoryStorageServiceProtocol

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    var localDataExists: Bool {
        !localStorageService.getCategories().isEmpty
    }

    weak var delegate: CategoryManagementServiceDelegate?

    // MARK: - Public Methods

    func getCategories() -> [Category] {
        switch storageContext {
        case .remote:
            return categoryRealmService?.getCategories() ?? []
        case .local:
            return localStorageService.getCategories()
        }
    }

    // DOF: Do not use
    // Used for a category data migration
    @available(*, deprecated, message: "use getCategories() instead")
    func getUserDefinedCategories() -> [String] {
        localStorageService.getUserDefinedCategories()
    }

    func addCategory(
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        let category = Category(
            uuid: mavenUtils.generateUUIDString(),
            name: name.sanitized,
            commonCategory: commonCategory)

        let error = addCategory(category)
        if let error = error {
            self.log(.error, message: error.toString, error: error)
            completion(nil, error)
        } else {
            completion(category, nil)
        }
    }

    func addCategory(
        _ category: Category
    ) -> Error? {
        switch storageContext {
        case .remote:
            return categoryRealmService?.addCategory(category)
        case .local:
            return localStorageService.addCategory(category)
        }
    }

    func updateCategory(
        id: String,
        name newName: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        var categories: [Category]?
        switch storageContext {
        case .remote:
            categories = categoryRealmService?.getCategories()
        case .local:
            categories = localStorageService.getCategories()
        }

        if let existingDupCategory = categories?.first(name: newName),
            existingDupCategory.uuid != id {
            if let error = handleRenameToExistingCategory(id: id) {
                log(.error, message: error.toString, error: error)
                completion(nil, error)
            } else {
                completion(existingDupCategory, nil)
            }
        } else {
            guard var existingCategory = categories?.first(id: id) else {
                let error = CategoryManagementServiceError.notFoundError(id)
                log(.error, message: error.toString, error: error)
                completion(nil, error)
                return
            }

            existingCategory.name = newName.sanitized
            existingCategory.commonCategory = commonCategory
            if let error = updateCategory(existingCategory) {
                log(.error, message: error.toString, error: error)
                completion(nil, error)
            } else {
                completion(existingCategory, nil)
            }
        }
    }

    func removeCategory(
        id: String
    ) -> Error? {
        var capturedError: Error?

        switch storageContext {
        case .remote:
            capturedError = categoryRealmService?.removeCategory(byId: id)
        case .local:
            capturedError = localStorageService.removeCategory(byId: id)
        }

        if let capturedError = capturedError {
            log(.error, message: capturedError.toString, error: capturedError)
            return capturedError
        } else {
           return nil
        }
    }

    func mergeLocalDataToRealm() {
        let localCategories = localStorageService.getCategories()
        localCategories.forEach {
            _ = categoryRealmService?.addCategory($0)
        }
    }

    // MARK: - Private methods

    private func handleRenameToExistingCategory(id: String) -> Error? {
        var capturedError: Error?

        switch storageContext {
        case .remote:
            capturedError = categoryRealmService?.removeCategory(byId: id)
        case .local:
            capturedError = localStorageService.removeCategory(byId: id)
        }

        return capturedError
    }

    private func updateCategory(_ category: Category) -> Error? {
        var capturedError: Error?

        switch storageContext {
        case .remote:
            capturedError = categoryRealmService?.updateCategory(category)
        case .local:
            capturedError = localStorageService.updateCategory(category)
        }

        return capturedError
    }
}

// MARK: - LocalCategoryStorageServiceDelegate

extension CategoryManagementService: LocalCategoryStorageServiceDelegate {
    func localCategoryStorageService(
        _ localCategoryStorageService: LocalCategoryStorageServiceProtocol,
        categoriesUpdated categories: [Category]
    ) {
        delegate?.categoryManagementService(
            self,
            categoriesUpdated: categories)
    }
}

// MARK: - CategoryRealmServiceDelegate

extension CategoryManagementService: CategoryRealmServiceDelegate {
    func categoryRealmService(
        _ categoryRealmService: CategoryRealmServiceProtocol,
        categoriesUpdated categories: [Category]
    ) {
        delegate?.categoryManagementService(
            self,
            categoriesUpdated: categories)
    }
}
