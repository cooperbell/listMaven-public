import UIKit

class ItemActionsViewActionCollectionViewCell: UICollectionViewCell {
    // MARK: - IBOutlet

    @IBOutlet weak var button: UIButton!

    var viewModel: ItemActionsViewActionCellViewModelProtocol? {
        didSet {
            setupButton()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Setup Methods

    private func setupButton() {
        let titleColor = viewModel?.titleTextColor ?? .labelPrimary
        let backgroundColor = viewModel?.backgroundColor ?? .backgroundSecondary

        button.setTitle(viewModel?.titleText, for: .normal)
        button.setTitleColor(colors.get(titleColor), for: .normal)
        button.titleLabel?.font = MavenFonts.latoSemiBold.withSize(16)
        button.backgroundColor = colors.get(backgroundColor)
        button.applyCornerRadius(10)
        button.applyShadowProperties(for: .actionButton, theme: theme.theme)
    }

    // MARK: - Callbacks

    @IBAction func buttonTapped(_ sender: Any) {
        viewModel?.buttonTapped()
    }
}
