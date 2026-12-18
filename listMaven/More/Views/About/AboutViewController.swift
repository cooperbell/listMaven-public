import UIKit
import SafariServices

class AboutViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var closeButton: MavenButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var heroImageView: UIImageView!
    @IBOutlet weak var learnMoreButton: MavenButton!
    @IBOutlet weak var privacyPolicyButton: MavenButton!
    @IBOutlet weak var termsAndConditionsButton: MavenButton!

    // MARK: - Private properties

    private let buttonContentHAlignment = UIControl.ContentHorizontalAlignment.left

    private let buttonContentEdgeInsets = UIEdgeInsets(top: 0, left: 18, bottom: 0, right: 0)

    // MARK: - Public Properties

    var viewModel: AboutViewModelProtocol = AboutViewModel()

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var mavenImage: MavenImageProtocol = MavenImage()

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
        setupCloseButton()
        setupTitleLabel()
        setupHeroImage()
        setupLearnMoreButton()
        setupPrivacyPolicyButton()
        setupTermsAndConditionsButton()
    }

    private func setupCloseButton() {
        let imageNormal = mavenImage.fromFile(viewModel.closeButtonImageNormal)
        let imageHighlighted = mavenImage.fromFile(viewModel.closeButtonImageHighlighted)

        closeButton.setImage(imageNormal, for: .normal)
        closeButton.setImage(imageHighlighted, for: .highlighted)
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    private func setupHeroImage() {
        heroImageView.image = mavenImage.fromFile(viewModel.heroImage)
    }

    private func setupLearnMoreButton() {
        learnMoreButton.backgroundColor = colors.get(.backgroundSecondary)
        learnMoreButton.setTitle(viewModel.learnMoreButtonTitle, for: .normal)
        learnMoreButton.contentHorizontalAlignment = buttonContentHAlignment
        learnMoreButton.contentEdgeInsets = buttonContentEdgeInsets
        learnMoreButton.setTitleColor(colors.get(.labelPrimary), for: .normal)
        learnMoreButton.applyCornerRadius(MavenConstants.tableViewCellCornerRadiusDefault)
        learnMoreButton.applyShadowProperties(for: .actionButton, theme: theme.theme)

        learnMoreButton.attachDefaultHighlightChangeAnimation(
            highlightShape: .fill,
            highlightColor: colors.get(.highlightedPrimary),
            defaultColor: colors.get(.backgroundSecondary))
    }

    private func setupPrivacyPolicyButton() {
        privacyPolicyButton.backgroundColor = colors.get(.backgroundSecondary)
        privacyPolicyButton.setTitle(viewModel.privacyPolicyButtonTitle, for: .normal)
        privacyPolicyButton.contentHorizontalAlignment = buttonContentHAlignment
        privacyPolicyButton.contentEdgeInsets = buttonContentEdgeInsets
        privacyPolicyButton.setTitleColor(colors.get(.labelPrimary), for: .normal)
        privacyPolicyButton.applyCornerRadius(MavenConstants.tableViewCellCornerRadiusDefault)
        privacyPolicyButton.applyShadowProperties(for: .actionButton, theme: theme.theme)

        privacyPolicyButton.attachDefaultHighlightChangeAnimation(
            highlightShape: .fill,
            highlightColor: colors.get(.highlightedPrimary),
            defaultColor: colors.get(.backgroundSecondary))
    }

    private func setupTermsAndConditionsButton() {
        termsAndConditionsButton.backgroundColor = colors.get(.backgroundSecondary)
        termsAndConditionsButton.setTitle(viewModel.termsAndConditionsButtonTitle, for: .normal)
        termsAndConditionsButton.contentHorizontalAlignment = buttonContentHAlignment
        termsAndConditionsButton.contentEdgeInsets = buttonContentEdgeInsets
        termsAndConditionsButton.setTitleColor(colors.get(.labelPrimary), for: .normal)
        termsAndConditionsButton.applyCornerRadius(MavenConstants.tableViewCellCornerRadiusDefault)
        termsAndConditionsButton.applyShadowProperties(for: .actionButton, theme: theme.theme)

        termsAndConditionsButton.attachDefaultHighlightChangeAnimation(
            highlightShape: .fill,
            highlightColor: colors.get(.highlightedPrimary),
            defaultColor: colors.get(.backgroundSecondary))
    }

    // MARK: - Callbacks

    @IBAction func closeButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }

    @IBAction func learnMoreButtonTapped(_ sender: Any) {
        guard let url = viewModel.learnMoreUrl else {
            return
        }

        presentSafariViewController(url: url)
    }

    @IBAction func privacyPolicyButtonTapped(_ sender: Any) {
        guard let url = viewModel.privacyPolicyUrl else {
            return
        }

        presentSafariViewController(url: url)
    }

    @IBAction func termsAndConditionsButtonTapped(_ sender: Any) {
        guard let url = viewModel.termsAndConditionsUrl else {
            return
        }

        presentSafariViewController(url: url)
    }

    private func presentSafariViewController(url: URL) {
        let safariVC = MavenSFSafariViewController(url: url)
        controllerPresenter.present(safariVC, animated: true, from: self, completion: nil)
    }
}
