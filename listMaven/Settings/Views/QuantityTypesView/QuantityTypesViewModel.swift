import Foundation
import UIKit

protocol QuantityTypesViewModelProtocol: CustomUITableViewDiffableDataSourceDelegate {
    var dataSource: [QuantityTypesViewRowType] { get }
    var title: String { get }
    var subtitle: String? { get }
    var showDoneButton: Bool { get }
    var showAddButton: Bool { get }
    var emptyStateTitleText: NSAttributedString? { get }
    var emptyStateImageName: ImageName? { get }
    var viewControllerDelegate: QuantityTypesViewModelViewControllerDelegate? { get set }

    func heightForRow(at indexPath: IndexPath) -> CGFloat
    func rowSelected(at indexPath: IndexPath)
    func addButtonTapped()
    func shouldReplaceTextInTextfield(_ text: String, range: NSRange, replacementText: String) -> Bool
    func removeTrailingSwipeActionTapped(at indexPath: IndexPath, completion: @escaping (Bool) -> Void)
    func getInlineTableViewHeaderCellViewModel(at indexPath: IndexPath) -> InlineTableViewHeaderCellViewModelProtocol?
    func getQuantityValueTableViewCellViewModel() -> QuantityValueTableViewCellViewModelProtocol?
    func getQuantityTypeTableViewCelViewModel(at indexPath: IndexPath) -> TitleCheckmarkTableViewCellViewModelProtocol?
}

protocol QuantityTypesViewModelDelegate: AnyObject {
    func quantityTypesViewModelGetQuantityTypes(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    ) -> [QuantityType]?

    func quantityTypesViewModelAddType(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        name: String
    ) -> (newType: QuantityType?, error: Error?)?

    func quantityTypesViewModelUpdateName(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        uuid: String,
        newName: String
    ) -> Error?

    func quantityTypesViewModelRemoveType(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        uuid: String
    ) -> Error?
}

protocol QuantityTypesViewModelViewControllerDelegate: AnyObject {
    func quantityTypesViewModelRefreshDiffableDataSource(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    )

    func quantityTypesViewModelReloadTableView(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    )

    func quantityTypesViewModelPresentTextfieldAlert(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        title: String,
        message: String?,
        configurationHandler: @escaping (UITextField) -> Void,
        completion: @escaping (String?) -> Void
    )

    func quantityTypesViewModelPresentConfirmCancelAlert(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool?) -> Void
    )

    func quantityTypesViewModelPresentOkayAlert(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        title: String,
        message: String?
    )

    func quantityTypesViewModelPopSelf(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    )

    func quantityTypesViewModelDismissView(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    )
}

enum QuantityTypesViewSectionType: Hashable {
    case lone
}

enum QuantityTypesViewRowType: Hashable {
    case header(String)
    case value
    case type(QuantityType)
}

class QuantityTypesViewModel: QuantityTypesViewModelProtocol {
    // MARK: - Init

    init(delegate: QuantityTypesViewModelDelegate? = nil) {
        self.delegate = delegate
        quantityTypes = self.delegate?.quantityTypesViewModelGetQuantityTypes(self) ?? []
    }

    // MARK: - Private Properties

    private var quantityTypes: [QuantityType] = [] {
        didSet {
            viewControllerDelegate?.quantityTypesViewModelRefreshDiffableDataSource(self)
        }
    }

    // MARK: - Public Properties

    var dataSource: [QuantityTypesViewRowType] {
        quantityTypes
            .asSet
            .asArray
            .sortedAToZ
            .compactMap {
                QuantityTypesViewRowType.type($0)
            }
    }

    var title: String = "Quantity Types"

    var subtitle: String?

    var showDoneButton = false

    var showAddButton = true

    var emptyStateTitleText: NSAttributedString? {
        StringUtils.createCenteredImageTitleAttrText(
            firstString: "Tap ",
            secondString: " to add your first type",
            image: mavenImage.get(.plusGray),
            imageSideLength: 15,
            textColor: colors.get(.labelSecondary),
            font: MavenFonts.latoSemiBold.withSize(17))
    }

    var emptyStateImageName: ImageName? {
        .quantityTypesHero
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    weak var viewControllerDelegate: QuantityTypesViewModelViewControllerDelegate?

    weak var delegate: QuantityTypesViewModelDelegate?

    // MARK: - Public Methods

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        switch dataSource[indexPath.row] {
        case .type:
            return 50
        default:
            return 0
        }
    }

