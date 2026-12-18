import UIKit
import Toast_Swift

class ItemAddConfirmToastView: UIView {
    // MARK: - Public properties

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    func build(
        _ message: String,
        image: UIImage,
        style: ToastStyle
    ) -> UIView {
        backgroundColor = style.backgroundColor
        layer.cornerRadius = style.cornerRadius
        autoresizingMask = [
            .flexibleLeftMargin,
            .flexibleRightMargin,
            .flexibleTopMargin,
            .flexibleBottomMargin
        ]

        let messageLabel = UILabel()
        messageLabel.text = message
        messageLabel.numberOfLines = style.messageNumberOfLines
        messageLabel.font = style.messageFont
        messageLabel.textAlignment = style.messageAlignment
        messageLabel.lineBreakMode = .byTruncatingTail
        messageLabel.textColor = style.messageColor
        messageLabel.backgroundColor = .clear

        let maxMessageSize = CGSize(
            width: (self.bounds.size.width * style.maxWidthPercentage) - style.imageSize.width,
            height: self.bounds.size.height * style.maxHeightPercentage)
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

        let separatorView = UIView()
        separatorView.backgroundColor = colors.get(.disabled)
        separatorView.applyMaxCornerRadius()
        let separatorViewOrigin = CGPoint(
            x: messageLabelFrame.maxX + style.horizontalPadding,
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
            y: messageLabelFrame.origin.y + ((messageLabel.bounds.size.height - style.imageSize.height) / 2))
        let imageViewSize = CGSize(
            width: style.imageSize.width,
            height: style.imageSize.height)
        let imageViewFrame = CGRect(
            origin: imageViewOrigin,
            size: imageViewSize)
        imageView.frame = imageViewFrame

        let viewWidth = messageLabel.frame.size.width +
            separatorView.frame.size.width +
            imageView.frame.size.width +
            (style.horizontalPadding * 4)
        let viewHeight = max(
            (messageLabelFrame.origin.y + messageLabelFrame.size.height + style.verticalPadding),
            (imageViewFrame.size.height + (style.verticalPadding * 2.0)))

        let viewOrigin = CGPoint(x: 0, y: 0)
        let viewSize = CGSize(width: viewWidth, height: viewHeight)
        frame = CGRect(
            origin: viewOrigin,
            size: viewSize)

        addSubview(messageLabel)
        addSubview(separatorView)
        addSubview(imageView)

        return self
    }
}
