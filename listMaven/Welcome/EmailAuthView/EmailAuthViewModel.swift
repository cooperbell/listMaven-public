import Foundation
import RealmSwift

protocol EmailAuthViewModelProtocol {
    var dataSource: [EmailPasswordAuthViewRowType] { get }
    var numberOfSections: Int { get }
    var titleImage: UIImage? { get }
    var forgotPasswordText: NSAttributedString { get }
    var delegate: EmailAuthViewModelDelegate? { get set }
    var viewControllerDelegate: EmailAuthViewModelViewControllerDelegate? { get set }

    func numberOfRows(inSection section: Int) -> Int
    func heightForRow(at indexPath: IndexPath) -> CGFloat
    func getCustomImageTableViewCellViewModel() -> CustomImageTableViewCellViewModelProtocol?
    func getCredentialFieldTableViewCellViewModel(at indexPath: IndexPath) -> CredentialFieldTableViewCellViewModelProtocol?
    func getTitleLabelViewCellViewModel() -> CenterTitleTableViewCellViewModelProtocol
    func getErrorLabelViewCellViewModel() -> CenterTitleTableViewCellViewModelProtocol
    func getActionButtonTableViewCell() -> ActionButtonTableViewCellViewModelProtocol
    func getLeftRightJustifiedButtonsViewCellViewModel() -> LeftRightJustifiedButtonViewCellViewModelProtocol
    func getCenteredTextViewCellViewModel() -> CenteredTextViewViewCellViewModelProtocol
}

protocol EmailAuthViewModelDelegate: AnyObject {
    func emailAuthViewModel(
        _ emailAuthViewModel: EmailAuthViewModelProtocol,
        handleLoginViewSupplementaryButtonTap context: LoginViewSupplementaryButton
    )
}

protocol EmailAuthViewModelViewControllerDelegate: AnyObject {
    func emailAuthViewModelDismissView(
        _ emailAuthViewModel: EmailAuthViewModelProtocol,
        completion: @escaping () -> Void
    )

    func emailAuthViewModel(
        _ emailAuthViewModel: EmailAuthViewModelProtocol,
        toggleLoading: Bool
    )

    func emailAuthViewModel(
        _ emailAuthViewModel: EmailAuthViewModelProtocol,
        displayErrorMessage: String?
    )

    func emailAuthViewModelDimsissKeyboardIfNeeded(
        _ emailAuthViewModel: EmailAuthViewModelProtocol
    )
}

enum CredentialFieldType: String {
    case firstName = "First Name"
    case email
    case password
    case confirmPassword = "Confirm Password"
}

enum LoginViewSupplementaryButton: String {
    case signUp = "sign up"
    case forgotPassword = "forgot your password?"
}

enum SignUpViewSupplementaryView {
    case agreementText
}

enum EmailPasswordAuthViewRowType {
    case heroImage
    case title
    case credentialField(CredentialFieldType)
    case errorLabel
    case actionButton
    case signUpSupplementaryItem
    case loginSupplementaryItem
}

enum LoginCredentialError: Error {
    case general(String?)
}

