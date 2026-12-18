import Foundation
import UIKit
import GoogleSignIn
import AuthenticationServices

protocol WelcomeViewModelProtocol {
    var titleText: String { get }
    var actionButtonTitle: String { get }
    var logoImage: UIImage? { get }
    var agreementText: NSAttributedString { get }
    var googleSignInConfig: GIDConfiguration { get }
    var mavenImage: MavenImageProtocol { get set }
    var theme: MavenThemeProtocol { get set }
    var viewControllerDelegate: WelcomeViewModelViewControllerDelegate? { get set }

    func getEmailSignUpViewModel() -> EmailAuthViewModelProtocol
    func getEmailLogInViewModel() -> EmailAuthViewModelProtocol
    func handleGoogleAuthResult(
        googleUser: GIDGoogleUser?,
        error: Error?
    )
    func logInUserApple( appleIDCredential: ASAuthorizationAppleIDCredential)
    func logInUserAppleFailed(_ error: Error)
}

protocol WelcomeViewModelViewControllerDelegate: AnyObject {
    func welcomeViewModel(
        _ welcomeViewModelProtocol: WelcomeViewModelProtocol,
        toggleLoadingAnimation show: Bool,
        completion: (() -> Void)?
    )

    func welcomeViewModelShowErrorAlert(
        _ welcomeViewModelProtocol: WelcomeViewModelProtocol,
        title: String
    )

    func welcomeViewModelDismissAllPresentedViews(
        _ welcomeViewModelProtocol: WelcomeViewModelProtocol
    )
}

class WelcomeViewModel: WelcomeViewModelProtocol, MavenLoggerProtocol {
    // MARK: - Public properties

    var titleText: String = "Use Better\nGrocery Lists"

    var actionButtonTitle: String {
        "Get Started"
    }

    var logoImage: UIImage? {
        mavenImage.get(.fullLogo)
    }

    lazy var agreementText: NSAttributedString = createAgreementText()

    var googleSignInConfig: GIDConfiguration {
        GIDConfiguration.init(
            clientID: MavenConstants.googleSignInClientID,
            serverClientID: MavenConstants.googleSignInServerID)
    }

    var sessionManager: SessionManagerProtocol = SessionManager.shared

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    weak var viewControllerDelegate: WelcomeViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func getEmailSignUpViewModel() -> EmailAuthViewModelProtocol {
        EmailAuthViewModel(context: .signUp)
    }

    func getEmailLogInViewModel() -> EmailAuthViewModelProtocol {
        EmailAuthViewModel(context: .logIn)
    }

    func logInUserApple(
        appleIDCredential: ASAuthorizationAppleIDCredential
    ) {
        // todo: send appleIDCredential, don't cherry pick here
        let token = appleIDCredential.identityToken
        let firstName = appleIDCredential.fullName?.givenName
        let email = appleIDCredential.email
        toggleLoadingAnimation(true)
        sessionManager.logInUserApple(token, name: firstName, email: email) { error in
            self.toggleLoadingAnimation(false) {
                self.handleLoginErrorIfNeeded(error)
            }
        }
    }

    func logInUserAppleFailed(_ error: Error) {
        guard (error as? ASAuthorizationError)?.code != .canceled else {
            return
        }

        log(.error, message: error.toString, error: error)
        let title = "Something went wrong. Please try again."
        showError(title: title)
    }

    func handleGoogleAuthResult(
        googleUser: GIDGoogleUser?,
        error: Error?
    ) {
        guard error == nil else {
            handleGoogleAuthError(error)
            return
        }

        toggleLoadingAnimation(true)
        sessionManager.logInUserViaGoogle(googleUser: googleUser) { loginError in
            self.toggleLoadingAnimation(false) {
                self.handleLoginErrorIfNeeded(loginError)
            }
        }
    }

    private func handleGoogleAuthError(_ error: Error?) {
        guard (error as? GIDSignInError)?.code != .canceled else {
            return
        }

        log(.error, message: error.toStringElseNil, error: error)
        let title = "Something went wrong. Please try again."
        showError(title: title)
    }

    private func handleLoginErrorIfNeeded(_ error: Error?) {
        guard let error = error else {
            return
        }

        viewControllerDelegate?.welcomeViewModelDismissAllPresentedViews(self)
        log(.error, message: error.toString, error: error)
        var title = "Unable to login. Please try again."
        if (error as? RealmAppManagerError) == .realmOpenError(.clientReset) {
            title = "Please quit the app and restart"
        }

        showError(title: title)
    }
    // MARK: - Private methods

    private func toggleLoadingAnimation(
        _ bool: Bool,
        completion: (() -> Void)? = nil
    ) {
        viewControllerDelegate?.welcomeViewModel(
            self,
            toggleLoadingAnimation: bool) { completion?() }
    }

    private func showError(title: String) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.viewControllerDelegate?.welcomeViewModelShowErrorAlert(
                self,
                title: title)
        }
    }

    private func createAgreementText() -> NSAttributedString {
        let prefix = "By signing up, you agree to our\n"
        let termsService = "Terms of Service"
        let infix = " and "
        let privacyPolicy = "Privacy Policy"
        let fullString = prefix + termsService + infix + privacyPolicy
        let termsServiceRange = (fullString as NSString).range(of: termsService)
        let privacyPolicyRange = (fullString as NSString).range(of: privacyPolicy)

        let arrString = NSMutableAttributedString(string: fullString)
        arrString.addAttribute(.link, value: MavenConstants.termsAndConditionsURL, range: termsServiceRange)
        arrString.addAttribute(.link, value: MavenConstants.privacyPolicyURL, range: privacyPolicyRange)

        arrString.addFont(MavenFonts.latoMedium.withSize(14), toSubStr: prefix)
        arrString.addFont(MavenFonts.latoMedium.withSize(14), toSubStr: infix)
        arrString.addFont(MavenFonts.latoSemiBold.withSize(14), toSubStr: termsService)
        arrString.addFont(MavenFonts.latoSemiBold.withSize(14), toSubStr: privacyPolicy)

        return arrString
    }
}
