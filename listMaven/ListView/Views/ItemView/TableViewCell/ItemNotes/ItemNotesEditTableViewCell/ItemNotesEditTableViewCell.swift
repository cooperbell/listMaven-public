import UIKit

class ItemNotesEditTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var supportingImageView: UIImageView!
    @IBOutlet weak var textView: UITextView!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var viewModel: ItemNotesEditTableViewCellViewModelProtocol? {
        didSet {
            viewModel?.viewControllerDelegate = self
            setupSubviews()
        }
    }

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup Methods

    private func setupSubviews() {
        setupTextView()
        setSubviewsPropertiesForNoteState()
    }

    private func setupTextView() {
        textView.backgroundColor = .clear
        textView.returnKeyType = .done
        textView.font = MavenFonts.latoMedium.withSize(17)
        textView.tintColor = colors.get(.green)
        textView.delegate = self
        textView.isEditable = viewModel?.textViewIsEditable ?? true
    }

    private func setSubviewsPropertiesForNoteState() {
        if let existingNote = viewModel?.noteText, !existingNote.isEmpty {
            textView.text = existingNote
            textView.textColor = colors.get(.labelPrimary)
            supportingImageView.image = viewModel?.supportingImage
        } else {
            textView.text = viewModel?.placeholderText
            textView.textColor = colors.get(.textViewPlaceholder)
            supportingImageView.image = viewModel?.supportingImagePlaceholder
        }
    }
}

// MARK: - UITextViewDelegate

extension ItemNotesEditTableViewCell: UITextViewDelegate {
    func textViewDidChange(_ textView: UITextView) {
        guard let text = textView.text else {
            return
        }

        viewModel?.textViewUpdated(text)
    }

    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == colors.get(.textViewPlaceholder) { // this logic is bad
            textView.text = nil
            textView.textColor = colors.get(.labelPrimary)
            supportingImageView.image = viewModel?.supportingImage
        }
    }

    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = viewModel?.placeholderText
            textView.textColor = colors.get(.textViewPlaceholder)
            supportingImageView.image = viewModel?.supportingImagePlaceholder
        }
    }

    func textView(
        _ textView: UITextView,
        shouldChangeTextIn range: NSRange,
        replacementText text: String
    ) -> Bool {
        viewModel?.shouldReplaceTextInTextView(
            textView.text,
            range: range,
            replacementText: text)
            ?? true
    }
}

// MARK: - ItemNotesEditTableViewCellViewModelViewControllerDelegate

extension ItemNotesEditTableViewCell: ItemNotesEditTableViewCellViewModelViewControllerDelegate {
    func itemNotesEditTableViewCellViewModelUpdateTextView(
        _ itemNotesTableViewCellViewModel: ItemNotesEditTableViewCellViewModelProtocol,
        text: String?
    ) {
        setSubviewsPropertiesForNoteState()
    }

    func itemNotesEditTableViewCellViewModelResignFirstResponder(
        _ itemNotesTableViewCellViewModel: ItemNotesEditTableViewCellViewModelProtocol
    ) {
        textView.resignFirstResponder()
    }
}
