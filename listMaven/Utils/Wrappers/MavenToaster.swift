import Foundation
import Toast_Swift

protocol MavenToasterProtocol {
    func showToast(
        message: String,
        context: ToastContext,
        onView view: UIView,
        completion: @escaping (Bool) -> Void
    )

    func showToastWithUndo(
        message: String,
        onView view: UIView,
        completion: @escaping (Bool) -> Void
    )

    func dismissActiveToasts(onView view: UIView)
}

enum ToastContext {
    case normal
    case error
}

class MavenToaster: MavenToasterProtocol {
    // MARK: - Private Properties

    private var style: ToastStyle = {
        var colors: MavenColorsProtocol = MavenColors()
        var style = ToastStyle()
        style.horizontalPadding = 12.5
        style.backgroundColor = colors.get(.backgroundSecondary)
        style.imageSize = CGSize(width: 16, height: 16)
        style.messageColor = colors.get(.labelPrimary)
        style.messageAlignment = .center
        if let font = MavenFonts.latoSemiBold.withSize(16) {
            style.messageFont = font
        }
        return style
    }()

    // MARK: - Public Properties

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Public Methods

    func showToast(
        message: String,
        context: ToastContext,
        onView view: UIView,
        completion: @escaping (Bool) -> Void
    ) {
        let image = context == .error ? mavenImage.get(.alertDestructive) : nil
        view.makeToast(message, position: .bottom, image: image, style: style) { didTap in
            completion(didTap)
        }
    }

    func showToastWithUndo(
        message: String,
        onView view: UIView,
        completion: @escaping (Bool) -> Void
    ) {
        guard let undoImage = mavenImage.get(.undoPrimary) else {
            return
        }

        let toastView = buildTitleImageToastView(
            message,
            image: undoImage,
            onView: view)
        view.showToast(toastView, position: .bottom) { didTap in
            completion(didTap)
        }
    }

    func dismissActiveToasts(onView view: UIView) {
        view.hideAllToasts()
    }

    // MARK: - Private Methods

    private func buildTitleImageToastView(
        _ message: String,
        image: UIImage,
        onView view: UIView
    ) -> UIView {
        let wrapperView = buildWrapperView()
        let messageLabel = buildMessageLabel(message: message, superview: view)

        let separatorView = UIView()
        separatorView.backgroundColor = colors.get(.disabled)
        separatorView.applyMaxCornerRadius()
        let separatorViewOrigin = CGPoint(
            x: messageLabel.frame.maxX + style.horizontalPadding,
            y: style.verticalPadding)
        let separatorViewSize = CGSize(
            width: 2,
            height: messageLabel.frame.height)
        let separatorViewFrame = CGRect(
            origin: separatorViewOrigin,
            size: separatorViewSize)
        separatorView.frame = separatorViewFrame

        let imageView = UIImageView(image: image)
        imageView.contentMode = .scaleAspectFit
        let imageViewOrigin = CGPoint(
            x: separatorView.frame.maxX + style.horizontalPadding,
            y: messageLabel.frame.origin.y + ((messageLabel.bounds.size.height - style.imageSize.height) / 2))
        let imageViewSize = CGSize(
            width: style.imageSize.width,
            height: style.imageSize.height)
        let imageViewFrame = CGRect(
            origin: imageViewOrigin,
            size: imageViewSize)
        imageView.frame = imageViewFrame

        let wrapperWidth = messageLabel.frame.size.width +
            separatorView.frame.size.width +
            imageView.frame.size.width +
            (style.horizontalPadding * 4)
        let wrapperHeight = max(
            (messageLabel.frame.origin.y + messageLabel.frame.size.height + style.verticalPadding),
            (imageViewFrame.size.height + (style.verticalPadding * 2.0)))

        let wrapperViewOrigin = CGPoint(x: 0, y: 0)
        let wrapperViewSize = CGSize(
            width: wrapperWidth,
            height: wrapperHeight)
        let wrapperViewFrame = CGRect(
            origin: wrapperViewOrigin,
            size: wrapperViewSize)
        wrapperView.frame = wrapperViewFrame

        wrapperView.addSubview(messageLabel)
        wrapperView.addSubview(separatorView)
        wrapperView.addSubview(imageView)

        return wrapperView
    }

    private func buildWrapperView() -> UIView {
        let wrapperView = UIView()
        wrapperView.backgroundColor = style.backgroundColor
        wrapperView.layer.cornerRadius = style.cornerRadius
        wrapperView.autoresizingMask = [
            .flexibleLeftMargin,
            .flexibleRightMargin,
            .flexibleTopMargin,
            .flexibleBottomMargin
        ]

        return wrapperView
    }

    private func buildMessageLabel(
        message: String,
        superview: UIView
    ) -> UILabel {
        let messageLabel = UILabel()
        messageLabel.text = message
        messageLabel.numberOfLines = style.messageNumberOfLines
        messageLabel.font = style.messageFont
        messageLabel.textAlignment = style.messageAlignment
        messageLabel.lineBreakMode = .byTruncatingTail
        messageLabel.textColor = style.messageColor
        messageLabel.backgroundColor = .clear

        let maxMessageSize = CGSize(
            width: (superview.bounds.size.width * style.maxWidthPercentage) - style.imageSize.width,
            height: superview.bounds.size.height * style.maxHeightPercentage)
        let messageSize = messageLabel.sizeThatFits(maxMessageSize)
        let actualWidth = min(messageSize.width, maxMessageSize.width)
        let actualHeight = min(messageSize.height, maxMessageSize.height)

        let messageLabelOrigin = CGPoint(
            x: style.horizontalPadding,
            y: style.verticalPadding)
        let messageLabelSize = CGSize(
            width: actualWidth,
            height: actualHeight)
        let messageLabelFrame = CGRect(
            origin: messageLabelOrigin,
            size: messageLabelSize)
        messageLabel.frame = messageLabelFrame

        return messageLabel
    }
}
