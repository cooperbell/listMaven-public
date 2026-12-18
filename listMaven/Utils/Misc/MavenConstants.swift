import Foundation
import UIKit

enum MavenConstants {
    static var cornerRadiusDefault: CGFloat = 15

    static var newLineChar = "\n"

    static var animationDuration = 0.25

    static var quantityTypeMaxNameLength = 10

    static var listMavenURL: String = "https://www.listmaven.io"

    static var privacyPolicyURL: String = "\(listMavenURL)/privacy-policy"

    static var termsAndConditionsURL: String = "\(listMavenURL)/terms-conditions"

    static var appStoreURLString: String = "https://apps.apple.com/us/app/listmaven/id1528191547"

    static var leaveReviewURLString = "itms-apps:itunes.apple.com/us/app/apple-store/id1528191547?mt=8&action=write-review"

    static func animationDuration(withFactor factor: Double) -> Double {
        animationDuration * factor
    }

    // TODO: move to colors
    static func dimmerViewAlpha(
        forTheme theme: MavenThemeProtocol
    ) -> CGFloat {
        theme.isLight ? 0.5 : 0.7
    }

    static var googleSignInClientID =
        "214815653504-tgj8fh88q2rb1uvf3oqeuve393479ue7.apps.googleusercontent.com"

    static var googleSignInServerID =
        "214815653504-447vf5n80b1rkemrddj2h9r9bunoscqs.apps.googleusercontent.com"
}
