import Foundation
import UIKit

class MavenTextField: UITextField {
    // MARK: - Private properties

    private let padding = UIEdgeInsets(
        top: 0,
        left: 10,
        bottom: 0,
        right: 10)

    // MARK: - Overridden Open methods

    override open func textRect(
        forBounds bounds: CGRect
    ) -> CGRect {
        bounds.inset(by: padding)
    }

    override open func placeholderRect(
        forBounds bounds: CGRect
    ) -> CGRect {
        bounds.inset(by: padding)
    }

    override open func editingRect(
        forBounds bounds: CGRect
    ) -> CGRect {
        bounds.inset(by: padding)
    }
}
