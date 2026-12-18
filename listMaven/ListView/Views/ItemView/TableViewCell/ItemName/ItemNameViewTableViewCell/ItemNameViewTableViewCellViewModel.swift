import Foundation
import UIKit

protocol ItemNameViewTableViewCellViewModelProtocol {
    var checkmarkButtonImageName: ImageName { get }
    var itemNameText: String { get set }
    var delegate: ItemNameViewTableViewCellViewModelDelegate? { get set }
    var viewControllerDelegate: ItemNameViewTableViewCellViewModelViewControllerDelegate? { get set }

    func checkmarkButtonTapped()
    func closeButtonTapped()
}

protocol ItemNameViewTableViewCellViewModelDelegate: AnyObject {
    func itemNameViewTableViewCellViewModelCheckmarkButtonTapped(
        _ itemNameViewTableViewCellViewModel: ItemNameViewTableViewCellViewModelProtocol
    )

    func itemNameViewTableViewCellViewModelCloseButtonTapped(
        _ itemNameViewTableViewCellViewModel: ItemNameViewTableViewCellViewModelProtocol
    )
}

protocol ItemNameViewTableViewCellViewModelViewControllerDelegate: AnyObject {
    func itemNameViewTableViewCellViewModelReloadCheckmarkButton(
        _ itemNameViewTableViewCellViewModel: ItemNameViewTableViewCellViewModelProtocol
    )
}

class ItemNameViewTableViewCellViewModel: ItemNameViewTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        itemName: String,
        checked: Bool,
        delegate: ItemNameViewTableViewCellViewModelDelegate? = nil
    ) {
        self.itemNameText = itemName
        self.checked = checked
        self.delegate = delegate
    }

    // MARK: - Private Properties

    private var checked: Bool

    // MARK: - Public Properties

    var checkmarkButtonImageName: ImageName {
        checked ? .squircleCheckmarkGray : .squircleUnfilled
    }

    var itemNameText: String

    var theme: MavenThemeProtocol = MavenTheme.shared

    weak var delegate: ItemNameViewTableViewCellViewModelDelegate?

    weak var viewControllerDelegate: ItemNameViewTableViewCellViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func checkmarkButtonTapped() {
        delegate?.itemNameViewTableViewCellViewModelCheckmarkButtonTapped(self)
    }

    func closeButtonTapped() {
        delegate?.itemNameViewTableViewCellViewModelCloseButtonTapped(self)
    }
}

// MARK: - ItemViewModelNameViewRowViewModelDelegate

extension ItemNameViewTableViewCellViewModel: ItemViewModelNameViewRowViewModelDelegate {
    func itemViewModelCheckedValueUpdated(
        _ itemViewModel: ItemViewModelProtocol,
        checked: Bool
    ) {
        self.checked = checked
        viewControllerDelegate?.itemNameViewTableViewCellViewModelReloadCheckmarkButton(self)
    }
}
