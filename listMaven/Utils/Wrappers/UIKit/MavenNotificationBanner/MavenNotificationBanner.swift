import Foundation
import NotificationBannerSwift
import SnapKit

protocol MavenNotificationBannerProtocol {
    func show(
        context: MavenNotificationBanner.Context,
        message: String,
        style: BannerStyle,
        onTap: (() -> Void)?
    )
    func dismissIfNeeded()
}

class MavenNotificationBanner: MavenNotificationBannerProtocol {
    // MARK: - Init

    init(
        bannerPosition: BannerPosition = .top,
        duration: TimeInterval = 3.5,
        titleFont: UIFont? = MavenFonts.latoSemiBold.withSize(15),
        subtitleFont: UIFont? = MavenFonts.latoMedium.withSize(14),
        cornerRadius: CGFloat = 15,
        shadowColor: UIColor = .shadowGray,
        shadowOpacity: CGFloat = 0.5,
        shadowBlurRadius: CGFloat = 5,
        hapticOn: Bool = true
    ) {
        self.bannerPosition = bannerPosition
        self.duration = duration
        self.titleFont = titleFont
        self.subtitleFont = subtitleFont
        self.cornerRadius = cornerRadius
        self.shadowColor = shadowColor
        self.shadowOpacity = shadowOpacity
        self.shadowBlurRadius = shadowBlurRadius
        self.hapticOn = hapticOn
    }

    // MARK: - Public properties

    var notificationFeedbackGenerator: MavenNotificationFeedbackGeneratorProtocol = MavenNotificationFeedbackGenerator()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Enum

    enum Context {
        case sendViaListMaven
        case general
    }

    // MARK: - Private properties

    private var bannerPosition: BannerPosition
    private var duration: TimeInterval
    private var titleFont: UIFont?
    private var subtitleFont: UIFont?
    private var cornerRadius: CGFloat
    private var shadowColor: UIColor
    private var shadowOpacity: CGFloat
    private var shadowBlurRadius: CGFloat
    private var hapticOn: Bool
    private var banner: FloatingNotificationBanner?
    private var notificationData: MavenNotificationDataProtocol?

    // MARK: - Public methods

    func show(
        context: Context,
        message: String,
        style: BannerStyle,
        onTap: (() -> Void)?
    ) {
        notificationData = getNotificationData(for: context, style: style)
        let shadowOpacity = theme.isLight ? shadowOpacity : 0

        banner = createBanner(
            title: notificationData?.title,
            subtitle: message,
            style: style,
            onTap: onTap)

        banner?.show(
            bannerPosition: bannerPosition,
            cornerRadius: cornerRadius,
            shadowColor: shadowColor,
            shadowOpacity: shadowOpacity,
            shadowBlurRadius: shadowBlurRadius,
            shadowOffset: .init(horizontal: 0, vertical: 5))

        if hapticOn {
            generateNotifFeedbackFor(style)
        }
    }

    func dismissIfNeeded() {
        if let banner = banner {
            banner.dismiss()
        }
    }

    // MARK: - Private methods

    private func getNotificationData(
        for context: Context,
        style: BannerStyle
    ) -> MavenNotificationDataProtocol? {
        switch context {
        case .sendViaListMaven:
            return SendViaListMavenNotificationData(style: style)
        default:
            return nil
        }
    }

    private func createBanner(
        title: String?,
        subtitle: String,
        style: BannerStyle,
        onTap tapped: (() -> Void)?
    ) -> FloatingNotificationBanner {
        let titleFont = title == nil ? nil : self.titleFont

        let banner = FloatingNotificationBanner(
            title: title,
            subtitle: subtitle,
            titleFont: titleFont,
            titleColor: colors.get(.labelPrimary),
            subtitleFont: subtitleFont,
            subtitleColor: colors.get(.labelPrimary),
            leftView: notificationData?.leftView,
            style: style,
            colors: self)

        banner.haptic = .none
        banner.duration = duration
        banner.onTap = { tapped?() }

        return banner
    }

    private func generateNotifFeedbackFor(_ style: BannerStyle) {
        var feedbackType: UINotificationFeedbackGenerator.FeedbackType
        switch style {
        case .danger:
            feedbackType = .error
        default:
            feedbackType = .success
        }
        notificationFeedbackGenerator.notificationOccurred(feedbackType)
    }
}

// MARK: - BannerColorsProtocol

extension MavenNotificationBanner: BannerColorsProtocol {
    func color(for style: BannerStyle) -> UIColor {
        switch style {
        case .danger, .info, .success, .warning:
            return colors.get(.backgroundPrimary)
        case .customView:
            return .clear
        }
    }
}
