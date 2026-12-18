import Foundation
import RealmSwift

protocol RealmServiceProtocol {
    var realm: Realm? { get set }

    func openAsync(completion: @escaping (Error?) -> Void)
    func openSync() -> Error?
    func close(deleteFiles: Bool)

    func add(_ obj: Object) -> Error?
    func update(_ block: () -> Void) -> Error?
    func remove(_ obj: Object) -> Error?
    func observe<Element>(
        _ objects: Results<Element>?,
        _ block: @escaping (RealmCollectionChange<Results<Element>>) -> Void
    )
}

class RealmService: RealmServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(configuration: Realm.Configuration) {
        self.configuration = configuration
    }

    deinit {
        notificationTokens.forEach { $0?.invalidate() }
    }

    // MARK: - Private properties

    private let configuration: Realm.Configuration

    private var notificationTokens: [NotificationToken?] = []

    private enum RealmWriteAction: String {
        case add
        case update
        case delete
    }

    // MARK: - Public properties

    var realm: Realm?

    var partitionValue: String? {
        configuration.syncConfiguration?.partitionValue?.stringValue
    }

    // MARK: - Public Methods

    func openAsync(completion: @escaping (Error?) -> Void) {
        log(.info, message: "Async opening realm for partition \(partitionValue ?? "nil")")
        Realm.asyncOpen(configuration: configuration) { result in
            switch result {
            case let .failure(error):
                self.close(deleteFiles: true)
                self.log(.error, message: error.toString, error: error)
                completion(error)
            case let .success(openedRealm):
                self.realm = openedRealm
                completion(nil)
            }
        }
    }

    func openSync() -> Error? {
        do {
            log(.info, message: "Sync opening realm for partition \(partitionValue ?? "nil")")
            realm = try Realm(configuration: configuration)
            return nil
        } catch {
            self.close(deleteFiles: true)
            log(.error, message: error.toString, error: error)
            return error
        }
    }

    func close(deleteFiles: Bool) {
        log(.info, message: "Closing realm \(partitionValue ?? "")")
        realm?.invalidate()
        realm = nil
        notificationTokens.forEach { $0?.invalidate() }
        notificationTokens.removeAll()

        guard deleteFiles else {
            return
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            do {
                let deleteSuccess = try Realm.deleteFiles(for: self.configuration)
                self.logFileDeleteResult(deleteSuccess)
            } catch {
                self.log(.error, message: error.toString, error: error)
            }
        }
    }

    func add(_ obj: Object) -> Error? {
        do {
            logWriteAction(.add, data: obj.typeString)
            try realm?.safeWrite {
                realm?.add(obj)
            }
            return nil
        } catch {
            log(.error, message: error.toString, error: error)
            return error
        }
    }

    func update(_ block: () -> Void) -> Error? {
        logWriteAction(.update)
        do {
            try realm?.safeWrite { block() }
            return nil
        } catch {
            log(.error, message: error.toString, error: error)
            return error
        }
    }

    func remove(_ obj: Object) -> Error? {
        do {
            logWriteAction(.delete, data: obj.typeString)
            try realm?.safeWrite {
                realm?.delete(obj)
            }
            return nil
        } catch {
            log(.error, message: error.toString, error: error)
            return error
        }
    }

    func observe<Element>(
        _ objects: Results<Element>?,
        _ block: @escaping (RealmCollectionChange<Results<Element>>) -> Void
    ) {
        let notifToken = objects?.observe {
            block($0)
            self.logElementObserved(Element.self)
        }

        notificationTokens.append(notifToken)
    }

    // MARK: - Private methods

    private func logWriteAction(
        _ action: RealmWriteAction,
        data: String? = nil
    ) {
        var str = "issuing \(action) on realm \(partitionValue ?? "")"
        if let data = data {
            str.append(" with \(data)")
        }

        log(.debug, message: str)
    }

    private func logFileDeleteResult(_ deleteSuccess: Bool) {
        let suffix = deleteSuccess ? "successful" : "unsuccessful"
        log(.info, message: "File delete on realm \(partitionValue ?? "") was \(suffix)")
    }

    private func logElementObserved<Element>(_ element: Element.Type) {
        log(.debug, message: "\(element.self) observer invoked on realm \(partitionValue ?? "")")
    }
}
