import Foundation
import RealmSwift
import GoogleSignIn

protocol RealmAppManagerProtocol {
    typealias RealmServiceData = (listId: String, realmService: RealmServiceProtocol?)

    static var shared: RealmAppManagerProtocol { get set }
    var currentUserId: String? { get }
    var currentUserLoggedIn: Bool { get }
    var userRealmPartition: String? { get }
    var env: RealmEnvironment { get }
    var userRealmService: RealmService? { get set }
    var listRealmServices: [RealmServiceData] { get set }
    var listRealmDelegate: RealmManagerListRealmServiceDelegate? { get set }
    var sessionManagerDelegate: ReamAppManagerSessionManagerDelegate? { get set }

    func signUpUserEmailAuth(
        email: String,
        password: String,
        completion: @escaping (Error?) -> Void
    )

    func logInUser(
        credentials: Credentials,
        name: String?,
        completion: @escaping (Error?) -> Void
    )

    func logInUserApple(
        _ token: Data?,
        name: String?,
        email: String?,
        completion: @escaping (Error?) -> Void
    )

    func logInUserViaGoogle(
        googleUser: GIDGoogleUser?,
        completion: @escaping (Error?) -> Void
    )

    func logOutCurrentUser(
        completion: @escaping (Error?) -> Void
    )

    func removeUser(completion: @escaping (Error?) -> Void)

    func openRealmsForCurrentUser()

    func openListRealm(
        forListId: String,
        completion: @escaping ((String, RealmService?)?, Error?) -> Void
    )

    func listRemoved(withId listId: String) -> Error?

    func userListIdsUpdated(_ updatedlistIds: [String])
}

protocol RealmManagerListRealmServiceDelegate: AnyObject {
    func realmManager(
        _ realmManager: RealmAppManagerProtocol,
        observeNewlyAddedListWithId listId: String?
    )

    func realmManagerDelegateOutLists(
        _ realmManager: RealmAppManagerProtocol
    )
}

protocol ReamAppManagerSessionManagerDelegate: AnyObject {
    func realmManagerRevokeCurrentSession(
        _ realmManager: RealmAppManagerProtocol
    )
}

enum RealmAppManagerError: Error, Equatable {
    case logInError(RealmAppManagerLoginErrorType)
    case syncManagerError(String)
    case authError(String)
    case mongoFunctionError(String)
    case currentUserError(String)
    case realmOpenError(RealmOpenErrorType)
    case general(String)
}

enum RealmAppManagerLoginErrorType: Error, Equatable {
    case apple(String)
    case google(String)
    case general(String)
}

enum RealmOpenErrorType: Error, Equatable {
    case clientReset
    case general(String)
}

enum RealmEnvironment: String {
    case development
    case prod

    var realmAppId: String {
        switch self {
        case .development:
            return "listmaven-dev-iryoz"
        case .prod:
            return "listmaven-hvuts"
        }
    }
}

class RealmAppManager: RealmAppManagerProtocol, MavenLoggerProtocol {
    // MARK: - Singleton

    static var shared: RealmAppManagerProtocol = RealmAppManager()

    // MARK: - Static Methods

    static func createPartitonFor(
        _ partitonPrefix: PartitionPrefix,
        value: String
    ) -> String {
        partitonPrefix.rawValue + "=\(value)"
    }

    // MARK: - Enum

    enum PartitionPrefix: String {
        case user
        case list
    }

    // MARK: - Private properties

    private var badCurrentUserError: RealmAppManagerError {
        .currentUserError("Cannot get current user")
    }

    private var userRealmObjectTypes: [ObjectBase.Type] {
        [
            User.self,
            CategoryRLM.self,
            QuantityTypeRLM.self,
            AddedItemDataRLM.self,
            CategoryDataRLM.self,
            QuantityDataRLM.self
        ]
    }

    // MARK: - Public Properties

    var realmApp: App

    var currentUserId: String? {
        realmApp.currentUser?.id
    }

