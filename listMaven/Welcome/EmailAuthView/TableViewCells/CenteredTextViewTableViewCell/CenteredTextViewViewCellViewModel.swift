import Foundation
import UIKit

protocol CenteredTextViewViewCellViewModelProtocol {
    var textViewText: NSAttributedString { get set }
    var linkTextColor: UIColor { get }
}

class CenteredTextViewViewCellViewModel: CenteredTextViewViewCellViewModelProtocol {
    // MARK: - Init

    init(
        text: NSAttributedString,
        linkColor: UIColor = .mavenGreen
    ) {
        textViewText = text
        linkTextColor = linkColor
    }

    // MARK: - Public Properties

    var textViewText: NSAttributedString

    var linkTextColor: UIColor
}