class EmailAuthViewModel: EmailAuthViewModelProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(context: Context) {
        self.context = context
    }

    // MARK: - Private Properties

    private var currentFirstNameValue: String?

    private var currentEmailValue: String?

    private var currentPasswordValue: String?

    private var currentConfirmPasswordValue: String?

    private var actionButtonTitle: String {
        switch context {
        case .signUp:
            return "Sign up"
        case .logIn:
            return "Log in"
        }
    }

    private var viewTitleText: String {
        switch context {
        case .signUp:
            return "Sign up with listMaven"
        case .logIn:
            return "Log into listMaven"
        }
    }

    private var agreementText: NSAttributedString {
        let prefix = "By signing up, you agree to our\n"
        let termsService = "Terms of Service"
        let infix = " and "
        let privacyPolicy = "Privacy Policy"
        let fullString = prefix + termsService + infix + privacyPolicy
        let termsServiceRange = (fullString as NSString).range(of: termsService)
        let privacyPolicyRange = (fullString as NSString).range(of: privacyPolicy)

        let arrString = NSMutableAttributedString(string: fullString)
        arrString.addAttribute(.link, value: "https://www.listmavenapp.com", range: termsServiceRange)
        arrString.addAttribute(.link, value: "https://www.listmavenapp.com/privacy-policy", range: privacyPolicyRange)

        return arrString
    }

    private let context: Context

    private var sessionManager: SessionManagerProtocol? {
        SessionManager.shared
    }

    // MARK: - Public Properties

    var dataSource: [EmailPasswordAuthViewRowType] {
        switch context {
        case .signUp:
            return
                [
                    .heroImage,
                    .title,
                    .credentialField(.firstName),
                    .credentialField(.email),
                    .credentialField(.password),
                    .credentialField(.confirmPassword),
                    .errorLabel,
                    .actionButton,
                    .signUpSupplementaryItem
                ]
        case .logIn:
            return
                [
                    .heroImage,
                    .title,
                    .credentialField(.email),
                    .credentialField(.password),
                    .errorLabel,
                    .actionButton,
                    .loginSupplementaryItem
                ]
        }
    }

    var numberOfSections: Int = 1

    var titleImage: UIImage? {
        mavenImage.get(.fullLogo)
//        switch context {
//        case .signUp:
//            return mavenImage.get(.circledCheckmarkGreen)
//        case .logIn:
//            return mavenImage.get(.orangeLogo)
//        }
    }

    var forgotPasswordText: NSAttributedString {
        "Forgot your password?".underlined
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    var networkManager: MavenNetworkManagerProtocol = MavenNetworkManager.shared

    weak var delegate: EmailAuthViewModelDelegate?

    weak var viewControllerDelegate: EmailAuthViewModelViewControllerDelegate?

    // MARK: - Context

    enum Context {
        case signUp
        case logIn
    }

    // MARK: - Public methods

    func numberOfRows(inSection section: Int) -> Int {
        dataSource.count
    }

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        switch dataSource[indexPath.row] {
        case .heroImage:
            return 100
        case .credentialField:
            return 80
        case .title:
            return 50
        case .errorLabel:
            return 40
        case .actionButton, .loginSupplementaryItem:
            return 60
        case .signUpSupplementaryItem:
            return 44
        }
    }

    func getCustomImageTableViewCellViewModel() -> CustomImageTableViewCellViewModelProtocol? {
        var sideLength: CGFloat

        switch context {
        case .signUp:
            sideLength = 83
        case .logIn:
            sideLength = 100
        }

        return CustomImageTableViewCellViewModel(
            imageName: .fullLogo,
            orientation: .square(sideLength))
    }

    func getCredentialFieldTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> CredentialFieldTableViewCellViewModelProtocol? {
        guard
            case let .credentialField(credentialType) = dataSource[indexPath.row]
        else {
            return nil
        }

        var contentType: UITextContentType
        var required: Bool
        var supportingText: String?
        var supportingButtonImage: ImageName?
        var supportingButtonImageSelected: ImageName?

        switch credentialType {
        case .firstName:
            contentType = .name
            required = false
        case .email:
            contentType = .emailAddress
            required = true
        case .password:
            contentType = .password
            required = true
//            supportingButtonImage = mavenImage.fromFile(.eye)
//            supportingButtonImageSelected = mavenImage.fromFile(.eyeOff)
            if context == .signUp {
                supportingText = "Must be at least 8 characters."
            }
        case .confirmPassword:
            contentType = .password
            required = true
        }

        let credentialFieldData = CredentialFieldData(
            credentialType: credentialType,
            textContextType: contentType,
            required: required,
            supportingText: supportingText,
            supportingButtonImage: supportingButtonImage,
            supportingButtonImageSelected: supportingButtonImageSelected)

        return CredentialFieldTableViewCellViewModel(
            credentialFieldData: credentialFieldData,
            delegate: self
        )
    }

    func getTitleLabelViewCellViewModel() -> CenterTitleTableViewCellViewModelProtocol {
        CenterTitleTableViewCellViewModel(
            title: viewTitleText,
            font: MavenFonts.latoMedium.withSize(20),
            titleTextColor: .labelPrimary,
            yOffset: 0,
            selectionStyle: .none)
    }

    func getErrorLabelViewCellViewModel() -> CenterTitleTableViewCellViewModelProtocol {
        CenterTitleTableViewCellViewModel(
            title: "",
            font: MavenFonts.latoMedium.withSize(12),
            titleTextColor: .destructive,
            yOffset: 0,
            selectionStyle: .none)
    }

    func getActionButtonTableViewCell() -> ActionButtonTableViewCellViewModelProtocol {
        let viewModel = ActionButtonTableViewCellViewModel(title: actionButtonTitle)
        viewModel.delegate = self

        return viewModel
    }

    func getLeftRightJustifiedButtonsViewCellViewModel() -> LeftRightJustifiedButtonViewCellViewModelProtocol {
        let viewModel = LeftRightJustifiedButtonViewCellViewModel(
            leftButtonTitle: LoginViewSupplementaryButton.signUp.rawValue,
            rightButtonTitle: LoginViewSupplementaryButton.forgotPassword.rawValue)
        viewModel.delegate = self

        return viewModel
    }

    func getCenteredTextViewCellViewModel() -> CenteredTextViewViewCellViewModelProtocol {
        CenteredTextViewViewCellViewModel(text: agreementText)
    }

    // MARK: - Private methods

    private func logInUser() {
        guard
            let emailAddress = currentEmailValue,
            let password = currentPasswordValue
        else {
            displayError("One or more fields are invalid")
            return
        }

        log(.info, message: "Logging in as user: \(emailAddress)")
        let credentials = Credentials.emailPassword(email: emailAddress, password: password)

        viewControllerDelegate?.emailAuthViewModel(self, toggleLoading: true)
        sessionManager?.logInUser(credentials: credentials) { error in
            self.viewControllerDelegate?.emailAuthViewModel(self, toggleLoading: false)
            if error != nil {
                self.displayError("Unable to login. Please try again.")
            }
        }
    }

    private func signUpUser() {
        guard
            let email = currentEmailValue,
            let password = currentPasswordValue,
            let confirmedPassword = currentConfirmPasswordValue
        else {
            displayError("One or more fields are invalid.")
            return
        }

        guard validateEmailAddress(email) else {
            displayError("Email address is invalid.")
            return
        }

        if let invalidReason = validatePassword(password) {
            displayError(invalidReason)
            return
        }

        guard password == confirmedPassword else {
            displayError("Passwords do not match.")
            return
        }

        log(.info, message: "Signing up user with email: \(email)")
        let firstName = currentFirstNameValue

        viewControllerDelegate?.emailAuthViewModel(self, toggleLoading: true)
        sessionManager?.signUpUserEmailAuth(firstName: firstName, email: email, password: password) { error in
            self.viewControllerDelegate?.emailAuthViewModel(self, toggleLoading: false)
            if let error = error {
                self.displayError("Unable to sign up. Please try again.")
                self.log(.error, message: error.toString, error: error)
            }
        }
    }

    private func displayError(_ msg: String) {
        viewControllerDelegate?.emailAuthViewModel(
            self,
            displayErrorMessage: msg)
    }

    private func validatePassword(_ password: String) -> String? {
        guard password.count > 7 else {
            return "Password is too short."
        }

        return nil
    }

    private func validateEmailAddress(
        _ emailAddress: String
    ) -> Bool {
        MavenRegex.validate(emailAddress, against: .emailPattern)
    }
}

