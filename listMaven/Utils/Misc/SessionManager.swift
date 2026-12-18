import Foundation
import UIKit
import RealmSwift
import GoogleSignIn

protocol SessionManagerProtocol {
    static var shared: SessionManagerProtocol { get set }
    var sessionType: SessionType { get set }
    var userDefaults: MavenUserDefaultsProtocol { get set }
    var realmAppManager: RealmAppManagerProtocol { get }
    var showOverview: Bool { get }

    func updateSessionType(_ sessionType: SessionType)
    func setupForLocalSessionType()
    func setupforSetupAccountContext()
    func signUpUserEmailAuth(
        firstName: String?,
        email: String,
        password: String,
        completion: @escaping (Error?) -> Void
    )

    func logInUser(
        credentials: Credentials,
        completion: @escaping (Error?) -> Void
    )

    func logInUserViaGoogle(
        googleUser: GIDGoogleUser?,
        completion: @escaping (Error?) -> Void
    )

    func logInUserApple(
        _ token: Data?,
        name: String?,
        email: String?,
        completion: @escaping (Error?) -> Void
    )

    func logOutUser(completion: @escaping (Error?) -> Void)
    func overviewShown()
    func removeUser(completion: @escaping (Error?) -> Void)
}

enum SessionType: String {
    case signedIn
    case local
    case notSignedIn
}

class SessionManager: SessionManagerProtocol, MavenLoggerProtocol {
    // MARK: - Static Properties

    static var shared: SessionManagerProtocol = SessionManager()

    // MARK: - Inits

    private init() {
        guard FeatureFlags.realmEnabled else {
            self.sessionType = .local
            log(.info, message: "Realm not enabled, starting with session type \(self.sessionType.rawValue)")
            return
        }

        guard
            let sessionTypeStr = userDefaults.getObject(forKey: .sessionType) as? String,
            let sessionType = SessionType.init(rawValue: sessionTypeStr)
        else {
            sessionType = .notSignedIn
            userDefaults.setObject(sessionType.rawValue, forKey: .sessionType)
            return
        }

        switch sessionType {
        case .signedIn:
            self.sessionType = sessionType
            if realmAppManager.currentUserLoggedIn {
                realmAppManager.openRealmsForCurrentUser()
            } else {
                self.sessionType = .notSignedIn
            }
        case .notSignedIn:
            self.sessionType = sessionType
        case .local:
            self.sessionType = .local
        }

        log(.info, message: "Starting with session \(sessionType.rawValue)")
        realmAppManager.sessionManagerDelegate = self
    }

    // MARK: - Private properties

    private weak var appDelegate = UIApplication.shared.delegate as? AppDelegate

    // MARK: - Public properties

    var sessionType: SessionType

    var userDefaults: MavenUserDefaultsProtocol = MavenUserDefaults()

    var realmAppManager: RealmAppManagerProtocol = RealmAppManager.shared

    var showOverview: Bool {
        if self.sessionType == .local {
            return !userDefaults.getBool(forKey: .onboardingCompleted)
        }

        return false
    }

    // MARK: - Public methods

    func updateSessionType(_ sessionType: SessionType) {
        self.sessionType = sessionType
        userDefaults.setObject(sessionType.rawValue, forKey: .sessionType)
        log(.info, message: "Updated session type to \(sessionType.rawValue)")
    }

    func setupForLocalSessionType() {
        updateSessionType(.local)
        appDelegate?.goToHomeView()
    }

    func setupforSetupAccountContext() {
        updateSessionType(.notSignedIn)
        appDelegate?.goToWelcomeView()
    }

    func signUpUserEmailAuth(
        firstName: String? = nil,
        email: String,
        password: String,
        completion: @escaping (Error?) -> Void
    ) {
        realmAppManager.signUpUserEmailAuth(
            email: email,
            password: password) { error in
            guard error == nil else {
                self.updateSessionType(.notSignedIn)
                self.log(.error, message: error.toStringElseNil, error: error)
                completion(error)
                return
            }

            let credentials = Credentials.emailPassword(email: email, password: password)
            self.logInUser(credentials: credentials) { completion($0) }
        }
    }

    func logInUser(
        credentials: Credentials,
        completion: @escaping (Error?) -> Void
    ) {
        logInUserViaRealm(credentials: credentials, name: nil) { error in
            self.handleLoginResponse(error: error) { completion($0) }
        }
    }

    func logInUserViaGoogle(
        googleUser: GIDGoogleUser?,
        completion: @escaping (Error?) -> Void
    ) {
        realmAppManager.logInUserViaGoogle(googleUser: googleUser) { error in
            self.handleLoginResponse(error: error) { completion($0) }
        }
    }

    func logInUserApple(
        _ token: Data?,
        name: String?,
        email: String?,
        completion: @escaping (Error?) -> Void
    ) {
        realmAppManager.logInUserApple(token, name: name, email: email) { error in
            self.handleLoginResponse(error: error) { completion($0) }
        }
    }

    func logOutUser(completion: @escaping (Error?) -> Void) {
        realmAppManager.logOutCurrentUser { error in
            completion(error)
            if let error = error {
                self.log(.error, message: error.toString, error: error)
            }

            self.updateSessionType(.notSignedIn)
            self.runTaskAsync {
                self.appDelegate?.goToWelcomeView()
            }
        }
    }

    func overviewShown() {
        userDefaults.setObject(true, forKey: .onboardingCompleted)
    }

    func removeUser(completion: @escaping (Error?) -> Void) {
        realmAppManager.removeUser { error in
            completion(error)
            if let error = error {
                self.log(.error, message: error.toString, error: error)
            }

            self.updateSessionType(.notSignedIn)
            self.runTaskAsync {
                self.appDelegate?.goToWelcomeView()
            }
        }
    }

    // MARK: - Private methods

    private func logInUserViaRealm(
        credentials: Credentials,
        name: String?,
        completion: @escaping (Error?) -> Void
    ) {
        realmAppManager.logInUser(credentials: credentials, name: name) { error in
            completion(error)
        }
    }

    private func handleLoginResponse(
        error: Error?,
        completion: @escaping (Error?) -> Void
    ) {
        if let error = error {
            self.updateSessionType(.notSignedIn)
            self.log(.error, message: error.toString, error: error)
            completion(error)
            return
        }

        self.updateSessionType(.signedIn)
        completion(nil)
        self.runTaskAsync {
            self.appDelegate?.goToHomeView()
        }
    }

    private func runTaskAsync(block: @escaping () -> Void) {
        DispatchQueue.main.async {
            block()
        }
    }
}

// MARK: - ReamAppManagerSessionManagerDelegate

extension SessionManager: ReamAppManagerSessionManagerDelegate {
    func realmManagerRevokeCurrentSession(
        _ realmManager: RealmAppManagerProtocol
    ) {
        guard sessionType != .notSignedIn else {
            log(.info, message: "There is no current session. Ignoring request to revoke")
            return
        }

        updateSessionType(.notSignedIn)
        runTaskAsync {
            self.appDelegate?.goToWelcomeView()
        }
    }
}
