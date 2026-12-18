import Foundation
import UIKit

extension NSMutableAttributedString {
    func addForegroundColor(
        _ color: UIColor,
        toSubStr subStr: String? = nil
    ) {
        var range = string.asRange

        if let subStr = subStr {
            range = string.getRange(of: subStr)
        }

        addAttribute(.foregroundColor, value: color, range: range)
    }

    func addFont(
        _ font: UIFont?,
        toSubStr subStr: String? = nil
    ) {
        guard let font = font else {
            return
        }

        var range = string.asRange

        if let subStr = subStr {
            range = string.getRange(of: subStr)
        }

        addAttribute(.font, value: font, range: range)
    }
}
