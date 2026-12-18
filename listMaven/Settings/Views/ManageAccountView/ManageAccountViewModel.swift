import Foundation
import UIKit

protocol ManageAccountViewModelProtocol {
    var title: String { get }
    var environmentText: String? { get }
    var delegate: ManageAccountViewModelDelegate? { get set }
    var viewControllerDelegate: ManageAccountViewModelViewControllerDelegate? { get set }

    func numberOfRowsInSection(_ section: Int) -> Int
    func getRowType(at indexPath: IndexPath) -> ManageAccountViewRowType
    func getHeightForRow(at indexPath: IndexPath) -> CGFloat
    func rowTapped(at indexPath: IndexPath)

    func getProfileOverviewCellViewModel() -> ProfileOverviewTableViewCellViewModelProtocol
    func getLogoutViewModel() -> TitleButtonTableViewCellViewModelProtocol
    func getUpdateUserNameCellViewModel() -> TitleButtonTableViewCellViewModelProtocol
    func getChangePasswordCellViewModel() -> TitleButtonTableViewCellViewModelProtocol
    func getRemoveAccountCellViewModel() -> TitleButtonTableViewCellViewModelProtocol
}

protocol ManageAccountViewModelDelegate: AnyObject {
    func manageAccountViewModelGetUserProfileData(
        _ manageAccountViewModel: ManageAccountViewModelProtocol
    ) -> (userName: String?, email: String?)?

    func manageAccountViewModel(
        _ manageAccountViewModel: ManageAccountViewModelProtocol,
        updateUserName userName: String
    ) -> Error?
}

protocol ManageAccountViewModelViewControllerDelegate: AnyObject {
    func manageAccountViewModelReloadTableView(
        _ manageAccountViewModel: ManageAccountViewModelProtocol
    )

    func manageAccountViewModelShowTextfieldAlert(
        _ manageAccountViewModel: ManageAccountViewModelProtocol,
        title: String,
        message: String?,
        defaultText: String?,
        completion: @escaping (String?) -> Void
    )

    func manageAccountViewModelPresentBottomCardModalView(
        _ manageAccountViewModel: ManageAccountViewModelProtocol,
        withViewModel viewModel: BottomCardModalViewModelProtocol
    )

    func manageAccountViewModelPopSelf(
        _ manageAccountViewModel: ManageAccountViewModelProtocol
    )
}

enum ManageAccountViewRowType: CaseIterable {
    case profileOverview
    case logout
    case updateUserName
    case removeAccount
}

class ManageAccountViewModel: ManageAccountViewModelProtocol {
    // MARK: - Init

    init(
        delegate: ManageAccountViewModelDelegate? = nil
    ) {
        self.delegate = delegate
    }

    // MARK: - Public Properties

    var title = "Manage Account"

    var environmentText: String? {
        let env = RealmAppManager.shared.env
        return (env == .development) ? env.rawValue.uppercased() : nil
    }

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: ManageAccountViewModelDelegate?

    weak var viewControllerDelegate: ManageAccountViewModelViewControllerDelegate?

    // MARK: - Private properties

    private var dataSource: [ManageAccountViewRowType] = ManageAccountViewRowType.allCases

    // MARK: - Public methods

    func numberOfRowsInSection(
        _ section: Int
    ) -> Int {
        dataSource.count
    }

    func getRowType(
        at indexPath: IndexPath
    ) -> ManageAccountViewRowType {
        dataSource[indexPath.row]
    }

    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
        switch dataSource[indexPath.row] {
        case .profileOverview:
            return 90
        case .logout, .updateUserName:
            return 50
        case .removeAccount:
            return 56
        }
    }

    func rowTapped(at indexPath: IndexPath) {
        switch dataSource[indexPath.row] {
        case .profileOverview:
            return
        case .logout:
            logoutButtonTapped()
        case .updateUserName:
            updateUserName()
        case .removeAccount:
            removeAccountRowTapped()
        }
    }

    // MARK: - View Model Getters

    func getProfileOverviewCellViewModel() -> ProfileOverviewTableViewCellViewModelProtocol {
        let userProfileData = getUserProfileData()

        return ProfileOverviewTableViewCellViewModel(
            name: userProfileData?.userName,
            email: userProfileData?.email)
    }

    func getLogoutViewModel() -> TitleButtonTableViewCellViewModelProtocol {
        TitleButtonTableViewCellViewModel(title: "Log out")
    }

    func getUpdateUserNameCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
        TitleButtonTableViewCellViewModel(title: "Update your name")
    }

    func getChangePasswordCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
        TitleButtonTableViewCellViewModel(title: "Change your password")
    }

    func getRemoveAccountCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
        TitleButtonTableViewCellViewModel(
            title: "Remove your account",
            actionType: .destructive,
            maskedCorners: .bottom)
    }

    // MARK: - Private methods

    private func getUserProfileData() -> (userName: String?, email: String?)? {
        delegate?.manageAccountViewModelGetUserProfileData(self)
    }

    private func updateUserName() {
        let title = "Update your name"
        let userName = getUserProfileData()?.userName

        showTextfieldAlert(title: title, message: nil, defaultText: userName) { newUserName in
            _ = self.delegate?.manageAccountViewModel(self, updateUserName: newUserName ?? "")
        }
    }

    private func showTextfieldAlert(
        title: String,
        message: String?,
        defaultText: String? = nil,
        completion: @escaping (String?) -> Void
    ) {
        viewControllerDelegate?.manageAccountViewModelShowTextfieldAlert(
            self,
            title: title,
            message: message,
            defaultText: defaultText
        ) { completion($0) }
    }

    private func logoutButtonTapped() {
        let viewModel = ConfirmLogoutViewModel()
        viewControllerDelegate?.manageAccountViewModelPresentBottomCardModalView(
            self,
            withViewModel: viewModel)
    }

    private func removeAccountRowTapped() {
        let viewModel = ConfirmRemoveAccountViewModel()
        viewControllerDelegate?.manageAccountViewModelPresentBottomCardModalView(
            self,
            withViewModel: viewModel)
    }
}

// MARK: - SettingsViewModelManageAccountViewDelegate

extension ManageAccountViewModel: SettingsViewModelManageAccountViewDelegate {
    func settingsViewModelUserNameUpdated(
        _ settingsViewModel: SettingsViewModelProtocol
    ) {
        viewControllerDelegate?.manageAccountViewModelReloadTableView(self)
    }
}
