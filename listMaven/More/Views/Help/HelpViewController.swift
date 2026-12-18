import UIKit
import MessageUI

class HelpViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var howItWorksButton: MavenButton!
    @IBOutlet weak var closeButton: MavenButton!
    @IBOutlet weak var contactUsButton: UIButton!

    // MARK: - Public Properties

    var viewModel: HelpViewModelProtocol = HelpViewModel()

    var mavenImage: MavenImageProtocol = MavenImage()

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Setup functions

    private func setup() {
        stylizeView()
        setupSubviews()
    }

    private func stylizeView() {
        view.backgroundColor = colors.get(.backgroundPrimary)
    }

    private func setupSubviews() {
        setupTitleLabel()
        setupImageView()
        setupHowItWorksButton()
        setupContactUsButton()
        setupCloseButton()
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    private func setupImageView() {
        let helpImage: MavenImage.ImageName3 = theme.isLight ? .helpLight : .helpDark
        imageView.image = mavenImage.fromFile(helpImage)
    }

    private func setupHowItWorksButton() {
        howItWorksButton.backgroundColor = .mavenGreen
        howItWorksButton.setTitle(viewModel.howItWorksButtonTitle, for: .normal)
        howItWorksButton.setTitleColor(colors.get(.labelPrimaryReversed), for: .normal)
        howItWorksButton.applyCornerRadius(MavenConstants.actionButtonCornerRadiusDefault)
        howItWorksButton.applyShadowProperties(for: .actionButton, theme: theme.theme)
        howItWorksButton.attachDefaultHighlightChangeAnimation(
            highlightShape: .fill,
            highlightColor: .mavenGreenHighlighted,
            defaultColor: .mavenGreen)
    }

    private func setupContactUsButton() {
        contactUsButton.setAttributedTitle(viewModel.contactUsButtonText, for: .normal)
        contactUsButton.titleLabel?.font = MavenFonts.latoMedium.withSize(14)
    }

    private func setupCloseButton() {
        let normalImage: MavenImage.ImageName3 = theme.isLight ? .arrowLeftDark : .arrowLeftWhite
        closeButton.setImage(mavenImage.fromFile(normalImage), for: .normal)
        closeButton.setImage(mavenImage.fromFile(.arrowLeftHighlighted), for: .highlighted)
    }

    // MARK: - Callbacks

    @IBAction func closeButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }

    @IBAction func howItWorksButtonTapped(_ sender: Any) {
        guard let url = viewModel.howItWorksURL else {
            return
        }

        let safariVC = MavenSFSafariViewController(url: url)
        controllerPresenter.present(safariVC, animated: true, from: self, completion: nil)
    }

    @IBAction func contactUsButtonTapped(_ sender: Any) {
        if let url = viewModel.contactUsURL {
            let safariVC = MavenSFSafariViewController(url: url)
            controllerPresenter.present(safariVC, animated: true, from: self, completion: nil)
        } else if MFMailComposeViewController.canSendMail() {
            let mailComposeVC = MFMailComposeViewController()
            mailComposeVC.mailComposeDelegate = self
            mailComposeVC.setToRecipients(viewModel.emailAliases)

            controllerPresenter.present(mailComposeVC, animated: true, from: self, completion: nil)
        } else {
            showEmailAliasAlert()
        }
    }

    // MARK: - Alerts

    private func showEmailAliasAlert() {
        let alert = UIAlertController(
            title: viewModel.emailAlertTitle,
            message: viewModel.emailAlertMessage,
            preferredStyle: .alert)

        let okayAction = UIAlertAction(title: "Okay", style: .default, handler: nil)

        alert.addAction(okayAction)

        controllerPresenter.present(alert, animated: true, from: self, completion: nil)
    }
}

// MARK: - MFMailComposeViewControllerDelegate

extension HelpViewController: MFMailComposeViewControllerDelegate {
    func mailComposeController(
        _ controller: MFMailComposeViewController,
        didFinishWith result: MFMailComposeResult,
        error: Error?
    ) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }
}
