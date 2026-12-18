import UIKit

class CenteredTextViewTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var textView: UITextView!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var viewModel: CenteredTextViewViewCellViewModelProtocol? {
        didSet {
            setCellUI()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Private setup methods

    private func setCellUI() {
        textView.isSelectable = true
        textView.delegate = self
        textView.attributedText = viewModel?.textViewText
        textView.textColor = colors.get(.labelSecondary)
        textView.textAlignment = .center
        textView.linkTextAttributes = [.foregroundColor: viewModel?.linkTextColor ?? UIColor.link]
        textView.font = MavenFonts.latoMedium.withSize(14)
    }
}

extension CenteredTextViewTableViewCell: UITextViewDelegate {
    func textViewShouldBeginEditing(
        _ textView: UITextView
    ) -> Bool {
        false
    }

    func textView(
        _ textView: UITextView,
        shouldInteractWith URL: URL,
        in characterRange: NSRange,
        interaction: UITextItemInteraction
    ) -> Bool {
        return true
    }
}
