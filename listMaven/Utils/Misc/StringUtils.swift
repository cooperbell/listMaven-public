import UIKit

enum StringUtils {
    // MARK: - Public Static Methods

    public static func createImageTitleAttrText(
        image: UIImage?,
        imageSideLength: CGFloat,
        title: String,
        textColor: UIColor? = nil,
        font: UIFont?,
        separatorSpaces: Int = 1
    ) -> NSAttributedString {
        let fullString = NSMutableAttributedString(string: "")
        let imageAttrStr = createImageAttrStr(image: image, imageSideLength: imageSideLength, font: font)
        let spaces = String(repeating: " ", count: separatorSpaces)
        let titleAttrStr = StringUtils.createTitleAttrStr(title: "\(spaces)\(title)", textColor: textColor, font: font)

        fullString.append(imageAttrStr)
        fullString.append(titleAttrStr)

        return fullString
    }

    public static func createCenteredImageTitleAttrText(
        firstString: String,
        secondString: String,
        image: UIImage?,
        imageSideLength: CGFloat,
        textColor: UIColor? = nil,
        font: UIFont? = nil
    ) -> NSAttributedString {
        let fullString = NSMutableAttributedString(string: "")
        let firstAttrString = StringUtils.createTitleAttrStr(title: "\(firstString) ", textColor: textColor, font: font)
        let secondAttrString = StringUtils.createTitleAttrStr(title: " \(secondString)", textColor: textColor, font: font)
        let imageAtt = createImageAttrStr(image: image, imageSideLength: imageSideLength, font: font)

        fullString.append(firstAttrString)
        fullString.append(imageAtt)
        fullString.append(secondAttrString)

        return fullString
    }

    public static func createTitleAttrStr(
        title: String,
        textColor: UIColor? = nil,
        font: UIFont? = nil
    ) -> NSAttributedString {
        var attributes: [NSAttributedString.Key: Any] = [:]

        if let textColor = textColor {
            attributes[.foregroundColor] = textColor
        }

        if let font = font {
            attributes[.font] = font
        }

        return NSAttributedString(string: title, attributes: attributes)
    }

    static func createDynamicTitleSubtitleString(
        str1: String?,
        str2: String?,
        colors: MavenColorsProtocol = MavenColors()
    ) -> NSAttributedString {
        let compositeStr = NSMutableAttributedString()

        if let str1 = str1, !str1.isEmpty {
            let prefix = StringUtils.createTitleAttrStr(
                title: str1,
                textColor: colors.get(.labelPrimary),
                font: MavenFonts.latoMedium.withSize(20))

            compositeStr.append(prefix)

            if let str2 = str2 {
                let suffix = StringUtils.createTitleAttrStr(
                    title: "\n\(str2)",
                    textColor: colors.get(.labelSecondary),
                    font: MavenFonts.latoMedium.withSize(14))

                compositeStr.append(suffix)
                let range = (compositeStr.string as NSString).range(of: compositeStr.string)
                let paragraphStyle = NSMutableParagraphStyle()
                paragraphStyle.lineSpacing = 7
                compositeStr.addAttribute(.paragraphStyle, value: paragraphStyle, range: range)
            }
        } else if let str2 = str2 {
            let prefix = StringUtils.createTitleAttrStr(
                title: str2,
                textColor: colors.get(.labelPrimary),
                font: MavenFonts.latoMedium.withSize(16))
            compositeStr.append(prefix)
        }

        return compositeStr
    }

    // MARK: - Private Static Methods

    private static func createImageAttrStr(
        image: UIImage?,
        imageSideLength: CGFloat,
        font: UIFont?
    ) -> NSAttributedString {
        let proposedY = ((font?.capHeight ?? 0) - imageSideLength).rounded() / 2
        let image1Attachment = NSTextAttachment()
        image1Attachment.image = image
        image1Attachment.bounds = CGRect(
            x: 0,
            y: proposedY,
            width: imageSideLength,
            height: imageSideLength)

        return NSAttributedString(attachment: image1Attachment)
    }
}