    var currentUserLoggedIn: Bool {
        guard let currentUser = realmApp.currentUser else {
            return false
        }

        return currentUser.state == .loggedIn || currentUser.isLoggedIn
    }

    var userRealmPartition: String? {
        guard let currentUserId = currentUserId else {
            let msg = "Cannot create user partition"
            let error = RealmAppManagerError.currentUserError(msg)
            log(.error, message: error.toString, error: error)
            return nil
        }

        return RealmAppManager.createPartitonFor(.user, value: currentUserId)
    }

    var env: RealmEnvironment = {
        #if DEBUG
        return .development
        #else
        return .prod
        #endif
    }()

    var userRealmService: RealmService?

    var listRealmServices: [RealmServiceData] = []

    weak var listRealmDelegate: RealmManagerListRealmServiceDelegate?

    weak var sessionManagerDelegate: ReamAppManagerSessionManagerDelegate?

    // MARK: - Init

    private init() {
        realmApp = App(id: env.realmAppId)
        observeSyncManagerErrors()
    }

    // MARK: - Public Methods

    func signUpUserEmailAuth(
        email: String,
        password: String,
        completion: @escaping (Error?) -> Void
    ) {
        realmApp.emailPasswordAuth.registerUser(email: email, password: password) { error in
            guard error == nil else {
                self.log(.error, message: error.toStringElseNil, error: error)
                completion(error)
                return
            }

            completion(nil)
        }
    }

    func logInUser(
        credentials: Credentials,
        name: String?,
        completion: @escaping (Error?) -> Void
    ) {
        realmApp.login(credentials: credentials) { result in
            switch result {
            case let .failure(error):
                self.log(.error, message: error.toString, error: error)
                let err = RealmAppManagerError.logInError(.general(error.toString))
                completion(err)
            case let .success(user):
                self.handleSuccessfulLogin(user: user, name: name, email: nil) { completion($0) }
            }
        }
    }

    func logInUserApple(
        _ token: Data?,
        name: String?,
        email: String?,
        completion: @escaping (Error?) -> Void
    ) {
        log(.info, message: "Logging in via Apple. name: \(name ?? ""), email: \(email ?? "")")
        guard let token = token?.asUTF8String else {
            let error = RealmAppManagerError.logInError(.apple("bad token"))
            log(.error, message: error.toString, error: error)
            completion(error)
            return
        }

        let credentials = Credentials.apple(idToken: token)
        realmApp.login(credentials: credentials) { result in
            switch result {
            case let .failure(error):
                let err = RealmAppManagerError.logInError(.apple(error.toString))
                self.log(.error, message: error.toString, error: error)
                completion(err)
            case let .success(user):
                self.handleSuccessfulLogin(user: user, name: name, email: email) { completion($0) }
            }
        }
    }

    func logInUserViaGoogle(
        googleUser: GIDGoogleUser?,
        completion: @escaping (Error?) -> Void
    ) {
        let name = googleUser?.profile?.name ?? ""
        let email = googleUser?.profile?.email ?? ""
        log(.info, message: "Logging in via Google. name: \(name), email: \(email)")
        guard
            let googleUser = googleUser,
            let token = googleUser.authentication.idToken
        else {
            let msg = "Cannot get auth token from user: \(String(describing: googleUser))"
            let error = RealmAppManagerError.logInError(.google(msg))
            log(.error, message: error.toString, error: error)
            completion(error)
            return
        }

        let credentials = Credentials.googleId(token: token)
        realmApp.login(credentials: credentials) { result in
            switch result {
            case let .failure(error):
                let err = RealmAppManagerError.logInError(.google(error.toString))
                self.log(.error, message: error.toString, error: error)
                completion(err)
            case let .success(user):
                let name = googleUser.profile?.givenName
                let email = googleUser.profile?.email
                self.handleSuccessfulLogin(user: user, name: name, email: email) { completion($0) }
            }
        }
    }

