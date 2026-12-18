import Foundation
import UIKit

enum MavenFonts: String {
    case latoRegular = "Lato-Regular"
    case latoMedium = "Lato-Medium"
    case latoMediumItalic = "Lato-MediumItalic"
    case latoSemiBold = "Lato-SemiBold"
    case latoBold = "Lato-Bold"
    case latoBlack = "Lato-Black"

    func withSize(_ size: CGFloat) -> UIFont? {
        UIFont(name: rawValue, size: size)
    }
}
