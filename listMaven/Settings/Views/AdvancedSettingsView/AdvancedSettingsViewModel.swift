import Foundation
import UIKit

protocol AdvancedSettingsViewModelProtocol: LeftJustifiedTitleTableViewCellDelegate {
    var title: String { get }
    var delegate: AdvancedSettingsViewModelDelegate? { get set }
    var viewControllerDelegate: AdvancedSettingsViewModelViewControllerDelegate? { get set }

    func numberOfRowsInSection(_ section: Int) -> Int
    func getRowType(at indexPath: IndexPath) -> AdvancedSettingsViewModel.RowType
    func getHeightForRow(at indexPath: IndexPath) -> CGFloat
    func rowTapped(at indexPath: IndexPath)

    func getInlineTableViewHeaderCellViewModel(at indexPath: IndexPath) -> InlineTableViewHeaderCellViewModelProtocol?
    func getDataManagementTableViewCellModel(at indexPath: IndexPath) -> TitleButtonTableViewCellViewModelProtocol?
    func getLocalDataMergeCellViewModel() -> LeftJustifiedTextTableViewCellViewModelProtocol
    func getClientIDTableViewCellViewModel() -> TitleButtonTableViewCellViewModelProtocol
}

protocol AdvancedSettingsViewModelDelegate: AnyObject {
    func advancedSettingsViewModelDeleteAllItemsHistory(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    )

    func advancedSettingsViewModelDeleteAllLists(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    )

    func advancedSettingsViewModelCanUserUploadLocalData(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol
    ) -> Bool

    func advancedSettingsViewModelUploadLocalData(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        completion: @escaping () -> Void
    )
}

protocol AdvancedSettingsViewModelViewControllerDelegate: AnyObject {
    func advancedSettingsViewModelReloadTableView(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol
    )

    func advancedSettingsViewModelDisplayAlert(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        withTitle title: String,
        withMessage message: String
    )

    func advancedSettingsViewModelDisplayVerifyDeleteAlert(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        withTitle title: String,
        withMessage message: String?,
        completion: @escaping (Bool) -> Void
    )

    func advancedSettingsViewModelShowToast(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        withMessage title: String
    )

    func advancedSettingsViewModelPopSelf(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol
    )
}