    func logOutCurrentUser(
        completion: @escaping (Error?) -> Void
    ) {
        log(.info, message: "Logging out user")
        guard let currentUser = realmApp.currentUser else {
            let msg = "Cannot log out user"
            let error = RealmAppManagerError.currentUserError(msg)
            log(.error, message: error.toString, error: error)
            completion(error)
            return
        }

        currentUser.logOut { error in
            guard error == nil else {
                self.log(.error, message: error.toStringElseNil, error: error)
                completion(error)
                return
            }

            self.cleanupRealmsForCurrentUser {
                completion(nil)
            }
        }
    }

    func removeUser(completion: @escaping (Error?) -> Void) {
        let user = realmApp.currentUser
        let userId = user?.id

        user?.functions.requestUserRemoval([]) { _, error in
            if let error = error {
                self.log(.error, message: error.toString, error: error)
            }
            MavenMixpanel.shared?.trackEvent(event: .account(.removed), data: userId)

            self.cleanupRealmsForCurrentUser(delete: true) {
                completion(error)
            }
        }
    }

    func openRealmsForCurrentUser() {
        openUserRealmSync()
        openListRealmsSync()
    }

    func openListRealm(
        forListId listId: String,
        completion: @escaping ((String, RealmService?)?, Error?) -> Void
    ) {
        guard
            let listRealmService = openListRealmSync(listId: listId)
        else {
            let msg = "Could not open list realm for list \(listId)"
            let error = RealmAppManagerError.realmOpenError(.general(msg))
            log(.error, message: error.toString, error: error)
            completion(nil, error)
            return
        }

        let realmServiceData = (listId, listRealmService)
        listRealmServices.append(realmServiceData)
        completion(realmServiceData, nil)
    }

    func listRemoved(withId listId: String) -> Error? {
        guard
            let index = listRealmServices.firstIndex(listId: listId)
        else {
            let error = RealmAppManagerError.general("Could not find list with id \(listId)")
            log(.error, message: error.toString, error: error)
            return error
        }

        listRealmServices[index].realmService?.close(deleteFiles: true)
        listRealmServices.remove(at: index)
        listRealmDelegate?.realmManagerDelegateOutLists(self)

        return nil
    }

    func userListIdsUpdated(_ updatedlistIds: [String]) {
        let existingListIds = listRealmServices.map { $0.listId }.asSet
        let addedListIds = updatedlistIds.asSet.getComplementOf(existingListIds)
        let removedListIds = existingListIds.getComplementOf(updatedlistIds.asSet)

        addedListIds.forEach {
            openRealmForNewList(withId: $0)
        }

        removedListIds.forEach {
            if let index = listRealmServices.firstIndex(listId: $0) {
                listRealmServices[index].realmService?.close(deleteFiles: true)
                listRealmServices.remove(at: index)
                listRealmDelegate?.realmManagerDelegateOutLists(self)
            }
        }
    }

    // MARK: - Private Methods

    private func observeSyncManagerErrors() {
        realmApp.syncManager.errorHandler = { error, _ in
            guard
                let syncError = error as? SyncError
            else {
                self.handleSyncManagerError(error)
                return
            }

            switch syncError.code {
            case .clientSessionError:
                self.handleSyncManagerError(error)
            case .clientResetError, .clientInternalError, .clientUserError:
                self.handleClientResetError(syncError)
            case .underlyingAuthError:
                self.handleSyncManagerError(error)
            case .permissionDeniedError:
                return
            @unknown default:
                return
            }
        }
    }

    private func handleSuccessfulLogin(
        user: RealmSwift.User,
        name: String?,
        email: String?,
        completion: @escaping (Error?) -> Void
    ) {
        self.openUserRealmAsync(user) { error in
            if let error = error {
                self.log(.error, message: error.toString, error: error)
                completion(error)
                return
            }

            let createUserError = self.createNewUserDocumentIfNeeded(user: user, name: name, email: email)
            if createUserError != nil {
                completion(createUserError)
            }

            self.openListRealmsAsync(currentUser: user) { err in
                completion(err)
            }
        }
    }

