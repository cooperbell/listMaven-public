import UIKit

class ListTableViewSectionHeader: UITableViewHeaderFooterView {
    // MARK: - Outlets

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var categoryTypeImageView: UIImageView!
    @IBOutlet weak var optionsButton: MavenButton!
    @IBOutlet weak var collapseArrowImageView: UIImageView!
    @IBOutlet weak var separatorView: UIView!

    // MARK: - Public properties

    var viewModel: ListTableViewSectionHeaderViewModelProtocol? {
        didSet {
            stylizeCell()
            setCellUI()
        }
    }

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    var mavenImage: MavenImageProtocol = MavenImage()

    // MARK: - Private functions

    private func stylizeCell() {
        tintColor = colors.get(.backgroundPrimary)
    }

    private func setCellUI() {
        setupTitleLabel()
        setupCategoryTypeImageView()
        setupOptionsButton()
        setupCollapseArrowImageView()
        setupSeparatorView()
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelSecondary)
        titleLabel.font = MavenFonts.latoBold.withSize(15)
    }

    private func setupCategoryTypeImageView() {
        let imageName = viewModel?.categoryImageName ?? .categoryOther
        categoryTypeImageView.image = mavenImage.get(imageName)
    }

    private func setupOptionsButton() {
        if #available(iOS 14.0, *) {
            optionsButton.menu = viewModel?.optionsButtonMenu
            optionsButton.showsMenuAsPrimaryAction = true
        } else {
            optionsButton.addTarget(
                self,
                action: #selector(optionsButtonTapped),
                for: .touchUpInside)
        }

        guard viewModel?.showOptionsButton ?? false else {
            optionsButton.isHidden = true
            return
        }

        let image = mavenImage.get(.moreGray)
        optionsButton.setImage(image, for: .normal)
        optionsButton.isHidden = false
    }

    private func setupCollapseArrowImageView() {
        guard let imageName = viewModel?.collapseArrowImageName else {
            return
        }

        collapseArrowImageView.image = mavenImage.get(imageName)
    }

    private func setupSeparatorView() {
        separatorView.backgroundColor = colors.get(.listViewSeparator)
        separatorView.applyMaxCornerRadius()
        separatorView.maskCorners(.left)
    }

    // MARK: - Callbacks

    @objc func optionsButtonTapped(_ sender: Any) {
        viewModel?.optionsButtonTapped()
    }

    @IBAction func collapseArrowButtonTapped(_ sender: Any) {
        viewModel?.gestureViewTapped()
    }
}