class AdvancedSettingsViewModel: AdvancedSettingsViewModelProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(delegate: AdvancedSettingsViewModelDelegate? = nil) {
        self.delegate = delegate
    }

    // MARK: - Private Properties

    private var dataSource: [RowType] {
        var dataSource: [RowType] = [.deleteSavedAllItemsHistory, .deleteAllListData]

        if FeatureFlags.realmEnabled, delegate?.advancedSettingsViewModelCanUserUploadLocalData(self) ?? false {
            dataSource.append([.header("Misc"), .uploadLocalData])
        }

        if !device.clientID.isNilOrEmpty {
            dataSource.append([.header("Client ID"), .clientId])
        }

        return dataSource
    }

    // MARK: - Public Properties

    var title = "Data Management"

    var colors: MavenColorsProtocol = MavenColors()

    var mavenImage: MavenImageProtocol = MavenImage()

    var device: MavenUIDeviceProtocol = MavenUIDevice()

    var userDefaults: MavenUserDefaultsProtocol = MavenUserDefaults()

    weak var delegate: AdvancedSettingsViewModelDelegate?

    weak var viewControllerDelegate: AdvancedSettingsViewModelViewControllerDelegate?

    // MARK: - Enum

    enum RowType: Hashable {
        case header(String)
        case deleteSavedAllItemsHistory
        case deleteAllListData
        case uploadLocalData
        case clientId

        var title: String {
            switch self {
            case .header, .clientId:
                return ""
            case .deleteSavedAllItemsHistory:
                return "Delete cached data"
            case .deleteAllListData:
                return "Delete all list data"
            case .uploadLocalData:
                return "Backup local data"
            }
        }

        var tag: Int {
            hashValue
        }

        var supplementaryInfo: String {
            switch self {
            case .header, .uploadLocalData, .clientId:
                return ""
            case .deleteSavedAllItemsHistory:
                return """
                This removes all non-essential data that the app collects to deliver an improved experience.
                """
            case .deleteAllListData:
                return """
                This removes all stored list data, meaning your lists and their items. You cannot undo this action.
                """
            }
        }
    }

    // MARK: - Public Methods

    func numberOfRowsInSection(
        _ section: Int
    ) -> Int {
        dataSource.count
    }

    func getRowType(
        at indexPath: IndexPath
    ) -> AdvancedSettingsViewModel.RowType {
        dataSource[indexPath.row]
    }

    func getHeightForRow(
        at indexPath: IndexPath
    ) -> CGFloat {
        switch dataSource[indexPath.row] {
        case .header:
            return 50
        case .deleteSavedAllItemsHistory, .deleteAllListData:
            return 56
        case .uploadLocalData, .clientId:
            return 62
        }
    }

    func rowTapped(
        at indexPath: IndexPath
    ) {
        switch dataSource[indexPath.row] {
        case .header:
            return
        case .deleteSavedAllItemsHistory:
            handleDeleteAllItemsHistoryRowTapped()
        case .deleteAllListData:
            handleDeleteAllListDataRowTapped()
        case .uploadLocalData:
            handleLocalDataMergeRowTapped()
        case .clientId:
            handleClientIdRowTapped()
        }
    }

    func getInlineTableViewHeaderCellViewModel(
        at indexPath: IndexPath
    ) -> InlineTableViewHeaderCellViewModelProtocol? {
        guard
            case let .header(title) = dataSource[indexPath.row]
        else {
            return nil
        }

        return InlineTableViewHeaderCellViewModel(title: title)
    }

    func getDataManagementTableViewCellModel(
        at indexPath: IndexPath
    ) -> TitleButtonTableViewCellViewModelProtocol? {
        let rowType = getRowType(at: indexPath)

        let title = rowType.title
        let buttonType: TitleButtonTableViewCellViewModel.ButtonType = .questionMark
        var actionType: TitleButtonTableViewCellViewModel.ActionType = .normal
        var maskedCorners: MaskedCorners = .all
        let tag = rowType.tag

        if rowType == .deleteSavedAllItemsHistory {
            maskedCorners = .top
        } else if rowType == .deleteAllListData {
            maskedCorners = .bottom
            actionType = .destructive
        }

        return TitleButtonTableViewCellViewModel(
            title: title,
            buttonType: buttonType,
            buttonInteractionEnabled: true,
            actionType: actionType,
            maskedCorners: maskedCorners,
            tag: tag)
    }

    func getLocalDataMergeCellViewModel() -> LeftJustifiedTextTableViewCellViewModelProtocol {
        LeftJustifiedTextTableViewCellViewModel(
            title: RowType.uploadLocalData.title,
            horizConstraint: 30)
    }

    func getClientIDTableViewCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
        let title = device.clientID ?? "None"

        return TitleButtonTableViewCellViewModel(
            title: title,
            buttonType: .copy,
            maskedCorners: .all)
    }

    // MARK: - Private methods

    private func handleDeleteAllItemsHistoryRowTapped() {
        let title = "Are you sure?"
        let message = "Are you sure you want to delete all the cached data?"

        showVerifyDeleteAlert(title: title, message: message) { deleteConfirmed in
            guard deleteConfirmed else {
                return
            }

            self.delegate?.advancedSettingsViewModelDeleteAllItemsHistory(self) { error in
                var title: String
                var message: String
                if let error = error {
                    self.log(.error, message: error.toString, error: error)
                    title = "Error"
                    message = "There was a problem deleting the data"
                } else {
                    title = "Success"
                    message = "Data successfully deleted"
                }

                self.showAlert(title: title, message: message)
            }
        }
    }

    private func handleDeleteAllListDataRowTapped() {
        let title = "Are you sure?"
        let message = "Are you sure you want to delete all the list data?"

        showVerifyDeleteAlert(title: title, message: message) { deleteConfirmed in
            guard deleteConfirmed else {
                return
            }

            self.delegate?.advancedSettingsViewModelDeleteAllLists(self) { error in
                var title: String
                var message: String
                if let error = error {
                    self.log(.error, message: error.toString, error: error)
                    title = "Error"
                    message = "There was a problem deleting the data"
                } else {
                    title = "Success"
                    message = "Data successfully deleted"
                }

                self.showAlert(title: title, message: message)
            }
        }
    }

    private func handleLocalDataMergeRowTapped() {
        let title = "Backup your local data?"
        let message = "You can only do this once"
        showVerifyDeleteAlert(title: title, message: message) { confirmed in
            if confirmed {
                self.delegate?.advancedSettingsViewModelUploadLocalData(self) {
                    self.showAlert(title: "Success", message: "Local data backed up")
                    self.viewControllerDelegate?.advancedSettingsViewModelReloadTableView(self)
                }
            }
        }
    }

    private func handleClientIdRowTapped() {
        guard let clientId = device.clientID else {
            return
        }

        UIPasteboard.general.string = clientId

        let title = "Copied to clipboard!"
        viewControllerDelegate?.advancedSettingsViewModelShowToast(self, withMessage: title)
    }

    private func showVerifyDeleteAlert(
        title: String,
        message: String,
        completion: @escaping (Bool) -> Void
    ) {
        viewControllerDelegate?.advancedSettingsViewModelDisplayVerifyDeleteAlert(
            self,
            withTitle: title,
            withMessage: message) { completion($0) }
    }

    private func showAlert(
        title: String,
        message: String
    ) {
        viewControllerDelegate?.advancedSettingsViewModelDisplayAlert(
            self,
            withTitle: title,
            withMessage: message)
    }
}

// MARK: - LeftJustifiedTitleTableViewCellDelegate

extension AdvancedSettingsViewModel: LeftJustifiedTitleTableViewCellDelegate {
    func leftJustifiedTitleTableViewCellRightButtonTapped(
        _ leftJustifiedTitleTableViewCell: TitleButtonTableViewCell
    ) {
        guard let tag = leftJustifiedTitleTableViewCell.viewModel?.tag else {
            return
        }

        var title: String
        var message: String

        switch tag {
        case RowType.deleteSavedAllItemsHistory.tag:
            title = RowType.deleteSavedAllItemsHistory.title
            message = RowType.deleteSavedAllItemsHistory.supplementaryInfo
        case RowType.deleteAllListData.tag:
            title = RowType.deleteAllListData.title
            message = RowType.deleteAllListData.supplementaryInfo
        default:
            return
        }

        viewControllerDelegate?.advancedSettingsViewModelDisplayAlert(
            self,
            withTitle: title,
            withMessage: message)
    }
}
