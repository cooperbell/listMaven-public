import Foundation

@testable import listMaven
@testable import NotificationBannerSwift

class FakeMavenNotificationBanner: MavenNotificationBannerProtocol {
    var mavenImage: MavenImageProtocol = FakeMavenImage()

    var showCapturedContextParam: MavenNotificationBanner.Context?
    var showCapturedMessageParam: String?
    var showCapturedStyleParam: BannerStyle?
    var showCapturedOnTapClosure: (() -> Void)?
    
    func show(
        context: MavenNotificationBanner.Context,
        message: String,
        style: BannerStyle,
        onTap: (() -> Void)?) {
        showCapturedContextParam = context
        showCapturedMessageParam = message
        showCapturedStyleParam = style
        showCapturedOnTapClosure = onTap
    }
    
    var dismissIfNeededCalled = false
    
    func dismissIfNeeded() {
        dismissIfNeededCalled = true
    }
}
