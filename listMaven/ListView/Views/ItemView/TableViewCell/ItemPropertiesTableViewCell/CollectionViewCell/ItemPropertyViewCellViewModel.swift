import Foundation
import UIKit

protocol ItemPropertyViewCellViewModelProtocol {
    typealias ViewType = ItemPropertyViewCellBackgroundViewType

    var enabled: Bool { get set }
    var attributedTitle: NSAttributedString { get }
    var viewType: ViewType { get set }
    var backgroundColor: MavenColor { get set }
    var borderColor: MavenColor { get }
    var buttonHeight: CGFloat { get set }
    var delegate: ItemPropertyViewCellViewModelDelegate? { get set }

    func buttonTapped()
    func buttonLongPressed()
}

enum ItemPropertyViewCellBackgroundViewType {
    case filled
    case outlined
}

protocol ItemPropertyViewCellViewModelDelegate: AnyObject {
    func itemPropertyViewCellViewModelPropertyButtonTapped(
        _ itemPropertyViewCellViewModel: ItemPropertyViewCellViewModelProtocol,
        withHashId: Int
    )

    func itemPropertyViewCellViewModelPropertyButtonLongPressed(
        _ itemPropertyViewCellViewModel: ItemPropertyViewCellViewModelProtocol,
        withHashId: Int
    )
}

enum ItemPropertyViewCellButtonHeight: CGFloat {
    case small = 30
    case normal = 35
}

class ItemPropertyViewCellViewModel: ItemPropertyViewCellViewModelProtocol {
    // MARK: - Init

    init(
        hashId: Int,
        attributedTitle: NSAttributedString,
        viewType: ViewType,
        enabled: Bool = true,
        backgroundColor: MavenColor = .backgroundSecondary,
        buttonHeight: ItemPropertyViewCellButtonHeight = .normal,
        delegate: ItemPropertyViewCellViewModelDelegate? = nil
    ) {
        self.hashId = hashId
        self.attributedTitle = attributedTitle
        self.viewType = viewType
        self.enabled = enabled
        self.backgroundColor = backgroundColor
        self.delegate = delegate
        self.buttonHeight = buttonHeight.rawValue
    }

    // MARK: - Private Properties

    private let hashId: Int

    // MARK: - Public Properties

    var attributedTitle: NSAttributedString

    var viewType: ViewType

    var backgroundColor: MavenColor

    var borderColor: MavenColor {
        .textViewPlaceholder
    }

    var enabled: Bool

    var buttonHeight: CGFloat

    weak var delegate: ItemPropertyViewCellViewModelDelegate?

    // MARK: - Public Methods

    func buttonTapped() {
        delegate?.itemPropertyViewCellViewModelPropertyButtonTapped(self, withHashId: hashId)
    }

    func buttonLongPressed() {
        delegate?.itemPropertyViewCellViewModelPropertyButtonLongPressed(self, withHashId: hashId)
    }
}
