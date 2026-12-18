import Foundation
import UIKit

protocol ItemNotesEditTableViewCellViewModelProtocol {
    var noteText: String? { get set }
    var placeholderText: String { get }
    var textViewIsEditable: Bool { get set }
    var supportingImagePlaceholder: UIImage? { get }
    var supportingImage: UIImage? { get }
    var delegate: ItemNotesEditTableViewCellViewModelDelegate? { get set }
    var viewControllerDelegate: ItemNotesEditTableViewCellViewModelViewControllerDelegate? { get set }

    func textViewUpdated(_ text: String)
    func shouldReplaceTextInTextView(
        _ text: String,
        range: NSRange,
        replacementText: String
    ) -> Bool
}

protocol ItemNotesEditTableViewCellViewModelDelegate: AnyObject {
    func itemNotesEditTableViewCellViewModel(
        _ itemNotesEditTableViewCellViewModel: ItemNotesEditTableViewCellViewModelProtocol,
        noteTextUpdated: String?
    )
}

protocol ItemNotesEditTableViewCellViewModelViewControllerDelegate: AnyObject {
    func itemNotesEditTableViewCellViewModelUpdateTextView(
        _ itemNotesEditTableViewCellViewModel: ItemNotesEditTableViewCellViewModelProtocol,
        text: String?
    )

    func itemNotesEditTableViewCellViewModelResignFirstResponder(
        _ itemNotesEditTableViewCellViewModel: ItemNotesEditTableViewCellViewModelProtocol
    )
}

class ItemNotesEditTableViewCellViewModel: ItemNotesEditTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        notes: String? = nil,
        editable: Bool = true,
        delegate: ItemNotesEditTableViewCellViewModelDelegate? = nil
    ) {
        noteText = notes
        textViewIsEditable = editable
        self.delegate = delegate
    }

    // MARK: - Private properties

    private var noteMaxCharacterCount: Int = 80

    // MARK: - Public Properties

    var noteText: String?

    var placeholderText: String {
        "Add any notes"
    }

    var textViewIsEditable: Bool

    var supportingImagePlaceholder: UIImage? {
        mavenImage.get(.notesQuaternary)
    }

    var supportingImage: UIImage? {
        mavenImage.get(.notesPrimary)
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: ItemNotesEditTableViewCellViewModelDelegate?

    weak var viewControllerDelegate: ItemNotesEditTableViewCellViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func textViewUpdated(_ text: String) {
        noteText = text.trimmingCharacters(in: .whitespacesAndNewlines)
        delegate?.itemNotesEditTableViewCellViewModel(self, noteTextUpdated: noteText)
    }

    func shouldReplaceTextInTextView(
        _ text: String,
        range: NSRange,
        replacementText: String
    ) -> Bool {
        guard replacementText != MavenConstants.newLineChar else {
            viewControllerDelegate?.itemNotesEditTableViewCellViewModelResignFirstResponder(self)
            return false
        }

        let textViewNewCount = text.count + (replacementText.count - range.length)
        return textViewNewCount <= noteMaxCharacterCount
    }
}

// MARK: - ItemViewModelNotesEditRowViewModelDelegate

extension ItemNotesEditTableViewCellViewModel: ItemViewModelNotesEditRowViewModelDelegate {
    func itemViewModelUpdateTextView(
        _ itemViewModel: ItemViewModelProtocol,
        text: String?
    ) {
        noteText = text
        viewControllerDelegate?.itemNotesEditTableViewCellViewModelUpdateTextView(self, text: text)
    }
}
