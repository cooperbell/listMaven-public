import UIKit

class CategoryCollectionViewCell: UICollectionViewCell {
    // MARK: - Outlets

    @IBOutlet weak var imageBackgroundView: UIView!
    @IBOutlet weak var categoryImageView: UIImageView!

    // MARK: - Public properties

    var viewModel: CategoryCollectionViewCellViewModelProtocol? {
        didSet {
            setup()
        }
    }

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup methods

    private func setup() {
        categoryImageView.image = viewModel?.image
        setupImageBackgroundView()
    }

    private func setupImageBackgroundView() {
        if viewModel?.showBackgroundView ?? false {
            imageBackgroundView.isHidden = false
            imageBackgroundView.applyCornerRadius(20)
            imageBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
            imageBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
        } else {
            imageBackgroundView.isHidden = true
        }
    }
}
