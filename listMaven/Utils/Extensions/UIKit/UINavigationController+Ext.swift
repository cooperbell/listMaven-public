import UIKit

extension UINavigationController {
    // MARK: - Static properties

    static let fadeTransitionKey = "fadeTransitionKey"

    // MARK: - Public methods

    func addFadeTransition(withDuration duration: Double) {
        let transition = CATransition()
        transition.duration = duration

        let timingFunctionName = CAMediaTimingFunctionName.easeInEaseOut
        let timingFunction = CAMediaTimingFunction(name: timingFunctionName)
        transition.timingFunction = timingFunction

        transition.type = CATransitionType.fade

        view.layer.add(transition, forKey: UINavigationController.fadeTransitionKey)
    }

    func removeFadeTransition() {
        view.layer.removeAnimation(forKey: UINavigationController.fadeTransitionKey)
    }

    func setBackButtonText(_ text: String?) {
        let backButton = UIBarButtonItem()
        backButton.title = text
        self.navigationBar.topItem?.backBarButtonItem = backButton
    }

    var previousViewController: UIViewController? {
        viewControllers.count > 1 ?
            viewControllers[viewControllers.count - 2] :
            nil
    }
}
