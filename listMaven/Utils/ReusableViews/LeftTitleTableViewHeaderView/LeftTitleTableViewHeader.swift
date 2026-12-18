import UIKit

class LeftTitleTableViewHeader: UITableViewHeaderFooterView {
    // MARK: - Outlets

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var bottomSeparatorView: UIView!

    // MARK: - Public properties

    var viewModel: LeftTitleTableViewHeaderViewModelProtocol? {
        didSet {
            setCellUI()
        }
    }

    // MARK: - Private functions

    private func setCellUI() {
        guard let viewModel = viewModel else {
            return
        }

        titleLabel.text = viewModel.titleText
        titleLabel.font = MavenFonts.latoSemiBold.withSize(viewModel.titleFontSize)

        contentView.backgroundColor = viewModel.backgroundColor
        bottomSeparatorView.isHidden = !viewModel.showBottomSeparatorView
    }
}
