import Foundation
import RealmSwift

class QuantityTypeRealmService: QuantityTypeStorageServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        realmService: RealmServiceProtocol? = nil
    ) {
        self.realmService = realmService ?? RealmAppManager.shared.userRealmService
        setupObserver()
    }

    // MARK: - Public Properties

    var realmAppManager: RealmAppManagerProtocol = RealmAppManager.shared

    var realmService: RealmServiceProtocol?

    var realmQuantityTypes: Results<QuantityTypeRLM>?

    weak var delegate: QuantityTypeStorageServiceDelegate?

    // MARK: - Public Methods

    func getAll() -> [QuantityType] {
        realmQuantityTypes?.asNativeArray ?? []
    }

    func add(_ quantityType: QuantityType) -> Error? {
        guard
            let categoriesRealmPartition = realmAppManager.userRealmPartition,
            let rlmObj = QuantityTypeRLM(
                quantityType: quantityType,
                partition: categoriesRealmPartition)
        else {
            let msg = "Unable to get partition or realm object for quantityType \(quantityType)"
            let error = CategoryRealmServiceError.generalError(msg)
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService?.add(rlmObj)
    }

    func updateName(uuid: String, newName: String) -> (updatedType: QuantityType?, error: Error?) {
        guard
            let rlmObj = realmQuantityTypes?.asArray.first(id: uuid)
        else {
            let error = CategoryRealmServiceError.notFoundError(uuid)
            log(.error, message: error.toString, error: error)
            return (updatedType: nil, error: error)
        }

        let error = realmService?.update {
            rlmObj.name = newName
        }

        return (updatedType: QuantityType(rlmObj), error: error)
    }

    func remove(uuid: String) -> Error? {
        guard
            let rlmObj = realmQuantityTypes?.asArray.first(id: uuid)
        else {
            let error = CategoryRealmServiceError.notFoundError(uuid)
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService?.remove(rlmObj)
    }

    // MARK: - Private methods

    private func setupObserver() {
        realmQuantityTypes = realmService?.realm?.objects(QuantityTypeRLM.self)
        realmService?.observe(realmQuantityTypes) {
            self.handleChanges($0)
        }
    }

    private func handleChanges(
        _ changes: RealmCollectionChange<Results<QuantityTypeRLM>>
    ) {
        switch changes {
        case let .error(changeError):
            let error = CategoryRealmServiceError.observeError(changeError.toString)
            log(.error, message: error.toString, error: error)
        default:
            delegateOutNewData()
        }
    }

    private func delegateOutNewData() {
        let types = realmQuantityTypes?.asNativeArray ?? []
        delegate?.quantityTypeStorageService(self, typesUpdated: types)
    }
}
