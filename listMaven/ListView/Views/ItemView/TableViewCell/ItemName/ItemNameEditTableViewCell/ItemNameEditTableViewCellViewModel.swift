import Foundation

protocol ItemNameEditTableViewCellViewModelProtocol {
    var textFieldText: String? { get set }
    var textfieldPlaceholder: NSAttributedString { get }
    var delegate: ItemNameEditTableViewCellViewModelDelegate? { get set }
    var viewControllerDelegate: ItemNameEditTableViewCellViewModeViewControllerDelegate? { get set }

    func closeButtonTapped()
    func textfieldTextUpdated(_ text: String)
    func shouldReplaceTextInTextfield(
        _ text: String,
        range: NSRange,
        replacementText: String
    ) -> Bool
}

protocol ItemNameEditTableViewCellViewModelDelegate: AnyObject {
    func itemNameEditTableViewCellViewModel(
        _ itemNameEditTableViewCellViewModel: ItemNameEditTableViewCellViewModelProtocol,
        textfieldTextUpdated: String
    )

    func itemNameEditTableViewCellViewModelClosedButtonTapped(
        _ itemNameEditTableViewCellViewModel: ItemNameEditTableViewCellViewModelProtocol
    )
}

protocol ItemNameEditTableViewCellViewModeViewControllerDelegate: AnyObject {
    func itemNameEditTableViewCellViewModelUpdateTextfield(
        _ itemNameEditTableViewCellViewModel: ItemNameEditTableViewCellViewModelProtocol,
        text: String?
    )

    func itemNameEditTableViewCellViewModelMakeFirstResponder(
        _ itemNameEditTableViewCellViewModel: ItemNameEditTableViewCellViewModelProtocol
    )
}

class ItemNameEditTableViewCellViewModel: ItemNameEditTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        itemName: String?,
        delegate: ItemNameEditTableViewCellViewModelDelegate? = nil
    ) {
        self.textFieldText = itemName
        self.delegate = delegate
    }

    // MARK: - Private properties

    private var itemName: String?

    private var maxCharacterCount = 50

    // MARK: - Public Properties

    var textFieldText: String?

    var textfieldPlaceholder: NSAttributedString {
        NSMutableAttributedString(
            string: String("e.g. Bananas"),
            attributes: [
                .foregroundColor: colors.get(.textViewPlaceholder),
                .font: MavenFonts.latoSemiBold.withSize(20) as Any
            ])
    }

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: ItemNameEditTableViewCellViewModelDelegate?

    weak var viewControllerDelegate: ItemNameEditTableViewCellViewModeViewControllerDelegate?

    // MARK: - Public Methods

    func closeButtonTapped() {
        delegate?.itemNameEditTableViewCellViewModelClosedButtonTapped(self)
    }

    func textfieldTextUpdated(_ text: String) {
        delegate?.itemNameEditTableViewCellViewModel(self, textfieldTextUpdated: text)
    }

    func shouldReplaceTextInTextfield(
        _ text: String,
        range: NSRange,
        replacementText: String
    ) -> Bool {
        let netNewCount = text.count + (replacementText.count - range.length)
        return netNewCount <= maxCharacterCount
    }
}

// MARK: - ItemViewModelNameRowViewModelDelegate

extension ItemNameEditTableViewCellViewModel: ItemViewModelNameRowViewModelDelegate {
    func itemViewModelUpdateTextField(
        _ itemViewModel: ItemViewModelProtocol,
        text: String?
    ) {
        textFieldText = text
        viewControllerDelegate?.itemNameEditTableViewCellViewModelUpdateTextfield(self, text: text)
    }

    func itemViewModelMakeFirstResponder(
        _ itemViewModel: ItemViewModelProtocol
    ) {
        viewControllerDelegate?.itemNameEditTableViewCellViewModelMakeFirstResponder(self)
    }
}
