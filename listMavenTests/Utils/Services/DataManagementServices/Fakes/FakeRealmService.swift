import Foundation

@testable import listMaven
@testable import RealmSwift

class FakeRealmService: RealmServiceProtocol {
    init() {
        let identifier = "FakeRealmService"
        let config = Realm.Configuration(inMemoryIdentifier: identifier)
        realm = try! Realm(configuration: config)
    }

    var realm: Realm?

    var openAsyncCalled = false
    var openAsyncStubCompletion: Error?

    func openAsync(completion: @escaping (Error?) -> Void) {
        openAsyncCalled = true
        completion(openAsyncStubCompletion)
    }
    
    var openSyncCalled = false
    var openSyncStubReturn: Error?

    func openSync() -> Error? {
        openSyncCalled = true
        return openSyncStubReturn
    }

    var closeCapturedDeleteFilesParam: Bool?
    
    func close(deleteFiles: Bool) {
        closeCapturedDeleteFilesParam = deleteFiles
    }

    var addCapturedObjParam: Object?
    var addStubReturn: Error?

    func add(_ obj: Object) -> Error? {
        addCapturedObjParam = obj
        return addStubReturn
    }

    var updateCalled = false
    var updateStubReturn: Error?

    func update(_ block: () -> Void) -> Error? {
        updateCalled = true
        return updateStubReturn
    }

    var removeCapturedObjParam: Object?
    var removeStubReturn: Error?

    func remove(_ obj: Object) -> Error? {
        removeCapturedObjParam = obj
        return removeStubReturn
    }

    var observeCalled = false
    var observeCapturedElement: Any?
    var observeStubCompletion: Any?

    func observe<Element>(
        _ objects: Results<Element>?,
        _ block: @escaping (RealmCollectionChange<Results<Element>>) -> Void
    ) {
        observeCalled = true
        observeCapturedElement = Element.self
        // TODO: figure out how to invoke block()
    }

    func addObjects<Element: Object>(_ elements: [Element]) {
        try! realm?.write {
            elements.forEach {
                self.realm?.add($0)
            }
        }
    }
    
    // MARK: - Testing helper methods

    func addMockUser(
        id: String? = nil,
        partition: String? = nil,
        username: String? = nil,
        firstName: String? = nil,
        listIds: [String]? = nil,
        listOrder: [String]? = nil
    ) {
        let user = listMaven.User()
        user._id = id ?? "1234"
        user._partition = partition ?? "partition"
        user.username = username ?? "username"
        user.firstName = firstName
        try! realm?.write {
            self.realm?.add(user)

            user.listIds.append(objectsIn: listIds ?? [])
            user.listOrder.append(objectsIn: listOrder ?? [])
        }
    }
    
    func removeAllObjects() {
        try! realm?.write {
            self.realm?.deleteAll()
        }
    }
}
