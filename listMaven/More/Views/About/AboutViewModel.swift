import Foundation
import UIKit

protocol AboutViewModelProtocol {
    var titleText: String { get }
    var closeButtonImageNormal: MavenImage.ImageName3 { get }
    var closeButtonImageHighlighted: MavenImage.ImageName3 { get }
    var heroImage: MavenImage.ImageName3 { get }
    var learnMoreButtonTitle: String { get }
    var privacyPolicyButtonTitle: String { get }
    var termsAndConditionsButtonTitle: String { get }
    var learnMoreUrl: URL? { get }
    var privacyPolicyUrl: URL? { get }
    var termsAndConditionsUrl: URL? { get }
    var theme: MavenThemeProtocol { get set }
}

class AboutViewModel: AboutViewModelProtocol {
    // MARK: - Public properties

    var titleText: String {
        "About"
    }

    var closeButtonImageNormal: MavenImage.ImageName3 {
        theme.isLight ? .arrowLeftDark : .arrowLeftWhite
    }

    var closeButtonImageHighlighted: MavenImage.ImageName3 {
        .arrowLeftHighlighted
    }

    var heroImage: MavenImage.ImageName3 {
        theme.isLight ? .logoSpecialLight : .logoSpecialDark
    }

    var learnMoreButtonTitle: String {
        "Learn more"
    }

    var privacyPolicyButtonTitle: String {
        "Privacy Policy"
    }

    var termsAndConditionsButtonTitle: String {
        "Terms & Conditions"
    }

    var learnMoreUrl: URL? {
        URL(string: MavenConstants.listMavenURL)
    }

    var privacyPolicyUrl: URL? {
        URL(string: MavenConstants.privacyPolicyURL)
    }

    var termsAndConditionsUrl: URL? {
        URL(string: MavenConstants.termsAndConditionsURL)
    }

    var theme: MavenThemeProtocol = MavenTheme.shared
}
