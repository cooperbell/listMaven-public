import Foundation
import UIKit

@testable import listMaven

class FontFactory {
    static func stubFont(
        size: CGFloat = 14
    ) -> UIFont? {
        UIFont.systemFont(ofSize: size)
    }
}
