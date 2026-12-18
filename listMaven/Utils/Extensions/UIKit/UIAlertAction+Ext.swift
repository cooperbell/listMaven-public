import UIKit

extension UIAlertAction {
    // MARK: - Public Methods

    func addImage(_ image: UIImage?) {
        setValue(image, forKey: "image")
    }

    func setTitleTextColor(_ textColor: UIColor) {
        setValue(textColor, forKey: "titleTextColor")
    }
}
