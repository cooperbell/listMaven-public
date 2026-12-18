import Foundation
import UIKit

protocol ApplyQuantityViewModelDelegate: AnyObject {
    func applyQuantityViewModelGetQuantityTypes(
        _ applyQuantityViewModel: ApplyQuantityViewModel
    ) -> [QuantityType]?

    func applyQuantityViewModelAddQuantityType(
        _ applyQuantityViewModel: ApplyQuantityViewModel,
        name: String
    ) -> Error?

    func applyQuantityViewModel(
        _ applyQuantityViewModel: ApplyQuantityViewModel,
        valueUpdated: Int?
    )

    func applyQuantityViewModel(
        _ applyQuantityViewModel: ApplyQuantityViewModel,
        typeUpdated: QuantityType?
    )
}

class ApplyQuantityViewModel: QuantityTypesViewModelProtocol {
    // MARK: - Init

    init(
        currentQuantity: Int?,
        currentType: QuantityType?,
        itemName: String?,
        delegate: ApplyQuantityViewModelDelegate? = nil
    ) {
        self.currentQuantity = currentQuantity
        self.currentType = currentType
        self.itemName = itemName
        self.delegate = delegate
        setupDataSource()
    }

    // MARK: - Private Properties

    private var itemName: String?

    private var currentQuantity: Int? {
        didSet {
            delegate?.applyQuantityViewModel(self, valueUpdated: currentQuantity)
        }
    }

    private var currentType: QuantityType? {
        didSet {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { // bc I'm an idiot who continues to do idiot things
                self.viewControllerDelegate?.quantityTypesViewModelReloadTableView(self)
            }

            delegate?.applyQuantityViewModel(self, typeUpdated: currentType)
        }
    }

    // MARK: - Public Properties

    var dataSource: [QuantityTypesViewRowType] = []

    var title = "Add Quantity"

    var subtitle: String? {
        itemName
    }

    var showDoneButton = true

    var showAddButton = false

    var emptyStateTitleText: NSAttributedString?

    var emptyStateImageName: ImageName?

    weak var delegate: ApplyQuantityViewModelDelegate?

    weak var viewControllerDelegate: QuantityTypesViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        switch dataSource[indexPath.row] {
        case .header:
            return 30
        case .value:
            return 75
        case .type:
            return 50
        }
    }

    func rowSelected(at indexPath: IndexPath) {
        guard case let .type(type) = dataSource[indexPath.row] else {
            return
        }

        currentType = currentType == type ? nil : type
    }

    func addButtonTapped() { }

    // this shouldn't be here
    func removeTrailingSwipeActionTapped(
        at indexPath: IndexPath,
        completion: @escaping (Bool) -> Void
    ) {
        completion(false)
    }

    func getInlineTableViewHeaderCellViewModel(
        at indexPath: IndexPath
    ) -> InlineTableViewHeaderCellViewModelProtocol? {
        guard case let .header(title) = dataSource[indexPath.row] else {
            return nil
        }

        return InlineTableViewHeaderCellViewModel(
            title: title,
            titleLabelLeadingConstraint: 30,
            supportingButtonImageName: .plusGray,
            delegate: self)
    }

    func getQuantityValueTableViewCellViewModel() -> QuantityValueTableViewCellViewModelProtocol? {
        QuantityValueTableViewCellViewModel(initialQuantity: currentQuantity, delegate: self)
    }

    func getQuantityTypeTableViewCelViewModel(at indexPath: IndexPath) -> TitleCheckmarkTableViewCellViewModelProtocol? {
        guard
            case let .type(type) = dataSource[indexPath.row],
            let title = type.name
        else {
            return nil
        }

        let showCheckmark = type == currentType
        let hideSeparator = false

        return TitleCheckmarkTableViewCellViewModel(
            title: title,
            showCheckmark: showCheckmark,
            hideSeparator: hideSeparator)
    }

    func shouldReplaceTextInTextfield(
        _ text: String,
        range: NSRange,
        replacementText: String
    ) -> Bool {
        let netNewCount = text.count + (replacementText.count - range.length)
        return netNewCount <= MavenConstants.quantityTypeMaxNameLength
    }

    // MARK: - Private Methods

    private func setupDataSource() {
        dataSource = [.value, .header("Type (optional)")]

        guard
            let quantityTypes = delegate?.applyQuantityViewModelGetQuantityTypes(self),
            quantityTypes.isNotEmpty
        else {
            return
        }

        let quantityTypeRows = quantityTypes.compactMap {
            QuantityTypesViewRowType.type($0)
        }

        dataSource.append(quantityTypeRows)
    }

    private func addQuantityType(name: String) {
        if let _ = delegate?.applyQuantityViewModelAddQuantityType(self, name: name) {
            let title = "Error"
            let message = "We had trouble adding the Quantity Type. Please try again."
            viewControllerDelegate?.quantityTypesViewModelPresentOkayAlert(self, title: title, message: message)
            return
        }

        setupDataSource()
        viewControllerDelegate?.quantityTypesViewModelRefreshDiffableDataSource(self)
    }
}

// MARK: - CustomUITableViewDiffableDataSourceDelegate

extension ApplyQuantityViewModel: CustomUITableViewDiffableDataSourceDelegate {
    func customUITableViewDiffableDataSource(
        canEditRowAt indexPath: IndexPath
    ) -> Bool {
        false
    }
}

// MARK: - QuantityValueTableViewCellViewModelDelegate

extension ApplyQuantityViewModel: QuantityValueTableViewCellViewModelDelegate {
    func quantityValueTableViewCellViewModel(
        _ quantityValueTableViewCellViewModel: QuantityValueTableViewCellViewModelProtocol,
        quantityValueUpdated quantity: Int?
    ) {
        currentQuantity = quantity
    }
}

// MARK: - InlineTableViewHeaderCellViewModelDelegate

extension ApplyQuantityViewModel: InlineTableViewHeaderCellViewModelDelegate {
    func inlineTableViewHeaderCellViewModelSupportingButtonTapped(
        _ inlineTableViewHeaderCellViewModel: InlineTableViewHeaderCellViewModelProtocol
    ) {
        let title = "Add Type"
        let textfieldConfig: (UITextField) -> Void = { textField in
            textField.delegate = self.viewControllerDelegate as? any UITextFieldDelegate // whoa
            textField.returnKeyType = .done
            textField.enablesReturnKeyAutomatically = true
            textField.autocapitalizationType = .none
            textField.placeholder = "e.g. lbs"
        }

        viewControllerDelegate?.quantityTypesViewModelPresentTextfieldAlert(
            self,
            title: title,
            message: nil,
            configurationHandler: textfieldConfig) { text in
                guard let text = text else {
                    return
                }

                self.addQuantityType(name: text)
        }
    }
}
