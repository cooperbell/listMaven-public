import UIKit

extension UINavigationItem {
    func setLeftAlignedTitle(
        _ title: String,
        subtitle: String? = nil
    ) {
        var arrangedSubviews: [UIView] = []

        let titleLabel = UILabel()
        titleLabel.text = title
        let fontSize: CGFloat = subtitle != nil ? 20 : 24
        titleLabel.font = MavenFonts.latoBold.withSize(fontSize)
        titleLabel.textColor = MavenColors().get(.labelPrimary)
        arrangedSubviews.append(titleLabel)

        var stackViewWidth = titleLabel.frame.size.width
        if let subtitle = subtitle {
            let subtitleLabel = UILabel()
            subtitleLabel.text = subtitle
            subtitleLabel.font = MavenFonts.latoSemiBold.withSize(15)
            subtitleLabel.textColor = MavenColors().get(.labelSecondary)
            arrangedSubviews.append(subtitleLabel)

            stackViewWidth = max(titleLabel.frame.size.width, subtitleLabel.frame.size.width)
        }

        let stackView = UIStackView(arrangedSubviews: arrangedSubviews)
        stackView.distribution = .equalCentering
        stackView.axis = .vertical
        stackView.alignment = .leading

        stackView.frame = CGRect(x: 0, y: 0, width: stackViewWidth, height: 56)
        let titleBarButton = UIBarButtonItem(customView: stackView)

        leftBarButtonItem = titleBarButton
    }
}