    func rowSelected(at indexPath: IndexPath) {
        guard case let .type(type) = dataSource[indexPath.row] else {
            return
        }

        let title = "Edit Type"
        let message = "Editing will affect all items that use this type"
        let textfieldConfig: (UITextField) -> Void = { textField in
            textField.text = type.name
            textField.returnKeyType = .done
            textField.enablesReturnKeyAutomatically = true
            textField.autocapitalizationType = .none
            textField.delegate = self.viewControllerDelegate as? any UITextFieldDelegate // whoa
        }

        viewControllerDelegate?.quantityTypesViewModelPresentTextfieldAlert(
            self,
            title: title,
            message: message,
            configurationHandler: textfieldConfig) { text in
                guard let text = text else {
                    return
                }

                self.updateTypeName(type: type, newName: text)
        }
    }

    func addButtonTapped() {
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

                self.addType(name: text)
        }
    }

    func shouldReplaceTextInTextfield(_ text: String, range: NSRange, replacementText: String) -> Bool {
        let netNewCount = text.count + (replacementText.count - range.length)
        return netNewCount <= MavenConstants.quantityTypeMaxNameLength
    }

    func removeTrailingSwipeActionTapped(
        at indexPath: IndexPath,
        completion: @escaping (Bool) -> Void
    ) {
        guard
            case let .type(type) = dataSource[indexPath.row],
            let uuid = type.uuid
        else {
            return
        }

        let title = "Remove \(type.name ?? "this type")?"
        let message = "You cannot undo this action"
        viewControllerDelegate?.quantityTypesViewModelPresentConfirmCancelAlert(
            self,
            title: title,
            message: message) { deleteConfirmed in
                guard deleteConfirmed ?? false else {
                    completion(false)
                    return
                }

                let removed = self.removeType(uuid: uuid)
                completion(removed)
        }
    }

    func getInlineTableViewHeaderCellViewModel(
        at indexPath: IndexPath
    ) -> InlineTableViewHeaderCellViewModelProtocol? {
        nil
    }

    func getQuantityValueTableViewCellViewModel() -> QuantityValueTableViewCellViewModelProtocol? {
        nil
    }

    func getQuantityTypeTableViewCelViewModel(
        at indexPath: IndexPath
    ) -> TitleCheckmarkTableViewCellViewModelProtocol? {
        guard
            case let .type(type) = dataSource[indexPath.row],
            let title = type.name
        else {
            return nil
        }

        return TitleCheckmarkTableViewCellViewModel(
            title: title,
            showCheckmark: false,
            hideSeparator: false)
    }

    // MARK: - Pivate Methods

    private func addType(name: String) {
        let response = delegate?.quantityTypesViewModelAddType(self, name: name)
        guard
            let response = response,
            let newType = response.newType,
            response.error == nil
        else {
            let message = "We had trouble adding this type. Please try again."
            showError(message: message)
            return
        }

        quantityTypes.append(newType)
    }

    private func updateTypeName(type: QuantityType, newName: String) {
        guard let uuid = type.uuid else {
            return
        }

        let error = delegate?.quantityTypesViewModelUpdateName(
            self,
            uuid: uuid,
            newName: newName)

        if error != nil {
            let message = "We had trouble updating this type. Please try again."
            showError(message: message)
        }
    }

    private func removeType(uuid: String) -> Bool {
        let error = delegate?.quantityTypesViewModelRemoveType(self, uuid: uuid)
        if error != nil {
            let message = "We had trouble removing this type. Please try again."
            showError(message: message)
            return false
        }

        return true
    }

    private func showError(message: String?) {
        viewControllerDelegate?.quantityTypesViewModelPresentOkayAlert(
            self,
            title: "Error",
            message: message)
    }
}

// MARK: - CustomUITableViewDiffableDataSourceDelegate

extension QuantityTypesViewModel: CustomUITableViewDiffableDataSourceDelegate {
    func customUITableViewDiffableDataSource(
        canEditRowAt indexPath: IndexPath
    ) -> Bool {
        true
    }
}

// MARK: - SettingsViewModelQuantityTypesViewModelDelegate

extension QuantityTypesViewModel: SettingsViewModelQuantityTypesViewModelDelegate {
    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        quantityTypesUpdated types: [QuantityType]
    ) {
        quantityTypes = types
    }
}
