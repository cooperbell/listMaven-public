import Foundation

protocol TextfieldTableViewCellViewModelProtocol {
    var textfieldPlaceholder: NSAttributedString? { get }
    var maskedCorners: MaskedCorners? { get set }
    var delegate: TextfieldTableViewCellViewModelDelegate? { get set }

    func textfieldTextUpdated(_ text: String)
    func shouldReplaceTextInTextfield(
        _ text: String,
        range: NSRange,
        replacementText: String
    ) -> Bool
}

protocol TextfieldTableViewCellViewModelDelegate: AnyObject {
    func textfieldTableViewCellViewModel(
        _ textfieldTableViewCellViewModel: TextfieldTableViewCellViewModelProtocol,
        textfieldUpdated: String
    )
}

class TextfieldTableViewCellViewModel: TextfieldTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        placeholderTitle: String? = nil,
        characterLimit: Int? = nil,
        maskedCorners: MaskedCorners? = nil,
        delegate: TextfieldTableViewCellViewModelDelegate? = nil
    ) {
        self.placeholderTitle = placeholderTitle
        self.characterLimit = characterLimit
        self.maskedCorners = maskedCorners
        self.delegate = delegate
    }

    // MARK: - Private Properties

    private var placeholderTitle: String?

    private var characterLimit: Int?

    // MARK: - Public Properties

    var textfieldPlaceholder: NSAttributedString? {
        guard let placeholderTitle = placeholderTitle else {
            return nil
        }

        return NSMutableAttributedString(
            string: String(placeholderTitle),
            attributes: [
                .foregroundColor: colors.get(.textViewPlaceholder),
                .font: MavenFonts.latoMedium.withSize(15) as Any
            ])
    }

    var maskedCorners: MaskedCorners?

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: TextfieldTableViewCellViewModelDelegate?

    // MARK: - Public Methods

    func textfieldTextUpdated(_ text: String) {
        delegate?.textfieldTableViewCellViewModel(self, textfieldUpdated: text)
    }

    func shouldReplaceTextInTextfield(
        _ text: String,
        range: NSRange,
        replacementText: String
    ) -> Bool {
        guard let characterLimit = characterLimit else {
            return true
        }

        let netNewCount = text.count + (replacementText.count - range.length)
        return netNewCount <= characterLimit
    }
}