    private func cleanupRealmsForCurrentUser(
        delete: Bool = false,
        completion: (() -> Void)? = nil
    ) {
        DispatchQueue.main.async {
            self.cleanupUserRealm(delete: delete)
            self.cleanupListRealms(delete: delete)
            completion?()
        }
    }

    private func handleClientResetError(_ syncError: SyncError) {
        log(.info, message: "Encountered a client reset error, handling...")
        guard let (_, clientResetToken) = syncError.clientResetInfo() else {
            self.handleSyncManagerError(syncError)
            return
        }

        cleanupRealmsForCurrentUser(delete: true)
        SyncSession.immediatelyHandleError(
            clientResetToken,
            syncManager: self.realmApp.syncManager)

        logOutCurrentUser { _ in
            self.sessionManagerDelegate?.realmManagerRevokeCurrentSession(self)
        }
    }

    private func handleSyncManagerError(_ error: Error) {
        log(.info, message: "Encountered a sync manager error, handling...")
        let err = RealmAppManagerError.syncManagerError(error.toString)
        log(.error, message: err.toString, error: err)
        logOutCurrentUser { _ in
            self.cleanupRealmsForCurrentUser {
                self.sessionManagerDelegate?.realmManagerRevokeCurrentSession(self)
            }
        }
    }

    private func createNewUserDocumentIfNeeded(
        user: RealmSwift.User,
        name: String?,
        email: String?
    ) -> Error? {
        let objects = userRealmService?.realm?.objects(User.self)
        guard objects?.first(id: user.id) == nil else {
            return nil
        }

        let userObj = listMaven.User(
            id: user.id,
            partition: RealmAppManager.createPartitonFor(.user, value: user.id),
            username: email ?? "",
            firstName: name)

        // swiftlint:disable:next line_length
        log(.info, message: "Unable to find user custom object, creating one. Id: \(userObj._id), username: \(userObj.username)")

        return userRealmService?.add(userObj)
    }

    private func openRealmForNewList(withId listId: String) {
        openListRealmAsync(listId: listId) { error in
            if let error = error {
                self.log(.error, message: error.toString, error: error)
                return
            }

            self.listRealmDelegate?.realmManager(
                self,
                observeNewlyAddedListWithId: listId)
        }
    }

    private func openUserRealmSync() {
        guard userRealmService == nil else {
            log(.info, message: "User realm already exists. Not opening a new one")
            return
        }

        guard let currentUser = realmApp.currentUser else {
            let msg = "Cannot open realms for current user"
            let error = RealmAppManagerError.currentUserError(msg)
            log(.error, message: error.toString, error: error)
            return
        }

        guard let partition = userRealmPartition else {
            let msg = "Could not get userRealmPartition for user \(currentUser.id)"
            let error = RealmAppManagerError.general(msg)
            log(.error, message: error.toString, error: error)
            return
        }

        var config = currentUser.configuration(partitionValue: partition)
        config.objectTypes = userRealmObjectTypes
        let realmService = RealmService(configuration: config)
        if let error = realmService.openSync() {
            log(.error, message: error.toString, error: error)
            return
        }

        userRealmService = realmService
    }

    private func openListRealmsSync() {
        guard
            let currentUser = realmApp.currentUser,
            let objects = userRealmService?.realm?.objects(User.self),
            let user = objects.first(id: currentUser.id)
        else {
            let msg = "Cannot sync open list realms, unable to get current user"
            let error = RealmAppManagerError.currentUserError(msg)
            log(.error, message: error.toString, error: error)
            return
        }

        user.listIds.asArray.forEach { listId in
            let listRealm = openListRealmSync(listId: listId)
            let realmServiceData = (listId, listRealm)
            listRealmServices.append(realmServiceData)
        }
    }

