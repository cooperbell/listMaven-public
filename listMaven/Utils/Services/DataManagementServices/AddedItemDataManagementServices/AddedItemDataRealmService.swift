import Foundation
import RealmSwift

protocol AddedItemDataRealmServiceProtocol {
    var realmService: RealmServiceProtocol? { get set }
    var delegate: AddedItemDataRealmServiceDelegate? { get set }

    func getAddedItemData() -> [AddedItemData]
    func saveAddedItemData(_ addedItemData: AddedItemData) -> Error?
    func updateAddedItemData(_ addedItemData: AddedItemData) -> Error?
    func removeAddedItemData(name: String) -> Error?
    func removeAllAddedItemData() -> Error?
}

protocol AddedItemDataRealmServiceDelegate: AnyObject {
    func addedItemDataRealmService(
        _ addedItemDataRealmService: AddedItemDataRealmServiceProtocol,
        addedItemDataUpdated addedItemData: [AddedItemData]
    )
}

enum AddedItemDataRealmServiceError: Error {
    case observeError(String?)
    case objectConversionError(String?)
    case notFoundError(String?)
    case generalError(String?)
}

class AddedItemDataRealmService: AddedItemDataRealmServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(realmService: RealmServiceProtocol? = nil) {
        self.realmService = realmService ?? RealmAppManager.shared.userRealmService
        setupAddedItemDataObserver()
    }

    // MARK: - Public properties

    var realmService: RealmServiceProtocol?

    var realmAddedItemData: Results<AddedItemDataRLM>?

    weak var delegate: AddedItemDataRealmServiceDelegate?

    // MARK: - Public methods

    func getAddedItemData() -> [AddedItemData] {
        realmAddedItemData?.asArray.map { AddedItemData($0) } ?? []
    }

    func saveAddedItemData(
        _ addedItemData: AddedItemData
    ) -> Error? {
        guard
            let partition = RealmAppManager.shared.userRealmPartition,
            let rlmObj = AddedItemDataRLM(
                addedItemData,
                partition: partition)
        else {
            let msg = "Cannot convert addedItemData to realm object"
            let error = AddedItemDataRealmServiceError.objectConversionError(msg)
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService?.add(rlmObj)
    }

    func updateAddedItemData(
        _ addedItemData: AddedItemData
    ) -> Error? {
        guard
            let rlmObj = realmAddedItemData?.asArray.first(name: addedItemData.name)
        else {
            let error = getNotFoundByNameError(addedItemData.name)
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService?.update {
            rlmObj.overwriteFrom(addedItemData)
        }
    }

    func removeAddedItemData(name: String) -> Error? {
        guard let rlmObj = realmAddedItemData?.asArray.first(name: name) else {
            let error = getNotFoundByNameError(name)
            log(.error, message: error.toString, error: error)
            return error
        }

        return realmService?.remove(rlmObj)
    }

    func removeAllAddedItemData() -> Error? {
        var error: Error?
        realmAddedItemData?.asArray.forEach { error = realmService?.remove($0) }

        return error
    }

    // MARK: - Private methods

    private func setupAddedItemDataObserver() {
        realmAddedItemData = realmService?.realm?.objects(AddedItemDataRLM.self)
        realmService?.observe(realmAddedItemData) { changes in
            switch changes {
            case let .error(error):
                let err = AddedItemDataRealmServiceError.observeError(error.toString)
                self.log(.error, message: err.toString, error: err)
            default:
                self.delegateOutAddedItemData()
            }
        }
    }

    private func delegateOutAddedItemData() {
        let addedItemData = realmAddedItemData?.asArray.map { AddedItemData($0) } ?? []
        delegate?.addedItemDataRealmService(
            self,
            addedItemDataUpdated: addedItemData)
    }

    private func getNotFoundByNameError(
        _ name: String?
    ) -> AddedItemDataRealmServiceError {
        let msg = "Cannot find realm object for addedItemData name \(String(describing: name))"
        return AddedItemDataRealmServiceError.notFoundError(msg)
    }
}
