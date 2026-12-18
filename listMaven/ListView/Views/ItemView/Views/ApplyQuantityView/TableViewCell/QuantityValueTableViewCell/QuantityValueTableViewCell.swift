import UIKit

class QuantityValueTableViewCell: BaseUITableViewCell {
    // MARK: - Init

    @IBOutlet weak var cellBackgroundView: UIView!
    @IBOutlet weak var textfield: UITextField!
    @IBOutlet weak var stepper: UIStepper!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        stylizeCellBackgroundView()
    }

    // MARK: - Public Properties

    var viewModel: QuantityValueTableViewCellViewModelProtocol? {
        didSet {
            viewModel?.viewControllerDelegate = self
            setup()
        }
    }

    // MARK: - Setup Methods

    private func setup() {
        setupTextfield()
        setupStepper()
    }

    private func stylizeCellBackgroundView() {
        cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        cellBackgroundView.applyShadowProperties(for: .tableViewCell, theme: theme.theme)
        cellBackgroundView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
    }

    private func setupTextfield() {
        textfield.delegate = self
        textfield.text = viewModel?.textFieldText
        textfield.textColor = colors.get(.labelPrimary)
        textfield.font = MavenFonts.latoMedium.withSize(17)
        textfield.attributedPlaceholder = viewModel?.textfieldPlaceholder
        textfield.clearButtonMode = .whileEditing
        textfield.keyboardType = .numberPad
        textfield.doneAccessory = true
        textfield.tintColor = colors.get(.green)
        textfield.addTarget(
            self,
            action: #selector(textFieldDidChange),
            for: .editingChanged)
    }

    private func setupStepper() {
        stepper.applyCornerRadius(8)
        stepper.value = viewModel?.stepperInitialValue ?? 0.0
        stepper.stepValue = viewModel?.stepperStepValue ?? 1
        stepper.minimumValue = viewModel?.stepperMinValue ?? 0.0
        stepper.maximumValue = viewModel?.stepperMaxValue ?? 1000.0
        stepper.autorepeat = true
        stepper.addTarget(
            self,
            action: #selector(stepperValueChanged(_:)),
            for: .valueChanged)
    }

    // MARK: - Callbacks

    @objc func textFieldDidChange(_ sender: UITextField) {
        guard let text = sender.text else {
            return
        }

        viewModel?.textfieldTextUpdated(text)
    }

    @objc func stepperValueChanged(_ sender: Any) {
        viewModel?.stepperValueChanged(stepper.value)
    }
}

// MARK: - QuantityValueTableViewCellViewModelViewControllerDelegate

extension QuantityValueTableViewCell: QuantityValueTableViewCellViewModelViewControllerDelegate {
    func quantityValueTableViewCellViewModel(
        _ quantityValueTableViewCellViewModel: QuantityValueTableViewCellViewModelProtocol,
        updateTextfield text: String?
    ) {
        textfield.text = text
    }

    func quantityValueTableViewCellViewModel(
        _ quantityValueTableViewCellViewModel: QuantityValueTableViewCellViewModelProtocol,
        updateStepperValue value: Double
    ) {
        stepper.value = value
    }
}

// MARK: - UITextFieldDelegate

extension QuantityValueTableViewCell: UITextFieldDelegate {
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
            replacementText: string) ?? true
    }
}
