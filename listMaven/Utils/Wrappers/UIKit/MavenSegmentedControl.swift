import Foundation
import UIKit

class MavenSegmentedControl: UISegmentedControl {
    // MARK: - Private properties

    private let segmentInset: CGFloat = 6

    private let cornerRadius: CGFloat = 15

    private let segmentCornerRadius: CGFloat = 13

    private var segmentImage: UIImage? {
        UIImage(color: colors.get(.segmentedControlForeground))
    }

    private let font = MavenFonts.latoMedium.withSize(14)

    private var fontColor: UIColor {
        colors.get(.labelPrimary)
    }

    // MARK: - Public properties

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Overridden Methods

    override func layoutSubviews() {
        super.layoutSubviews()

        stylizeBackground()
        stylizeForeground()
    }

    // MARK: - Private Methods

    private func stylizeBackground() {
        layer.cornerRadius = cornerRadius
        backgroundColor = colors.get(.segmentedControlBackground)
        if let font = font {
            setTitleTextAttributes([.font: font, .foregroundColor: fontColor], for: .normal)
        }
    }

    private func stylizeForeground() {
        let foregroundIndex = numberOfSegments
        guard
            subviews.indices.contains(foregroundIndex),
            let foregroundImageView = subviews[foregroundIndex] as? UIImageView
        else {
            return
        }

        foregroundImageView.bounds = foregroundImageView.bounds.insetBy(dx: segmentInset, dy: segmentInset)
        foregroundImageView.image = segmentImage
        foregroundImageView.layer.removeAnimation(forKey: "SelectionBounds")
        foregroundImageView.layer.masksToBounds = true
        foregroundImageView.applyCornerRadius(segmentCornerRadius)
    }
}
