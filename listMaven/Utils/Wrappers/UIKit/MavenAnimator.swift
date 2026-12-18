import UIKit

// swiftlint:disable function_parameter_count

protocol MavenAnimatorProtocol {
    func animateOnUIView(withDuration duration: Double, animations: @escaping () -> Void)

    func animateOnUIView(
        withDuration duration: TimeInterval,
        delay: TimeInterval,
        usingSpringWithDamping dampingRatio: CGFloat,
        initialSpringVelocity velocity: CGFloat,
        options: UIView.AnimationOptions,
        animations: @escaping () -> Void,
        completion: ((Bool) -> Void)?
    )
}

class MavenAnimator: MavenAnimatorProtocol {
    func animateOnUIView(
        withDuration duration: Double,
        animations: @escaping () -> Void
    ) {
        UIView.animate(
            withDuration: duration,
            animations: animations)
    }

    func animateOnUIView(
        withDuration duration: TimeInterval,
        delay: TimeInterval,
        usingSpringWithDamping dampingRatio: CGFloat,
        initialSpringVelocity velocity: CGFloat,
        options: UIView.AnimationOptions,
        animations: @escaping () -> Void,
        completion: ((Bool) -> Void)?
    ) {
        UIView.animate(
            withDuration: duration,
            delay: delay,
            usingSpringWithDamping: dampingRatio,
            initialSpringVelocity: velocity,
            options: options,
            animations: animations,
            completion: completion)
    }
}
