import UIKit

// swiftlint:disable force_cast force_unwrapping

extension UIViewController {
    // MARK: - Public Properties

    var isPresenting: Bool {
        presentedViewController != nil
    }

    var isPresented: Bool {
        let presentingIsModal = presentingViewController != nil
        let presentingIsNavigation = navigationController?
            .presentingViewController?
            .presentedViewController == navigationController

        return presentingIsModal || presentingIsNavigation
    }

    // MARK: - Public methods

    func animateWithKeyboard(
        notification: NSNotification,
        animations: ((_ keyboardFrame: CGRect) -> Void)?,
        completion: ((UIViewAnimatingPosition) -> Void)?
    ) {
        // Extract the duration of the keyboard animation
        let durationKey = UIResponder.keyboardAnimationDurationUserInfoKey
        let duration = notification.userInfo![durationKey] as! Double

        // Extract the final frame of the keyboard
        let frameKey = UIResponder.keyboardFrameEndUserInfoKey
        let keyboardFrameValue = notification.userInfo![frameKey] as! NSValue

        // Extract the curve of the iOS keyboard animation
        let curveKey = UIResponder.keyboardAnimationCurveUserInfoKey
        let curveValue = notification.userInfo![curveKey] as! Int
        let curve = UIView.AnimationCurve(rawValue: curveValue)!

        // Create a property animator to manage the animation
        let animator = UIViewPropertyAnimator(
            duration: duration,
            curve: curve
        ) {
            // Perform the necessary animation layout updates
            animations?(keyboardFrameValue.cgRectValue)

            // Required to trigger NSLayoutConstraint changes
            // to animate
            self.view?.layoutIfNeeded()
        }

        if let completion = completion {
            animator.addCompletion(completion)
        }

        // Start the animation
        animator.startAnimation()
    }

    func dismissAllPresentedViews() {
        guard let presentedVC = self.presentedViewController else {
            return
        }

        while presentedVC.presentedViewController != nil {
            presentedVC.dismiss(animated: true, completion: nil)
        }

        presentedVC.dismiss(animated: false, completion: nil)

        // this dismisses some pesky vc's, like browsers
        // TODO: figure out why
        let window = UIApplication.shared.windows[0]
        window.rootViewController?.dismiss(animated: false, completion: nil)
    }

    func dismissSelf(
        animated: Bool = false,
        completion: (() -> Void)? = nil
    ) {
        dismiss(animated: animated) { completion?() }
    }

    func popSelf() {
        navigationController?.addFadeTransition(withDuration: 0.35)
        navigationController?
            .previousViewController?
            .navigationController?
            .popViewController(animated: false)
        navigationController?.removeFadeTransition()
    }
}
