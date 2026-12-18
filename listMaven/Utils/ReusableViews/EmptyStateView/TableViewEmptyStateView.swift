import Foundation
import UIKit
import SnapKit

class TableViewEmptyStateView: UIView {
    // MARK: - Private properties

    private let maxWidthImage: CGFloat = 260

    private let maxHeightImage: CGFloat = 150

    private var titleLabel: UILabel = {
        let titleLabel = UILabel()
        titleLabel.textAlignment = .center
        titleLabel.adjustsFontSizeToFitWidth = true

        return titleLabel
    }()

    private let imageView: UIImageView = {
        UIImageView()
    }()

    // MARK: - Public properties

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Public methods

    func create(
        tableView: UITableView,
        titleText: NSAttributedString?,
        imageName: ImageName?
    ) -> UIView {
        frame = CGRect(x: 0, y: 0, width: tableView.frame.width, height: tableView.frame.height)
        backgroundColor = .clear

        let imageView = self.imageView
        if let imageName = imageName {
            imageView.image = mavenImage.get(imageName)
        }

        let titleLabel = self.titleLabel
        titleLabel.attributedText = titleText
        titleLabel.numberOfLines = 2
        titleLabel.textColor = colors.get(.labelSecondary)

        addSubview(imageView)
        addSubview(titleLabel)

        imageView.snp.makeConstraints {
            $0.centerX.equalToSuperview()
            $0.centerY.equalToSuperview().offset(-100)
            $0.width.equalTo(imageView.snp.height).multipliedBy(maxWidthImage / maxHeightImage)
            $0.leading.trailing.greaterThanOrEqualTo(40)
            $0.width.height.equalToSuperview().priority(.high)
            $0.height.lessThanOrEqualTo(maxHeightImage)
        }

        titleLabel.snp.makeConstraints {
            $0.centerX.equalToSuperview()
            $0.top.equalTo(imageView.snp.bottom).offset(30)
            $0.leading.equalTo(30)
            $0.trailing.equalTo(-30)
        }

        return self
    }
}
