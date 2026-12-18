import UIKit
import SnapKit

class CustomImageTableViewCell: BaseUITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var customImageView: UIImageView!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public properties

    var viewModel: CustomImageTableViewCellViewModelProtocol? {
        didSet {
            setCellUI()
        }
    }

    // MARK: - Private setup methods

    private func setCellUI() {
        guard let imageName = viewModel?.imageName else {
            return
        }

        customImageView.image = mavenImage.get(imageName)

        if case let .square(sideLength) = viewModel?.orientation {
            customImageView.snp.makeConstraints { make in
                make.width.height.equalTo(sideLength)
                make.center.equalToSuperview()
            }
        } else {
            customImageView.snp.makeConstraints { make in
                make.leading.trailing.top.bottom.equalToSuperview()
            }
        }
    }
}
