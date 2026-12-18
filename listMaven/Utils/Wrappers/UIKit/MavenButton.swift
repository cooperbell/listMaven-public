import UIKit

protocol MavenButtonProtocol: UIButton {
    func addHighlightedStateTarget(
        _ target: Any?,
        action: Selector
    )

    func attachDefaultHighlightChangeAnimation(
        highlightShape: MavenButton.DefaultHighlightShape,
        highlightColor: UIColor,
        defaultColor: UIColor
    )

    func setImage(
        _ imageName: ImageName,
        for state: UIControl.State
    )

    func setImageInsets(forAll inset: CGFloat)

    func setImageInsets(
        vertical vInset: CGFloat,
        horizontal hInset: CGFloat
    )
}

class MavenButton: UIButton, MavenButtonProtocol {
    // MARK: - Private properties

    private var target: Any?
    private var action: Selector?
    private var defaultAnimationHighlightColor: UIColor?
    private var defaultAnimationNormalColor: UIColor?

    // MARK: - Public Properties

    override var isHighlighted: Bool {
        didSet {
            guard
                target as? UIView != nil ||
                target as? UIViewController != nil
            else {
                return
            }

            _ = (target as AnyObject).perform(action, with: self)
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Enum

    enum DefaultHighlightShape {
        case fill
        case rounded
    }

    // MARK: - Public Methods

    func addHighlightedStateTarget(
        _ target: Any?,
        action: Selector
    ) {
        self.target = target
        self.action = action
    }

    func attachDefaultHighlightChangeAnimation(
        highlightShape: DefaultHighlightShape = .rounded,
        highlightColor: UIColor = .systemGray5,
        defaultColor: UIColor = .clear
    ) {
        target = self
        action = #selector(highlightStateChanged)
        defaultAnimationHighlightColor = highlightColor
        defaultAnimationNormalColor = defaultColor
        if highlightShape == .rounded {
            layer.cornerRadius = frame.height / 2
        }
    }

    func setImage(
        _ imageName: ImageName,
        for state: UIControl.State
    ) {
        let image = mavenImage.get(imageName)
        setImage(image, for: state)
    }

    func setImageInsets(
        forAll inset: CGFloat
    ) {
        imageEdgeInsets = UIEdgeInsets(top: inset, left: inset, bottom: inset, right: inset)
    }

    func setImageInsets(
        vertical vInset: CGFloat,
        horizontal hInset: CGFloat
    ) {
        imageEdgeInsets = UIEdgeInsets(top: vInset, left: hInset, bottom: vInset, right: hInset)
    }

    func setTitleColor(
        _ mavenColor: MavenColor,
        for state: UIControl.State
    ) {
        let color = colors.get(mavenColor)
        setTitleColor(color, for: state)
    }

    func setTitleFont(
        _ font: MavenFonts,
        size: CGFloat
    ) {
        titleLabel?.font = font.withSize(16)
    }

    func setBackgroundColor(
        _ mavenColor: MavenColor,
        for state: UIControl.State
    ) {
        clipsToBounds = true
        UIGraphicsBeginImageContext(CGSize(width: 1, height: 1))

        guard let context = UIGraphicsGetCurrentContext() else {
            return
        }

        let color = colors.get(mavenColor)
        context.setFillColor(color.cgColor)
        context.fill(CGRect(x: 0, y: 0, width: 1, height: 1))

        let colorImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        self.setBackgroundImage(colorImage, for: state)
    }

    // MARK: - Callbacks

    @objc func highlightStateChanged(_ sender: MavenButton) {
        UIView.animate(withDuration: MavenConstants.animationDuration) {
            self.backgroundColor = sender.isHighlighted ?
                self.defaultAnimationHighlightColor?.withAlphaComponent(0.85) :
                self.defaultAnimationNormalColor
        }
    }
}
