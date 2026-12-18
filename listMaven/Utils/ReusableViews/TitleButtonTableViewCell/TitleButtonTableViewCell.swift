import UIKit

protocol LeftJustifiedTitleTableViewCellDelegate: AnyObject {
    func leftJustifiedTitleTableViewCellRightButtonTapped(_ leftJustifiedTitleTableViewCell: TitleButtonTableViewCell)
}

class TitleButtonTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var bottomSeparatorView: UIView!
    @IBOutlet weak var rightButton: UIButton!
    @IBOutlet weak var cellBackgroundViewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var cellBackgroundViewBottomConstraint: NSLayoutConstraint!

    // MARK: - Lifeycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Overrides

    override func setHighlighted(
        _ highlighted: Bool,
        animated: Bool
    ) {
        super.setHighlighted(highlighted, animated: animated)
        if viewModel?.showHighlightChange ?? true {
            let colorName: MavenColor = highlighted ? .highlightedSecondary : .backgroundSecondary
            cellBackgroundView.backgroundColor = colors.get(colorName)
        }
    }

    // MARK: - Private properties

    private let maxVerticalConstraint: CGFloat = 6

    private let minVerticalConstraint: CGFloat = 0

    // MARK: - Public properties

    var viewModel: TitleButtonTableViewCellViewModelProtocol? {
        didSet {
            setupSubiews()
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: LeftJustifiedTitleTableViewCellDelegate?

    // MARK: - Private functions

    private func setupSubiews() {
        isUserInteractionEnabled = viewModel?.isUserInteractionEnabled ?? true
        setupBackgroundView()
        setupSeparatorView()
        setupTitleLabel()
        setupSubtitleLabel()
        setupRightButton()
    }

    private func setupBackgroundView() {
        stylizeCellBackgroundView()

        if let maskedCorners = viewModel?.maskedCorners {
            cellBackgroundView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
            cellBackgroundView.maskCorners(maskedCorners)
            switch maskedCorners {
            case .top:
                cellBackgroundViewTopConstraint.constant = maxVerticalConstraint
                cellBackgroundViewBottomConstraint.constant = minVerticalConstraint
            case .bottom:
                cellBackgroundViewTopConstraint.constant = minVerticalConstraint
                cellBackgroundViewBottomConstraint.constant = maxVerticalConstraint
            case .all, .left, .right:
                cellBackgroundViewTopConstraint.constant = maxVerticalConstraint
                cellBackgroundViewBottomConstraint.constant = maxVerticalConstraint
            }
        } else {
            cellBackgroundView.layer.maskedCorners = []
            cellBackgroundViewBottomConstraint.constant = minVerticalConstraint
            cellBackgroundViewTopConstraint.constant = minVerticalConstraint
        }
    }

    private func setupSeparatorView() {
        bottomSeparatorView.isHidden = !(viewModel?.showBottomSeparator ?? true)
        bottomSeparatorView.backgroundColor = colors.get(.separator)
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText

        let textColor = viewModel?.titleTextColor ?? .labelPrimary
        titleLabel.textColor = colors.get(textColor)

        let font = viewModel?.titleFont ?? MavenFonts.latoMedium.withSize(15)
        titleLabel.font = font
    }

    private func setupSubtitleLabel() {
        subtitleLabel.isHidden = viewModel?.hideSubtitle ?? true
        subtitleLabel.text = viewModel?.subtitleText

        let textColor = viewModel?.subtitleTextColor ?? .labelSecondary
        subtitleLabel.textColor = colors.get(textColor)

        let font = viewModel?.subtitleFont ?? MavenFonts.latoMedium.withSize(15)
        subtitleLabel.font = font
    }

    private func setupRightButton() {
        guard
            let imageName = viewModel?.rightButtonImageName,
            let imageNormal = mavenImage.get(imageName)
        else {
            rightButton.isHidden = true
            return
        }

        rightButton.isHidden = false
        rightButton.setImage(imageNormal, for: .normal)

        if let highlightedImageName = viewModel?.rightButtonImageHighlightedName {
            let imageHighlighted = mavenImage.get(highlightedImageName)
            rightButton.setImage(imageHighlighted, for: .highlighted)
        }

        if let userInteractionEnabled = viewModel?.buttonInteractionEnabled {
            rightButton.isUserInteractionEnabled = userInteractionEnabled
        }

        if #available(iOS 14.0, *), let menu = viewModel?.rightButtonMenu {
            rightButton.menu = menu
            rightButton.showsMenuAsPrimaryAction = true
        } else {
            rightButton.addTarget(self, action: #selector(rightButtonTapped), for: .touchUpInside)
        }
    }

    private func stylizeCellBackgroundView() {
        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
    }

    // MARK: - Callbacks

    @objc func rightButtonTapped(_ sender: Any) {
        delegate?.leftJustifiedTitleTableViewCellRightButtonTapped(self)
    }
}
