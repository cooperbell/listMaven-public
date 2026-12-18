import Foundation

protocol QuantityValueTableViewCellViewModelProtocol {
    var textFieldText: String? { get set }
    var textfieldPlaceholder: NSAttributedString { get }
    var stepperInitialValue: Double { get set }
    var stepperStepValue: Double { get }
    var stepperMinValue: Double { get }
    var stepperMaxValue: Double { get }
    var viewControllerDelegate: QuantityValueTableViewCellViewModelViewControllerDelegate? { get set }

    func textfieldTextUpdated(_ text: String?)
    func shouldReplaceTextInTextfield(
        _ text: String,
        replacementText: String
    ) -> Bool
    func stepperValueChanged(_ value: Double)
}

protocol QuantityValueTableViewCellViewModelDelegate: AnyObject {
    func quantityValueTableViewCellViewModel(
        _ quantityValueTableViewCellViewModel: QuantityValueTableViewCellViewModelProtocol,
        quantityValueUpdated: Int?
    )
}

protocol QuantityValueTableViewCellViewModelViewControllerDelegate: AnyObject {
    func quantityValueTableViewCellViewModel(
        _ quantityValueTableViewCellViewModel: QuantityValueTableViewCellViewModelProtocol,
        updateTextfield: String?
    )

    func quantityValueTableViewCellViewModel(
        _ quantityValueTableViewCellViewModel: QuantityValueTableViewCellViewModelProtocol,
        updateStepperValue: Double
    )
}

class QuantityValueTableViewCellViewModel: QuantityValueTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        initialQuantity: Int? = nil,
        delegate: QuantityValueTableViewCellViewModelDelegate? = nil
    ) {
        currentQuantity = initialQuantity
        self.delegate = delegate
        self.textFieldText = currentQuantity?.asString
        self.stepperInitialValue = currentQuantity?.asDouble ?? 0.0
    }

    // MARK: - Private Properties

    private let maxAllowedQuantity = 9999

    private var currentQuantity: Int? {
        didSet {
            delegate?.quantityValueTableViewCellViewModel(self, quantityValueUpdated: currentQuantity)
        }
    }

    // MARK: - Public Properties

    var textFieldText: String?

    var textfieldPlaceholder: NSAttributedString {
        StringUtils.createTitleAttrStr(
            title: "Amount",
            textColor: colors.get(.textViewPlaceholder),
            font: MavenFonts.latoMedium.withSize(16))
    }

    var stepperInitialValue: Double

    var stepperStepValue: Double {
        1
    }

    var stepperMinValue: Double {
        0
    }

    var stepperMaxValue: Double {
        maxAllowedQuantity.asDouble
    }

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: QuantityValueTableViewCellViewModelDelegate?

    weak var viewControllerDelegate: QuantityValueTableViewCellViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func textfieldTextUpdated(_ text: String?) {
        currentQuantity = text?.asInt
        viewControllerDelegate?.quantityValueTableViewCellViewModel(
            self,
            updateStepperValue: currentQuantity?.asDouble ?? 0.0)
    }

    func shouldReplaceTextInTextfield(
        _ text: String,
        replacementText: String
    ) -> Bool {
        let newFullText = text + replacementText
        guard !newFullText.isEmpty else {
            return true
        }

        guard let newNumber = newFullText.asInt else {
            return false
        }

        return newNumber <= maxAllowedQuantity
    }

    func stepperValueChanged(_ value: Double) {
        var intValue: Int? = value.asInt
        if intValue ?? 0 > maxAllowedQuantity {
            intValue = maxAllowedQuantity
        } else if intValue ?? 0 <= 0 {
            intValue = nil
        }

        currentQuantity = intValue
        viewControllerDelegate?.quantityValueTableViewCellViewModel(
            self,
            updateTextfield: currentQuantity?.asString)
    }
}