    private func openListRealmSync(listId: String) -> RealmService? {
        guard let currentUser = realmApp.currentUser else {
            let msg = "Cannot sync open list realm, unable to get current user"
            let error = RealmAppManagerError.currentUserError(msg)
            log(.error, message: error.toString, error: error)
            return nil
        }

        let partition = RealmAppManager.createPartitonFor(.list, value: listId)
        var config = currentUser.configuration(partitionValue: partition)
        config.objectTypes = [ListRLM.self, ListItemRLM.self]

        let realmService = RealmService(configuration: config)
        if let error = realmService.openSync() {
            log(.error, message: error.toString, error: error)
            return nil
        }

        return realmService
    }

    private func openUserRealmAsync(
        _ user: RealmSwift.User,
        completion: @escaping (Error?) -> Void
    ) {
        let partitionValue = RealmAppManager.createPartitonFor(.user, value: user.id)
        var configuration = user.configuration(partitionValue: partitionValue)
        configuration.objectTypes = userRealmObjectTypes

        userRealmService = RealmService(configuration: configuration)
        userRealmService?.openAsync { error in
            if let error = error {
                let loginNSErrorCode = (error as NSError).code
                var err: RealmAppManagerError
                if loginNSErrorCode == 208 || loginNSErrorCode == 211 {
                    err = RealmAppManagerError.realmOpenError(.clientReset)
                } else {
                    let msg =
                    """
                    Unable to async open user realm for partition \(partitionValue)
                    loginNSErrorCode: \(loginNSErrorCode)
                    """
                    err = RealmAppManagerError.realmOpenError(.general(msg))
                }

                self.log(.error, message: err.toString, error: err)
                completion(err)
                return
            }

            completion(nil)
        }
    }

    private func openListRealmsAsync(
        currentUser: RealmSwift.User,
        completion: @escaping (Error?) -> Void
    ) {
        guard
            let objects = userRealmService?.realm?.objects(User.self),
            let user = objects.first(id: currentUser.id)
        else {
            let msg = "Cannot async open list realms, unable to get current user \(currentUser.id)"
            let error = RealmAppManagerError.currentUserError(msg)
            log(.error, message: error.toString, error: error)
            completion(error)
            return
        }

        let dispatchGroup = DispatchGroup()

        user.listIds.asArray.forEach { listId in
            dispatchGroup.enter()
            openListRealmAsync(listId: listId) { _ in
                dispatchGroup.leave()
            }
        }

        dispatchGroup.notify(queue: .main) {
            completion(nil)
        }
    }

    private func openListRealmAsync(
        listId: String,
        completion: @escaping (Error?) -> Void
    ) {
        let partition = RealmAppManager.createPartitonFor(.list, value: listId)
        guard
            var config = realmApp.currentUser?.configuration(partitionValue: partition)
        else {
            let msg = "Cannot async open list realm for id \(listId), unable to create config"
            let error = RealmAppManagerError.currentUserError(msg)
            log(.error, message: error.toString, error: error)
            completion(error)
            return
        }

        config.objectTypes = [ListRLM.self, ListItemRLM.self]
        let realmService = RealmService(configuration: config)

        realmService.openAsync { error in
            if let error = error {
                self.log(.error, message: error.toString, error: error)
                completion(error)
            } else {
                let realmServiceData = (listId, realmService)
                self.listRealmServices.append(realmServiceData)
                completion(nil)
            }
        }
    }

    private func cleanupUserRealm(delete: Bool) {
        userRealmService?.close(deleteFiles: delete)
        userRealmService = nil
    }

    private func cleanupListRealms(delete: Bool) {
        listRealmServices.forEach {
            $0.realmService?.close(deleteFiles: delete)
        }

        listRealmServices.removeAll()
    }
}

extension Array where Element == RealmAppManagerProtocol.RealmServiceData {
    // MARK: - Methods

    func first(listId: String?) -> Element? {
        first { $0.listId == listId }
    }

    func firstIndex(listId: String?) -> Int? {
        firstIndex { $0.listId == listId }
    }
}
