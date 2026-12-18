import Foundation
import RealmSwift

protocol CategoryRealmServiceProtocol {
    var realmService: RealmServiceProtocol? { get set }
    var delegate: CategoryRealmServiceDelegate? { get set }

    func getCategories() -> [Category]
    func addCategory(_ category: Category) -> Error?
    func updateCategory(_ category: Category) -> Error?
    func removeCategory(byId uuid: String) -> Error?
}

protocol CategoryRealmServiceDelegate: AnyObject {
    func categoryRealmService(
        _ categoryRealmService: CategoryRealmServiceProtocol,
        categoriesUpdated categories: [Category]
    )
}

enum CategoryRealmServiceError: Error {
    case realmOpenError(String?)
    case observeError(String?)
    case notFoundError(String?)
    case generalError(String?)
}

class CategoryRealmService: CategoryRealmServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        realmService: RealmServiceProtocol? = nil
    ) {
        self.realmService = realmService ?? RealmAppManager.shared.userRealmService
        setupCategoriesObserver()
    }

    // MARK: - Public Properties

    var realmAppManager: RealmAppManagerProtocol = RealmAppManager.shared

    var realmService: RealmServiceProtocol?

    var realmCategories: Results<CategoryRLM>?

    weak var delegate: CategoryRealmServiceDelegate?

    // MARK: - Public Methods

    func getCategories() -> [Category] {
        realmCategories?.asArray.map { Category($0) } ?? []
    }

    func addCategory(_ category: Category) -> Error? {
        guard
            let realmCategories = realmCategories,
            !realmCategories.contains(name: category.name),
            !realmCategories.contains(id: category.uuid)
        else {
            let msg = "Category \(category) already exists by uuid or name. Not adding."
            log(.info, message: msg)
            return nil
        }

        guard
            let categoriesRealmPartition = realmAppManager.userRealmPartition,
            let rlmObj = CategoryRLM(
                category: category,
                partition: categoriesRealmPartition)
        else {
            let msg = "Unable to get partition or realm object for category \(category)"
            let error = CategoryRealmServiceError.generalError(msg)
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService?.add(rlmObj)
    }

    func updateCategory(_ category: Category) -> Error? {
        guard
            let rlmObj = realmCategories?.asArray.first(id: category.uuid)
        else {
            let error = CategoryRealmServiceError.notFoundError(category.uuid)
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService?.update {
            rlmObj.overwriteFrom(category)
        }
    }

    func removeCategory(byId uuid: String) -> Error? {
        guard
            let rlmObj = realmCategories?.asArray.first(id: uuid)
        else {
            let error = CategoryRealmServiceError.notFoundError(uuid)
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService?.remove(rlmObj)
    }

    // MARK: - Private properties

    private func setupCategoriesObserver() {
        realmCategories = realmService?.realm?.objects(CategoryRLM.self)
        realmService?.observe(realmCategories) {
            self.handleChanges($0)
        }
    }

    private func handleChanges(
        _ changes: RealmCollectionChange<Results<CategoryRLM>>
    ) {
        switch changes {
        case let .error(changeError):
            let error = CategoryRealmServiceError.observeError(changeError.toString)
            log(.error, message: error.toString, error: error)
        default:
            delegateOutCategories()
        }
    }

    private func delegateOutCategories() {
        let categories = realmCategories?.asCategoryArray ?? []
        delegate?.categoryRealmService(
            self,
            categoriesUpdated: categories)
    }
}
