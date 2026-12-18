import Foundation
import UIKit

protocol SearchBarTableViewHeaderViewModelProtocol {
    var initialText: String? { get set }
    var textfieldPlaceholder: NSAttributedString { get }
    var supportingImageName: ImageName? { get }
    var horizontalConstraint: CGFloat { get set }
    var theme: MavenThemeProtocol { get set }
    var colors: MavenColorsProtocol { get set }
    var delegate: SearchBarTableViewHeaderViewModelDelegate? { get set }

    func textfieldUpdatedText(_ text: String)
}

protocol SearchBarTableViewHeaderViewModelDelegate: AnyObject {
    func searchBarTableViewHeaderViewModel(
        _ searchBarTableViewHeaderViewModel: SearchBarTableViewHeaderViewModelProtocol,
        textfieldUpdatedText text: String
    )
}

class SearchBarTableViewHeaderViewModel: SearchBarTableViewHeaderViewModelProtocol {
    // MARK: - Init

    init(
        delegate: SearchBarTableViewHeaderViewModelDelegate? = nil,
        initialText: String? = nil,
        placeholderText: String = "Search",
        horizontalConstraint: CGFloat = 30,
        showSupportingImage: Bool = true
    ) {
        self.delegate = delegate
        self.initialText = initialText
        self.placeholderText = placeholderText
        self.horizontalConstraint = horizontalConstraint
        self.showSupportingImage = showSupportingImage
    }

    // MARK: - Private properties

    private let placeholderText: String

    private let showSupportingImage: Bool

    // MARK: - Public properties

    var initialText: String?

    var textfieldPlaceholder: NSAttributedString {
        NSAttributedString(
            string: String(placeholderText),
            attributes: [.foregroundColor: colors.get(.labelSecondary)])
    }

    var supportingImageName: ImageName? {
        showSupportingImage ? .magnifyingGlass : nil
    }

    var horizontalConstraint: CGFloat

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: SearchBarTableViewHeaderViewModelDelegate?

    // MARK: - Public methods

    func textfieldUpdatedText(_ text: String) {
        delegate?.searchBarTableViewHeaderViewModel(self, textfieldUpdatedText: text)
    }
}
