import UIKit
import RealmSwift
import GoogleSignIn
import AuthenticationServices

class WelcomeViewController: UIViewController {
    // MARK: - Outlets

    @IBOutlet weak var logoImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var actionButton: MavenButton!
    @IBOutlet weak var agreementTextView: UITextView!

    // MARK: - Private properties

    private var mavenSpinnerViewController: MavenSpinnerViewController? = {
        UIStoryboard.instantiateTypedVC()
    }()

    // MARK: - Public properties

    var viewModel: WelcomeViewModelProtocol = WelcomeViewModel()

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var mavenAlertController: MavenAlertControllerProtocol = MavenAlertController()

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Setup methods

    private func setup() {
        viewModel.viewControllerDelegate = self
        view.backgroundColor = colors.get(.backgroundPrimary)
        setupLogoImageView()
        setupTitleLabel()
        setupGetStartedButton()
        setupAgreementTextView()
    }

    private func setupLogoImageView() {
        logoImageView.image = viewModel.logoImage
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    private func setupGetStartedButton() {
        actionButton.backgroundColor = .mavenGreen
        actionButton.setTitle(viewModel.actionButtonTitle, for: .normal)
        actionButton.setTitleColor(colors.get(.labelPrimaryReversed), for: .normal)
        actionButton.titleLabel?.font = MavenFonts.latoSemiBold.withSize(16)
        actionButton.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        actionButton.applyShadowProperties(for: .actionButton, theme: theme.theme)

        actionButton.attachDefaultHighlightChangeAnimation(
            highlightShape: .fill,
            highlightColor: .mavenGreenHighlighted,
            defaultColor: .mavenGreen)
        actionButton.addTarget(
            self,
            action: #selector(signInButtonTapped),
            for: .touchUpInside)
    }

    private func setupAgreementTextView() {
        agreementTextView.isSelectable = true
        agreementTextView.isScrollEnabled = false
        agreementTextView.delegate = self
        agreementTextView.attributedText = viewModel.agreementText
        agreementTextView.textColor = colors.get(.labelSecondary)
        agreementTextView.textAlignment = .center
        agreementTextView.linkTextAttributes = [.foregroundColor: UIColor.mavenGreen]
    }

    // MARK: - Private methods

    private func presentChooseAuthView() {
        guard
            let vc: BottomCardModalViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        let viewModel = ChooseAuthViewModel()
        viewModel.delegate = self
        vc.viewModel = viewModel
        vc.modalPresentationStyle = .overFullScreen
        controllerPresenter.present(vc, animated: false, from: self, completion: nil)
    }

    private func navigateToEmailSignUpView() {
        guard
            let vc: EmailAuthViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel.getEmailSignUpViewModel()
        vc.modalPresentationStyle = .fullScreen
        controllerPresenter.present(vc, animated: true, from: self, completion: nil)
    }

    private func navigateToEmailLoginView() {
        guard
            let vc: EmailAuthViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel.getEmailLogInViewModel()
        vc.viewModel?.delegate = self
        vc.modalPresentationStyle = .fullScreen
        controllerPresenter.present(vc, animated: true, from: self, completion: nil)
    }

    private func beginAppleSignInFlow() {
        let appleIDProvider = ASAuthorizationAppleIDProvider()
        let request = appleIDProvider.createRequest()
        request.requestedScopes = [.fullName, .email]

        let authorizationController = ASAuthorizationController(authorizationRequests: [request])
        authorizationController.delegate = self
        authorizationController.presentationContextProvider = self
        authorizationController.performRequests()
    }

    private func beginGoogleSignInFlow() {
        let signInConfig = viewModel.googleSignInConfig
        GIDSignIn.sharedInstance.signIn(
            with: signInConfig,
            presenting: self) { googleUser, error in
            self.viewModel.handleGoogleAuthResult(
                googleUser: googleUser,
                error: error)
        }
    }

    private func presentSpinnerView() {
        guard let vc = mavenSpinnerViewController else {
            return
        }

        vc.modalPresentationStyle = .overFullScreen
        controllerPresenter.present(vc, animated: false, from: self, completion: nil)
    }

    private func startSpinner() {
        presentSpinnerView()
    }

    private func stopSpinner(completion: @escaping () -> Void) {
        mavenSpinnerViewController?.dismiss { completion() }
    }

    // MARK: - Callbacks

    @objc func signInButtonTapped() {
        presentChooseAuthView()
    }

    @IBAction func skipSignInButtonTapped(_ sender: Any) { }
}

// MARK: - ChooseAuthViewModelDelegate

extension WelcomeViewController: ChooseAuthViewModelDelegate {
    func chooseAuthViewModel(
        _ chooseAuthViewModel: BottomCardModalViewModelProtocol,
        presentViewForAuthOption authOption: AuthOption
    ) {
        switch authOption {
        case .apple:
            beginAppleSignInFlow()
        case .google:
            beginGoogleSignInFlow()
        case .email:
            navigateToEmailLoginView()
        case .skip:
            return
        }
    }
}

// MARK: - EmailAuthViewModelDelegate

extension WelcomeViewController: EmailAuthViewModelDelegate {
    func emailAuthViewModel(
        _ emailAuthViewModel: EmailAuthViewModelProtocol,
        handleLoginViewSupplementaryButtonTap context: LoginViewSupplementaryButton
    ) {
        switch context {
        case .signUp:
            return
        case .forgotPassword:
            return
        }
    }
}

// MARK: - ASAuthorizationControllerPresentationContextProviding

extension WelcomeViewController: ASAuthorizationControllerPresentationContextProviding {
    func presentationAnchor(
        for controller: ASAuthorizationController
    ) -> ASPresentationAnchor {
        view.window ?? ASPresentationAnchor()
    }
}

// MARK: - ASAuthorizationControllerDelegate

extension WelcomeViewController: ASAuthorizationControllerDelegate {
    func authorizationController(
        controller: ASAuthorizationController,
        didCompleteWithAuthorization authorization: ASAuthorization
    ) {
        switch authorization.credential {
        case let appleIDCredential as ASAuthorizationAppleIDCredential:
            viewModel.logInUserApple(appleIDCredential: appleIDCredential)
        default:
            // swiftlint:disable:next line_length
            print("DEBUG: Hitting the default case for authorizationController(). ASAuthorization Credential == \(authorization.credential)")
            return
        }
    }

