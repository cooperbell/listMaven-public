import UIKit

class SearchBarTableViewHeader: UITableViewHeaderFooterView {
    // MARK: - Outlets

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var textfield: UITextField!
    @IBOutlet weak var supportingImageView: UIImageView!
    @IBOutlet weak var leadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var trailingConstraint: NSLayoutConstraint!

    // MARK: - Public properties

    var viewModel: SearchBarTableViewHeaderViewModelProtocol? {
        didSet {
            stylizeView()
            setCellUI()
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()


    // MARK: - Private methods

    private func stylizeView() {
        tintColor = colors.get(.cardBackgroundView)
        stylizeCellBackgroundView()
    }

    private func setCellUI() {
        setupTextfield()
        setupSupportingImageView()
        setupBackgroundViewTapGesture()
    }

    private func stylizeCellBackgroundView() {
        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        cellBackgroundView.maskCorners(.all)
        cellBackgroundView.applyShadowProperties(
            for: .tableViewCell,
            theme: theme.theme)

        if let horizontalConstraint = viewModel?.horizontalConstraint {
            leadingConstraint.constant = horizontalConstraint
            trailingConstraint.constant = horizontalConstraint
        }
    }

    private func setupTextfield() {
        textfield.delegate = self
        textfield.tintColor = .systemBlue
        textfield.font = MavenFonts.latoMedium.withSize(15)
        textfield.text = viewModel?.initialText
        textfield.textColor = colors.get(.labelPrimary)
        textfield.returnKeyType = .done
        textfield.autocapitalizationType = .sentences
        textfield.attributedPlaceholder = viewModel?.textfieldPlaceholder
        textfield.addTarget(
            self,
            action: #selector(textFieldDidChange),
            for: .editingChanged)
    }

    private func setupSupportingImageView() {
        guard let imageName = viewModel?.supportingImageName else {
            supportingImageView.isHidden = true
            return
        }

        supportingImageView.image = mavenImage.get(imageName)
    }

    private func setupBackgroundViewTapGesture() {
        let tapRecognizer = UITapGestureRecognizer(
            target: self,
            action: #selector(cellBackgroundViewTapped))
        cellBackgroundView.addGestureRecognizer(tapRecognizer)
    }

    // MARK: - Callbacks

    @objc func cellBackgroundViewTapped() {
        textfield.becomeFirstResponder()
    }

    @objc func textFieldDidChange(_ sender: UITextField) {
        guard let text = sender.text else {
            return
        }

        viewModel?.textfieldUpdatedText(text)
    }
}

// MARK: - UITextFieldDelegate

extension SearchBarTableViewHeader: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
