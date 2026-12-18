import Foundation

@testable import listMaven
@testable import RealmSwift
import GoogleSignIn

class FakeAppRealmManager: RealmAppManagerProtocol {
    static var shared: RealmAppManagerProtocol = FakeAppRealmManager()
      
    var stubCurrentUserId: String?

    var currentUserId: String? { stubCurrentUserId }

    var stubCurrentUserLoggedIn: Bool?

    var currentUserLoggedIn: Bool {
        stubCurrentUserLoggedIn ?? false
    }

    var env: RealmEnvironment = .development

    var userRealmPartition: String?
        
    var userRealmService: RealmService?
    
    var listRealmServices: [RealmServiceData] = []

    var listRealmDelegate: RealmManagerListRealmServiceDelegate?
    
    var sessionManagerDelegate: ReamAppManagerSessionManagerDelegate?

    var signUpUserEmailAuthCapturedEmailParam: String?
    var signUpUserEmailAuthCapturedPasswordParam: String?
    var signUpUserEmailAuthStubCompletion: Error?

    func signUpUserEmailAuth(
        email: String,
        password: String,
        completion: @escaping (Error?) -> Void
    ) {
        signUpUserEmailAuthCapturedEmailParam = email
        signUpUserEmailAuthCapturedPasswordParam = password
        completion(signUpUserEmailAuthStubCompletion)
    }
    
    var logInUserCapturedCredentialsParam: Credentials?
    var logInUserStubCompletion: Error?

    func logInUser(
        credentials: Credentials,
        name: String?,
        completion: @escaping (Error?) -> Void
    ) {
        logInUserCapturedCredentialsParam = credentials
        completion(logInUserStubCompletion)
    }

    var logInUserAppleCapturedTokenParam: Data?
    var logInUserAppleCapturedNameParam: String?
    var logInUserAppleCapturedEmailParam: String?
    var logInUserAppleStubCompletion: Error?

    func logInUserApple(
        _ token: Data?,
        name: String?,
        email: String?,
        completion: @escaping (Error?) -> Void
    ) {
        logInUserAppleCapturedTokenParam = token
        logInUserAppleCapturedNameParam = name
        logInUserAppleCapturedEmailParam = email
        completion(logInUserAppleStubCompletion)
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

    var logOutCurrentUserStubCompletion: Error?

    func logOutCurrentUser(
        completion: @escaping (Error?) -> Void
    ) {
        completion(logOutCurrentUserStubCompletion)
    }
    
    var openRealmsForCurrentUserCalled = false

    func openRealmsForCurrentUser() {
        openRealmsForCurrentUserCalled = true
    }

    func openListRealm(
        forListId: String,
        completion: @escaping ((String, RealmService?)?, Error?) -> Void
    ) { }

    var listRemovedCapturedListIdParam: String?
    var listRemovedStubReturn: Error?

    func listRemoved(withId listId: String) -> Error? {
        listRemovedCapturedListIdParam = listId
        return listRemovedStubReturn
    }

    func userListIdsUpdated(_ updatedlistIds: [String]) { }
    
    var updateUserFirstNameCapturedFirstNameParam: String?

    func updateUserFirstName(_ firstName: String) {
        updateUserFirstNameCapturedFirstNameParam = firstName
    }

    var removeUserCalled = false
    var removeUserStubCompletion: Error?

    func removeUser(completion: @escaping (Error?) -> Void) {
        removeUserCalled = true
        completion(removeUserStubCompletion)
    }
}
