import UIKit

extension UIColor {
    static var mavenOffBlack: UIColor {
        makeColor(rgb: 45, blueTint: true)
    }

    static var mavenOffWhite: UIColor {
        makeColor(rgb: 227)
    }

    static var mavenGreen: UIColor {
        makeColor(
            red: 116,
            green: 198,
            blue: 63)
    }

    static var mavenRed: UIColor {
        makeColor(
            red: 241,
            green: 67,
            blue: 54)
    }

    static var mavenRedHighlighted: UIColor {
        makeColor(
            red: 248,
            green: 174,
            blue: 167)
    }

    static var mavenGreenHighlighted: UIColor { // 0.475
        makeColor(
            red: 55,
            green: 94,
            blue: 30)
    }

    static var mavenGrayDark: UIColor {
        makeColor(rgb: 130)
    }

    static var mavenGrayLight: UIColor {
        makeColor(rgb: 160, blueTint: true)
    }

    static var mavenGrayExtraDark: UIColor {
        makeColor(rgb: 100)
    }

    static var mavenGrayExtraExtraDark: UIColor {
        makeColor(rgb: 80)
    }

    static var mavenGrayExtraLight: UIColor {
        makeColor(rgb: 190, blueTint: true)
    }

    static var mavenGrayExtraExtraLight: UIColor {
        makeColor(rgb: 210, blueTint: true)
    }

    static var backgroundPrimaryLight: UIColor {
        makeColor(rgb: 245)
    }

    static var backgroundPrimaryDark: UIColor {
        makeColor(rgb: 29)
    }

    static var backgroundSecondaryDark: UIColor {
        makeColor(rgb: 47)
    }

    static var cardViewBackgroundLight: UIColor {
        makeColor(rgb: 243)
    }

    static var separatorLight: UIColor {
        makeColor(rgb: 240)
    }

    static var separatorDark: UIColor {
        makeColor(rgb: 25)
    }

    static var segmentedControl: UIColor {
        makeColor(rgb: 241, blueTint: true)
    }

    static var disabledGrayLight: UIColor {
        makeColor(rgb: 230, blueTint: true)
    }

    static var disabledGrayDark: UIColor {
        makeColor(rgb: 17)
    }

    static var listActionsViewShadow: UIColor {
        makeColor(rgb: 142)
    }

    static var listActionsViewSeparatorLight: UIColor {
        makeColor(rgb: 194)
    }

    static var listActionsViewSeparatorDark: UIColor {
        makeColor(rgb: 10)
    }

    static var listViewSeparatorLight: UIColor {
        makeColor(rgb: 225, blueTint: true)
    }

    static var listViewSeparatorDark: UIColor {
        makeColor(rgb: 55)
    }

    static var listViewItemPropBackgroundCheckedDark: UIColor {
        makeColor(rgb: 45)
    }

    static var listViewItemPropBackgroundCheckedLight: UIColor {
        makeColor(rgb: 230, blueTint: true)
    }

    static var listViewItemPropBackgroundNormalDark: UIColor {
        makeColor(rgb: 59)
    }

    static var listViewItemPropTitleCheckedDark: UIColor {
        makeColor(rgb: 173)
    }

    static var listViewItemPropTitleCheckedLight: UIColor {
        makeColor(rgb: 170, blueTint: true)
    }

    static var dimmerView: UIColor {
        makeColor(rgb: 125, blueTint: true)
    }

    static var shadowGray: UIColor {
        makeColor(rgb: 165)
    }

    static var shadowGray2: UIColor {
        makeColor(rgb: 242)
    }

    static var highlightedPrimaryDark: UIColor {
        makeColor(rgb: 63)
    }

    static var highlightedPrimaryLight: UIColor {
        makeColor(rgb: 215)
    }

    static var highlightedSecondaryDark: UIColor {
        makeColor(rgb: 90)
    }

    static var googleBlue: UIColor {
        makeColor(
            red: 66,
            green: 133,
            blue: 244)
    }

    static var googleBlueHighlighted: UIColor {
        makeColor(
            red: 41,
            green: 90,
            blue: 162)
    }

    // MARK: - Methods

    static func createShadowGray(val: CGFloat = 165) -> UIColor {
        makeColor(rgb: val)
    }

    private static func makeColor(
        rgb: CGFloat,
        blueTint: Bool = false,
        alpha: CGFloat = 1
    ) -> UIColor {
        let red = rgb
        let green = rgb + (blueTint ? 2 : 0)
        let blue = rgb + (blueTint ? 4 : 0)

        return makeColor(
            red: red,
            green: green,
            blue: blue,
            alpha: alpha)
    }

    private static func makeColor(
        red: CGFloat,
        green: CGFloat,
        blue: CGFloat,
        alpha: CGFloat = 1
    ) -> UIColor {
        UIColor(
            red: red / 255,
            green: green / 255,
            blue: blue / 255,
            alpha: alpha)
    }
}
