import UIKit

extension UIBarButtonItem {
    convenience init(
        title: String?,
        target: Any?,
        action: Selector?
    ) {
        self.init(title: title, style: .plain, target: target, action: action)
        tintColor = MavenColors().get(.labelPrimary)
        setFont(.latoBold, size: 17)
    }

    func setFont(_ fontName: MavenFonts, size: CGFloat) {
        guard
            let font = UIFont(name: fontName.rawValue, size: size)
        else {
            return
        }

        setTitleTextAttributes([.font: font], for: .normal)
        setTitleTextAttributes([.font: font], for: .highlighted)
        setTitleTextAttributes([.font: font], for: .selected)
        setTitleTextAttributes([.font: font], for: .focused)
        setTitleTextAttributes([.font: font], for: .disabled)
    }
}
