import Foundation
import UIKit

protocol MavenColorsProtocol {
    var mavenTheme: MavenThemeProtocol { get set }
    func get(_ color: MavenColor) -> UIColor
}

enum MavenColor {
    case labelPrimary
    case labelPrimaryReversed
    case labelSecondary
    case labelTertiary
    case backgroundPrimary
    case backgroundSecondary
    case cardBackgroundView
    case listViewItemPropBackgroundNormal
    case listViewItemPropBackgroundChecked
    case listViewItemPropTitleChecked
    case dimmerView
    case separator
    case textViewPlaceholder
    case highlightedPrimary
    case highlightedSecondary
    case segmentedControlBackground
    case segmentedControlForeground
    case disabled
    case listActionsSeparator
    case listViewSeparator
    case destructive
    case destructiveHighlighted
    case green
    case greenHighlighted
    case white
}

// TODO: Tech debt
extension UIColor {
    static var labelPrimary: UIColor {
        MavenColors().get(.labelPrimary)
    }
}

class MavenColors: MavenColorsProtocol {
    // MARK: - Public properties

    var mavenTheme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Public methods

    func get(_ color: MavenColor) -> UIColor {
        themeMapping[color]?[mavenTheme.theme] ?? .clear
    }

    // MARK: - Private properties

    private var themeMapping: [MavenColor: [Theme: UIColor]] {
        [
            .labelPrimary: [
                .light: .mavenOffBlack,
                .dark: .mavenOffWhite
            ],

            .labelPrimaryReversed: [
                .light: .white,
                .dark: .mavenOffBlack
            ],

            .labelSecondary: [
                .light: .mavenGrayLight,
                .dark: .mavenGrayDark
            ],

            .labelTertiary: [
                .light: .mavenGrayExtraLight,
                .dark: .mavenGrayExtraDark
            ],

            .textViewPlaceholder: [
                .light: .mavenGrayExtraExtraLight,
                .dark: .mavenGrayExtraExtraDark
            ],

            .backgroundPrimary: [
                .light: .backgroundPrimaryLight,
                .dark: .backgroundPrimaryDark
            ],

            .backgroundSecondary: [
                .light: .white,
                .dark: .backgroundSecondaryDark
            ],

            .cardBackgroundView: [
                .light: .cardViewBackgroundLight,
                .dark: .backgroundPrimaryDark
            ],

            .listViewItemPropBackgroundNormal: [
                .light: .mavenOffWhite,
                .dark: .listViewItemPropBackgroundNormalDark
            ],

            .listViewItemPropBackgroundChecked: [
                .light: .listViewItemPropBackgroundCheckedLight,
                .dark: .listViewItemPropBackgroundCheckedDark
            ],

            .listViewItemPropTitleChecked: [
                .light: .listViewItemPropTitleCheckedLight,
                .dark: .listViewItemPropTitleCheckedDark
            ],

            .dimmerView: [
                .light: .dimmerView,
                .dark: .black
            ],

            .separator: [
                .light: .separatorLight,
                .dark: .separatorDark
            ],

            .highlightedPrimary: [
                .light: .highlightedPrimaryLight,
                .dark: .highlightedPrimaryDark
            ],

            .highlightedSecondary: [
                .light: .mavenOffWhite,
                .dark: .highlightedSecondaryDark
            ],

            .segmentedControlBackground: [
                .light: .segmentedControl,
                .dark: .backgroundSecondaryDark
            ],

            .segmentedControlForeground: [
                .light: .white,
                .dark: .backgroundPrimaryDark
            ],

            .disabled: [
                .light: .disabledGrayLight,
                .dark: .disabledGrayDark
            ],

            .listActionsSeparator: [
                .light: .listActionsViewSeparatorLight,
                .dark: .listActionsViewSeparatorDark
            ],

            .listViewSeparator: [
                .light: .listViewSeparatorLight,
                .dark: .listViewSeparatorDark
            ],

            .destructive: [
                .light: .mavenRed,
                .dark: .mavenRed
            ],

            .destructiveHighlighted: [
                .light: .mavenRedHighlighted,
                .dark: .mavenRedHighlighted
            ],

            .green: [
                .light: .mavenGreen,
                .dark: .mavenGreen
            ],

            .greenHighlighted: [
                .light: .mavenGreenHighlighted,
                .dark: .mavenGreenHighlighted
            ],

            .white: [
                .light: .white,
                .dark: .white
            ]
        ]
    }
}
