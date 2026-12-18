import UIKit

class TextfieldTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var cellBackgroundViewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var cellBackgroundViewBottomConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Private properties

    private let maxVerticalConstraint: CGFloat = 6

    private let minVerticalConstraint: CGFloat = 0

    // MARK: - Public Properties

    var viewModel: TextfieldTableViewCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Setup methods

    private func setupSubviews() {
        setupBackgroundView()
        setupTextfield()
    }

    private func setupBackgroundView() {
        stylizeCellBackgroundView()

        guard let maskedCorners = viewModel?.maskedCorners else {
            cellBackgroundView.layer.maskedCorners = []
            cellBackgroundViewBottomConstraint.constant = minVerticalConstraint
            cellBackgroundViewTopConstraint.constant = minVerticalConstraint
            return
        }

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
    }

    private func setupTextfield() {
        textField.delegate = self
        textField.textColor = colors.get(.labelPrimary)
        textField.font = MavenFonts.latoMedium.withSize(15)
        textField.returnKeyType = .done
        textField.autocapitalizationType = .words
        textField.attributedPlaceholder = viewModel?.textfieldPlaceholder

        textField.tintColor = colors.get(.green)
        textField.addTarget(
            self,
            action: #selector(textFieldDidChange),
            for: .editingChanged)
    }

    private func stylizeCellBackgroundView() {
        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
    }

    // MARK: - Callbacks

    @objc func textFieldDidChange(_ sender: UITextField) {
        guard let text = sender.text else {
            return
        }

        viewModel?.textfieldTextUpdated(text)
    }
}

// MARK: - UITextFieldDelegate

extension TextfieldTableViewCell: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }

    func textField(
        _ textField: UITextField,
        shouldChangeCharactersIn range: NSRange,
        replacementString string: String
    ) -> Bool {
        guard let text = textField.text else {
            return true
        }

        return viewModel?.shouldReplaceTextInTextfield(
            text,
            range: range,
            replacementText: string) ?? true
    }
}
