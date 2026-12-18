import UIKit

class ItemPropertyCollectionViewCell: UICollectionViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var button: UIButton!
    @IBOutlet weak var buttonHeightConstraint: NSLayoutConstraint!
    
    // MARK: - Public Properties

    var viewModel: ItemPropertyViewCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup Methods

    private func setupSubviews() {
        setupButton()
        setupLongPressRecognizer()
    }

    private func setupButton() {
        button.isEnabled = viewModel?.enabled ?? true
        button.setAttributedTitle(viewModel?.attributedTitle, for: .normal)
        buttonHeightConstraint.constant = viewModel?.buttonHeight ?? 35
        button.applyCornerRadius(10)

        if viewModel?.viewType == .filled {
            let color = viewModel?.backgroundColor ?? .backgroundSecondary
            button.backgroundColor = colors.get(color)
            button.applyBorderColor(.clear)
        } else {
            button.backgroundColor = .clear
            button.layer.borderWidth = 1.5

            let borderColor = viewModel?.borderColor ?? .labelPrimary
            button.applyBorderColor(colors.get(borderColor))
        }
    }

    private func setupLongPressRecognizer() {
        let longPressRecognizer = UILongPressGestureRecognizer(
            target: self,
            action: #selector(buttonLongPressed))
        longPressRecognizer.delaysTouchesBegan = true
        button.addGestureRecognizer(longPressRecognizer)
    }

    // MARK: - Callbacks

    @IBAction func buttonTapped(_ sender: Any) {
        viewModel?.buttonTapped()
    }

    @objc func buttonLongPressed(
        gestureReconizer: UILongPressGestureRecognizer
    ) {
        guard gestureReconizer.state == .began else {
            return
        }

        viewModel?.buttonLongPressed()
    }
}
