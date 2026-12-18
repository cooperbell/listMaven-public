import UIKit

extension UILabel {
    func animateToAlphaValue(
        _ alpha: CGFloat,
        duration: Double = MavenConstants.animationDuration
    ) {
        UIView.animate(withDuration: duration) {
            self.alpha = alpha
        }
    }
}