// MARK: - CredentialFieldTableViewCellViewModelDelegate

extension EmailAuthViewModel: CredentialFieldTableViewCellViewModelDelegate {
    func credentialFieldTableViewCellViewModel(
        _ credentialFieldTableViewCellViewModel: CredentialFieldTableViewCellViewModelProtocol,
        textFieldUpdated text: String?,
        forType credentialType: CredentialFieldType
    ) {
        switch credentialType {
        case .firstName:
            currentFirstNameValue = text
        case .email:
            currentEmailValue = text
        case .password:
            currentPasswordValue = text
        case .confirmPassword:
            currentConfirmPasswordValue = text
        }
    }
}

// MARK: - ActionButtonTableViewCellViewModelDelegate

extension EmailAuthViewModel: ActionButtonTableViewCellViewModelDelegate {
    func actionButtonTableViewCellViewModelActionButtonTapped(
        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
        withTag tag: Int?
    ) {
        viewControllerDelegate?.emailAuthViewModelDimsissKeyboardIfNeeded(self)
        viewControllerDelegate?.emailAuthViewModel(self, displayErrorMessage: nil)

        guard networkManager.isNetworkConnected else {
            let msg = "No network connection."
            viewControllerDelegate?.emailAuthViewModel(self, displayErrorMessage: msg)
            return
        }

        switch context {
        case .signUp:
            signUpUser()
        case .logIn:
            logInUser()
        }
    }
}

// MARK: - LeftRightJustifiedButtonViewCellViewModelDelegate

extension EmailAuthViewModel: LeftRightJustifiedButtonViewCellViewModelDelegate {
    func leftRightJustifiedButtonViewCellViewModel(
        _ leftRightJustifiedButtonViewCellViewModel: LeftRightJustifiedButtonViewCellViewModelProtocol,
        buttonTapped button: LeftRightJustifiedButtonViewCellViewModel.Button
    ) {
        var context: LoginViewSupplementaryButton

        switch button {
        case .left:
            context = .signUp
        case .right:
            context = .forgotPassword
        }

        viewControllerDelegate?.emailAuthViewModelDismissView(self) {
            self.delegate?.emailAuthViewModel(
                self,
                handleLoginViewSupplementaryButtonTap: context)
        }
    }
}
