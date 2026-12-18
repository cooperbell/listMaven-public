import UIKit

// slated for deletion
extension UINavigationBar {
    func applyCustomColorView(color: UIColor) {
        barTintColor = color
        isTranslucent = false
        setBackgroundImage(UIImage(), for: .default)
        shadowImage = UIImage()
    }
}