    func authorizationController(
        controller: ASAuthorizationController,
        didCompleteWithError error: Error
    ) {
        viewModel.logInUserAppleFailed(error)
    }
}

// MARK: - WelcomeViewModelViewControllerDelegate

extension WelcomeViewController: WelcomeViewModelViewControllerDelegate {
    func welcomeViewModel(
        _ welcomeViewModelProtocol: WelcomeViewModelProtocol,
        toggleLoadingAnimation show: Bool,
        completion: (() -> Void)?
    ) {
        show ? startSpinner() : stopSpinner { completion?() }
    }

    func welcomeViewModelShowErrorAlert(
        _ welcomeViewModelProtocol: WelcomeViewModelProtocol,
        title: String
    ) {
        mavenAlertController.showOkayAlert(
            from: self,
            title: title,
            message: nil,
            completion: nil)
    }

    func welcomeViewModelDismissAllPresentedViews(
        _ welcomeViewModelProtocol: WelcomeViewModelProtocol
    ) {
        dismissAllPresentedViews()
    }
}

extension WelcomeViewController: UITextViewDelegate {
    func textViewShouldBeginEditing(
        _ textView: UITextView
    ) -> Bool {
        false
    }

    func textView(
        _ textView: UITextView,
        shouldInteractWith URL: URL,
        in characterRange: NSRange,
        interaction: UITextItemInteraction
    ) -> Bool {
        return true
    }
}
