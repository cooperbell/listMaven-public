import Foundation
import UIKit
import NotificationBannerSwift

struct SendViaListMavenNotificationData: MavenNotificationDataProtocol {
    // MARK: - Init

    init(style: BannerStyle) {
        self.style = style
    }

    // MARK: - Public properties

    var title: String = "SEND VIA LISTMAVEN"

    var leftView: UIView? {
        createSendViaListMavenLeftView()
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Private properties

    private var style: BannerStyle

    private var leftViewBackgroundColor: UIColor {
        style == .danger ?
            .mavenRed :
            .mavenGreen
    }

    // MARK: - Private methods

    private func createSendViaListMavenLeftView() -> UIView {
        let image = mavenImage.get(.send)
        let imageView = UIImageView(image: image)

        let leftView = UIView(frame: CGRect(x: 0, y: 0, width: 41, height: 41))
        leftView.backgroundColor = leftViewBackgroundColor
        leftView.applyCornerRadius(12)
        leftView.addSubview(imageView)
        imageView.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.height.width.equalTo(20)
        }

        return leftView
    }
}
