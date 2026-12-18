import Foundation
import UIKit

enum ShadowViewContext {
    case cardBackground
    case modalCard
    case tableViewCell
    case tableViewCellSecondary
    case actionButton
    case custom(ShadowProperties)
}

struct ShadowProperties {
    let color: UIColor
    var offset = CGSize(width: 0, height: 0)
    let radius: CGFloat
    let opacity: Float
}

extension UIView {
    func applyShadowProperties(
        for viewContext: ShadowViewContext,
        theme: Theme = .light
    ) {
        guard theme == .light else {
            removeShadow()
            return
        }

        switch viewContext {
        case .cardBackground:
            applyCardBackgroundViewShadow()
        case .modalCard:
            applyModalCardViewShadow()
        case .tableViewCell:
            applyTableViewCellShadowDefault()
        case .tableViewCellSecondary:
            applyTableViewCellShadowSecondary()
        case .actionButton:
            applyButtonShadowDefault()
        case let .custom(props):
            applyShadow(props: props)
        }
    }

    func removeShadow() {
        layer.shadowOpacity = 0
    }

    func addTransition(
        type: CATransitionType,
        subtype: CATransitionSubtype,
        duration: Double = 0.5
    ) {
        let transition = CATransition()

        transition.type = type
        transition.subtype = subtype
        transition.duration = duration
        transition.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)

        window?.layer.add(transition, forKey: kCATransition)
    }

    func addBounceAnimation(
        _ duration: Double = MavenConstants.animationDuration * (2 / 3)
    ) {
        let bounceAnimation = CAKeyframeAnimation(keyPath: "transform.scale")
        bounceAnimation.values = [1.0, 0.9, 0.85, 0.9, 0.925, 0.95, 0.975, 1.0]
        bounceAnimation.duration = TimeInterval(duration)
        bounceAnimation.calculationMode = .linear

        layer.add(bounceAnimation, forKey: nil)
    }

    func applyCornerRadius(_ value: CGFloat) {
        layer.cornerRadius = value
    }

    func applyActionButtonCornerRadius() {
        applyCornerRadius(15)
    }

    func applyMaxCornerRadius() {
        let cornerRadius = frame.height / 2
        applyCornerRadius(cornerRadius)
    }

    func maskCorners(_ maskedCorners: MaskedCorners?) {
        guard let maskedCorners = maskedCorners else {
            layer.maskedCorners = []
            return
        }

        layer.maskedCorners = maskedCorners.rawValue
    }

    func applyBorderColor(_ color: UIColor) {
        layer.borderColor = color.cgColor
    }

    func addGradient(
        color: UIColor
    ) {
        let color1 = color.cgColor
        let color2 = color.withAlphaComponent(0).cgColor
        let offset: CGFloat = 0
        let height = offset + bounds.height + MavenUtils().getSafeAreaBottomHeight()

        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = CGRect.init(x: 0, y: -5, width: bounds.width, height: height)
        gradientLayer.colors = [color1, color2]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0.1)
        gradientLayer.endPoint = CGPoint(x: 0, y: 0)

        layer.insertSublayer(gradientLayer, at: 0)
    }

    func hasSuperview(_ superview: UIView) -> Bool {
        return viewHasSuperview(self, superview: superview)
    }

    // MARK: - Private methods

    private func applyShadow(
        color: UIColor = .systemGray4,
        offset: CGSize = CGSize(width: 0, height: 0),
        radius: CGFloat = 3,
        opacity: Float = 0.5
    ) {
        layer.shadowColor = color.cgColor
        layer.shadowOffset = offset
        layer.shadowRadius = radius
        layer.shadowOpacity = opacity
    }

    private func applyShadow(props: ShadowProperties) {
        applyShadow(
            color: props.color,
            offset: props.offset,
            radius: props.radius,
            opacity: props.opacity)
    }

    private func applyCardBackgroundViewShadow() {
        applyShadow(
            color: .darkGray,
            radius: 5,
            opacity: 0.125)
    }

    private func applyModalCardViewShadow() {
        applyShadow(
            color: .listActionsViewShadow,
            offset: CGSize(width: 0, height: 10),
            radius: 33,
            opacity: 0.25)
    }

    private func applyTableViewCellShadowDefault() {
        applyShadow(
            color: .shadowGray2,
            offset: CGSize(width: 0, height: 6),
            radius: 6,
            opacity: 1)
    }

    private func applyTableViewCellShadowSecondary() {
        applyShadow(
            color: .shadowGray2,
            radius: 3,
            opacity: 0.25)
    }

    private func applyButtonShadowDefault() {
        applyShadow(
            color: .createShadowGray(val: 223),
            offset: CGSize(width: 0, height: 10),
            radius: 15,
            opacity: 0.1)
    }

    private func viewHasSuperview(_ view: UIView, superview: UIView) -> Bool {
        if let sview = view.superview {
            if sview === superview {
                return true
            } else {
                return viewHasSuperview(sview, superview: superview)
            }
        } else {
            return false
        }
    }
}
