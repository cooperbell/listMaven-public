import Foundation

@testable import listMaven
@testable import RealmSwift
import GoogleSignIn

class FakeSessionManager: SessionManagerProtocol {
    static var shared: SessionManagerProtocol = FakeSessionManager()
    
    var sessionType: SessionType = .notSignedIn
    
    var userDefaults: MavenUserDefaultsProtocol = FakeMavenUserDefaults()
    
    var realmAppManager: RealmAppManagerProtocol = FakeAppRealmManager()
    
    var stubShowOverview: Bool?

    var showOverview: Bool {
        stubShowOverview ?? false
    }
    
    var updateSessionTypeCapturedSessionTypeParam: SessionType?
    
    func updateSessionType(_ sessionType: SessionType) {
        updateSessionTypeCapturedSessionTypeParam = sessionType
    }
    
    var setupForLocalSessionTypeCalled = false

    func setupForLocalSessionType() {
        setupForLocalSessionTypeCalled = true
    }
    
    var setupforSetupAccountContextCalled = false

    func setupforSetupAccountContext() {
        setupforSetupAccountContextCalled = true
    }
    
    var signUpUserEmailAuthCapturedFirstNameParam: String?
    var signUpUserEmailAuthCapturedEmailParam: String?
    var signUpUserEmailAuthCapturedPasswordParam: String?
    var signUpUserEmailAuthStubCompetion: Error?

    func signUpUserEmailAuth(
        firstName: String?,
        email: String,
        password: String,
        completion: @escaping (Error?) -> Void
    ) {
        signUpUserEmailAuthCapturedFirstNameParam = firstName
        signUpUserEmailAuthCapturedEmailParam = email
        signUpUserEmailAuthCapturedPasswordParam = password
        completion(signUpUserEmailAuthStubCompetion)
    }
    
    var logInUserCapturedCredentialsParam: Credentials?
    var logInUserStubCompetion: Error?

    func logInUser(
        credentials: Credentials,
        completion: @escaping (Error?) -> Void
    ) {
        logInUserCapturedCredentialsParam = credentials
        completion(logInUserStubCompetion)
    }
    
    var logInUserAppleCapturedTokenParam: Data?
    var logInUserAppleCapturedNameParam: String?
    var logInUserAppleCapturedEmailParam: String?
    var logInUserAppleCapturedCompletion: Error?

    func logInUserApple(
        _ token: Data?,
        name: String?,
        email: String?,
        completion: @escaping (Error?) -> Void
    ) {
        logInUserAppleCapturedTokenParam = token
        logInUserAppleCapturedNameParam = name
        logInUserAppleCapturedEmailParam = email
        completion(logInUserAppleCapturedCompletion)
    }

    var logInUserViaGoogleCapturedGoogleUserParam: GIDGoogleUser?
    var logInUserViaGoogleStubCompletion: Error?

    func logInUserViaGoogle(
        googleUser: GIDGoogleUser?,
        completion: @escaping (Error?) -> Void
    ) {
        logInUserViaGoogleCapturedGoogleUserParam = googleUser
        completion(logInUserViaGoogleStubCompletion)
    }

    var logOutUserCalled = false
    var logOutUserStubCompletion: Error?

    func logOutUser(completion: @escaping (Error?) -> Void) {
        logOutUserCalled = true
        completion(logOutUserStubCompletion)
    }
    
    var overviewShownCalled = false

    func overviewShown() {
        overviewShownCalled = true
    }

    var removeUserCalled = false
    var removeUserStubCompletion: Error?
    
    func removeUser(completion: @escaping (Error?) -> Void) {
        removeUserCalled = true
        completion(removeUserStubCompletion)
    }
}
