import Foundation
import UIKit
import MessageUI

protocol SettingsViewModelProtocol {
    var title: String { get }
    var dataSource: [SettingsRowType] { get set }
    var sessionManager: SessionManagerProtocol? { get set }
    var mavenImage: MavenImageProtocol { get set }
    var colors: MavenColorsProtocol { get set }
    var delegate: SettingsViewModelDelegate? { get set }
    var viewControllerDelegate: SettingsViewModelViewControllerDelegate? { get set }
    var manageAccountViewDelegate: SettingsViewModelManageAccountViewDelegate? { get set }
    var categoriesViewModelDelegate: SettingsViewModelCategoriesViewModelDelegate? { get set }

    func numberOfRowsInSection(_ section: Int) -> Int
    func getHeightForRow(at indexPath: IndexPath) -> CGFloat
    func rowTapped(indexPath: IndexPath)
    func getRowType(at indexPath: IndexPath) -> SettingsRowType

    func getProfileOverviewCellViewModel() -> ProfileOverviewTableViewCellViewModelProtocol
    func getManageAccountCellViewModel() -> TitleButtonTableViewCellViewModelProtocol
    func getSetupAccountCellViewModel() -> TitleSubtitleTableViewCellViewModelProtocol
    func getProfileNameTableViewCellViewModel() -> ProfileNameTableViewCellViewModelProtocol
    func getGeneralSectionTableViewCellViewModel(at indexPath: IndexPath) -> TitleButtonTableViewCellViewModelProtocol?
    func getMoreSectionTableViewCellViewModel(at indexPath: IndexPath) -> TitleButtonTableViewCellViewModelProtocol?
    func getAppInfoTableViewCellViewModel() -> AppInfoTableViewCellViewModelProtocol
    func getInlineTableViewHeaderCellViewModel(at indexPath: IndexPath) -> InlineTableViewHeaderCellViewModelProtocol?
    func getListSettingsViewModel() -> ListSettingsViewModelProtocol
    func getAdvancedSettingsViewModel() -> AdvancedSettingsViewModelProtocol
}

class SettingsViewModel: SettingsViewModelProtocol {
    // MARK: - Init

    init(
        sessionManager: SessionManagerProtocol? = SessionManager.shared,
        delegate: SettingsViewModelDelegate? = nil
    ) {
        self.sessionManager = sessionManager
        self.delegate = delegate
        setupDataSource()
    }

    // MARK: - Private properties

    private let contactUsURL: URL? = URL(string: MavenConstants.listMavenURL + "/contact")

    private let emailAlias: String = "contact@listmavenapp.com"

    private let leaveReviewURL: URL? = URL(string: MavenConstants.leaveReviewURLString)

    // MARK: - Public properties

    var title = "Settings"

    var dataSource: [SettingsRowType] = []

    var sessionManager: SessionManagerProtocol?

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: SettingsViewModelDelegate?

    weak var viewControllerDelegate: SettingsViewModelViewControllerDelegate?

    weak var manageAccountViewDelegate: SettingsViewModelManageAccountViewDelegate?

    weak var categoriesViewModelDelegate: SettingsViewModelCategoriesViewModelDelegate?

    weak var quantityTypesViewDelegate: SettingsViewModelQuantityTypesViewModelDelegate?

    // MARK: - Public methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
        switch dataSource[indexPath.row] {
        case let .header(type):
            return getHeaderRowHeight(forType: type)
        case let .general(rowType):
            return getGeneralSectionRowHeight(for: rowType)
        case let .more(rowType):
            return getMoreSectionRowHeight(for: rowType)
        case let .profile(type):
            return getProfileSectionRowHeight(forType: type)
        case .appInfo:
            return 135
        }
    }

    private func getGeneralSectionRowHeight(
        for rowType: GeneralSectionRowType
    ) -> CGFloat {
        switch rowType {
        case .categories, .dataManagement:
            return 56
        case .quantityTypes, .listSettings, .theme:
            return 50
        }
    }

    private func getMoreSectionRowHeight(
        for rowType: MoreSectionRowType
    ) -> CGFloat {
        switch rowType {
        case .about, .inviteFriends:
            return 56
        case .contactUs, .leaveReview:
            return 50
        }
    }

    func rowTapped(indexPath: IndexPath) {
        switch dataSource[indexPath.row] {
        case let .profile(profileRowType):
            switch profileRowType {
            case .name, .profileOverview:
                return
            case .manageAccount:
                manageAccountRowTapped()
            case .setupAccount:
                setupAccountRowTapped()
            }
        case .general:
            generalRowTapped(at: indexPath)
        case .more:
            moreRowTapped(at: indexPath)
        case .header, .appInfo:
            return
        }
    }

    func getRowType(at indexPath: IndexPath) -> SettingsRowType {
        dataSource[indexPath.row]
    }

    // MARK: - View Model Getters

    func getProfileOverviewCellViewModel() -> ProfileOverviewTableViewCellViewModelProtocol {
        let userProfileData = delegate?.settingsViewModelGetUserProfileData(self)

        return ProfileOverviewTableViewCellViewModel(
            name: userProfileData?.userName,
            email: userProfileData?.email)
    }

    func getManageAccountCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
        buildTitleButtonTableViewCellViewModel(
            title: "Manage account",
            maskedCorners: .bottom)
    }

    func getSetupAccountCellViewModel() -> TitleSubtitleTableViewCellViewModelProtocol {
        TitleSubtitleTableViewCellViewModel(
            title: "Not signed in",
            subtitle: "Sign in",
            maskedCorners: .bottom)
    }

    func getProfileNameTableViewCellViewModel(
    ) -> ProfileNameTableViewCellViewModelProtocol {
        let name = delegate?.settingsViewModelGetUserProfileData(self).userName
        return ProfileNameTableViewCellViewModel(
            name: name,
            maskedCorners: .all,
            delegate: self)
    }

    func getGeneralSectionTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> TitleButtonTableViewCellViewModelProtocol? {
        guard case let .general(rowType) = dataSource[indexPath.row] else {
            return nil
        }

        if rowType == .theme {
            let title = rowType.displayValue
            let subtitle = theme.userRequestedTheme.toString
            let menuActions = ThemeStyle.allCases.map { themeStyle in
                let state: UIMenuElement.State = themeStyle == theme.userRequestedTheme ? .on : .off
                return UIAction(title: themeStyle.toString, state: state) { _ in
                    self.theme.updateTheme(to: themeStyle)
                }
            }

            return TitleButtonTableViewCellViewModel(
                title: title,
                subtitle: subtitle,
                buttonType: .sortVertical,
                buttonInteractionEnabled: true,
                menuActions: menuActions,
                maskedCorners: nil)
        }

        let title = rowType.displayValue
        var subtitle: String?
        var maskedCorners: MaskedCorners?

        switch rowType {
        case .categories:
            maskedCorners = .top
        case .quantityTypes, .listSettings:
            break
        case .theme:
            subtitle = theme.userRequestedTheme.toString
        case .dataManagement:
            maskedCorners = .bottom
        }

        return buildTitleButtonTableViewCellViewModel(
            title: title,
            subtitle: subtitle,
            maskedCorners: maskedCorners)
    }

    func getMoreSectionTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> TitleButtonTableViewCellViewModelProtocol? {
        guard case let .more(rowType) = dataSource[indexPath.row] else {
            return nil
        }

        let title = rowType.displayValue
        var buttonType: TitleButtonTableViewCellViewModel.ButtonType?
        var maskedCorners: MaskedCorners?

        switch rowType {
        case .about:
            maskedCorners = .top
            buttonType = .externalLink
        case .contactUs, .leaveReview:
            buttonType = .externalLink
        case .inviteFriends:
            maskedCorners = .bottom
        }

        return buildTitleButtonTableViewCellViewModel(
            title: title,
            buttonType: buttonType,
            maskedCorners: maskedCorners)
    }

    func getAppInfoTableViewCellViewModel() -> AppInfoTableViewCellViewModelProtocol {
        AppInfoTableViewCellViewModel()
    }

    func getInlineTableViewHeaderCellViewModel(
        at indexPath: IndexPath
    ) -> InlineTableViewHeaderCellViewModelProtocol? {
        guard
            case let .header(title) = dataSource[indexPath.row]
        else {
            return nil
        }

        return InlineTableViewHeaderCellViewModel(title: title.rawValue)
    }

    func getListSettingsViewModel() -> ListSettingsViewModelProtocol {
        ListSettingsViewModel(delegate: self)
    }

    func getAdvancedSettingsViewModel() -> AdvancedSettingsViewModelProtocol {
        AdvancedSettingsViewModel(delegate: self)
    }

    // MARK: - Private functions

    private func setupDataSource() {
        let profileRows = getProfileSectionDataSource().map { SettingsRowType.profile($0) }
        let generalSectionRows = GeneralSectionRowType.allCases.map { SettingsRowType.general($0) }
        let moreSectionRows = MoreSectionRowType.allCases.map { SettingsRowType.more($0) }

        dataSource = profileRows
        if profileRows.isNotEmpty {
            dataSource.append(.header(.general))
        }

        dataSource.append(generalSectionRows)
        dataSource.append(.header(.more))
        dataSource.append(moreSectionRows)
        dataSource.append(.appInfo)
    }

    private func getProfileSectionDataSource() -> [ProfileSectionRowType] {
        guard FeatureFlags.realmEnabled else {
            return []
        }

        if sessionManager?.sessionType == .signedIn {
            return [.profileOverview, .manageAccount]
        } else {
            return [.profileOverview, .setupAccount]
        }
    }

    private func getHeaderRowHeight(
        forType type: SettingsSectionType
    ) -> CGFloat {
        switch type {
        case .profile:
            return 30
        case .general, .more:
            return 34
        }
    }

    private func getProfileSectionRowHeight(
        forType type: ProfileSectionRowType
    ) -> CGFloat {
        switch type {
        case .name:
            return 62
        case .profileOverview:
            return 90
        case .setupAccount:
            return 56
        case .manageAccount:
            return 56
        }
    }

    private func generalRowTapped(at indexPath: IndexPath) {
        guard case let .general(rowType) = dataSource[indexPath.row] else {
            return
        }

        switch rowType {
        case .categories:
            categoriesRowTapped()
        case .quantityTypes:
            quantityTypesRowTapped()
        case .listSettings:
            listSettingsRowTapped()
        case .theme:
            themeRowTapped()
        case .dataManagement:
            advancedSettingsRowTapped()
        }
    }

    private func moreRowTapped(at indexPath: IndexPath) {
        guard case let .more(rowType) = dataSource[indexPath.row] else {
            return
        }

        switch rowType {
        case .about:
            aboutRowTapped()
        case .contactUs:
            contactUsRowTapped()
        case .leaveReview:
            leaveReviewRowTapped()
        case .inviteFriends:
            shareRowTapped()
        }
    }

    private func manageAccountRowTapped() {
        let viewModel = ManageAccountViewModel(delegate: self)
        manageAccountViewDelegate = viewModel
        viewControllerDelegate?.settingsViewModelNavigateToManageAccountView(
            self,
            withViewModel: viewModel)
    }

    private func setupAccountRowTapped() {
        sessionManager?.setupforSetupAccountContext()
    }

    private func categoriesRowTapped() {
        let viewModel = CategoriesViewModel(delegate: self)
        categoriesViewModelDelegate = viewModel
        viewControllerDelegate?.settingsViewModelNavigateToCategoriesView(self, withViewModel: viewModel)
    }

    private func quantityTypesRowTapped() {
        let viewModel = QuantityTypesViewModel(delegate: self)
        quantityTypesViewDelegate = viewModel
        viewControllerDelegate?.settingsViewModelNavigateToQuantityTypesView(self, withViewModel: viewModel)
    }

    private func listSettingsRowTapped() {
        viewControllerDelegate?.settingsViewModelNavigateToListSettingsView(self)
    }

    private func themeRowTapped() {
        guard #unavailable(iOS 14.0) else {
            return
        }

        let options: [RadioOption] = ThemeStyle.allCases.map {
            let id = $0.rawValue
            let title = $0.toString
            let selected = theme.userRequestedTheme == $0

            return RadioOption(id: id, title: title, selected: selected)
        }

        let viewModel = RadioButtonOptionsViewModel(title: "Theme", options: options, delegate: self)
        viewControllerDelegate?.settingsViewModelPresentChooseThemeView(
            self,
            withViewModel: viewModel)
    }

    private func advancedSettingsRowTapped() {
        viewControllerDelegate?.settingsViewModelNavigateToAdvancedSettingsView(self)
    }

    private func aboutRowTapped() {
        guard let url = URL(string: MavenConstants.listMavenURL) else {
            return
        }

        viewControllerDelegate?.settingsViewModelPresentSafariVC(self, url: url)
    }

    private func contactUsRowTapped() {
        if let url = contactUsURL {
            viewControllerDelegate?.settingsViewModelPresentSafariVC(self, url: url)
        } else if MFMailComposeViewController.canSendMail() {
            let recipients = [emailAlias]
            viewControllerDelegate?.settingsViewModelPresentMailComposeVC(self, recipients: recipients)
        } else {
            let title = "Mail not configured"
            let message = "Send an email to \(emailAlias)"

            viewControllerDelegate?.settingsViewModelDisplayAlert(self, withTitle: title, withMessage: message)
        }
    }

    private func leaveReviewRowTapped() {
        guard let url = leaveReviewURL else {
            return
        }

        viewControllerDelegate?.settingsViewModel(self, openURL: url)
    }

    private func shareRowTapped() {
        guard
            let url = URL(string: MavenConstants.appStoreURLString)
        else {
            return
        }

        let items = [url]
        viewControllerDelegate?.settingsViewModelShowUIActivityViewController(
            self,
            withItems: items)
    }

    private func buildTitleButtonTableViewCellViewModel(
        title: String,
        subtitle: String? = nil,
        buttonType: TitleButtonTableViewCellViewModel.ButtonType? = .arrow,
        maskedCorners: MaskedCorners? = .all
    ) -> TitleButtonTableViewCellViewModelProtocol {
        TitleButtonTableViewCellViewModel(
            title: title,
            subtitle: subtitle,
            buttonType: buttonType,
            maskedCorners: maskedCorners)
    }
}

// MARK: - ProfileNameTableViewCellViewModelDelegate

extension SettingsViewModel: ProfileNameTableViewCellViewModelDelegate {
    func profileNameTableViewCellViewModelUpdateUserName(
        _ profileNameTableViewViewModelCell: ProfileNameTableViewCellViewModelProtocol,
        withName name: String
    ) {
        let formattedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        _ = delegate?.settingsViewModel(self, updateUserName: formattedName) // TODO: display error 
    }
}

// MARK: - CategoriesViewModelDelegate

extension SettingsViewModel: CategoriesViewModelDelegate {
    func categoriesViewModelGetAllCategories(
        _ categoriesViewModel: CategoriesViewModelProtocol
    ) -> [Category] {
        delegate?.settingsViewModelGetAllCategories(self) ?? []
    }

    func categoriesViewModelAddCategory(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        delegate?.settingsViewModelAddCategory(
            self,
            name: name,
            commonCategory: commonCategory) { completion($0, $1) }
    }

    func categoriesViewModelUpdateCategory(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        id: String,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Error?) -> Void
    ) {
        delegate?.settingsViewModelUpdateCategory(
            self,
            id: id,
            name: name,
            commonCategory: commonCategory) { completion($0) }
    }

    func categoriesViewModel(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        removeCategory category: Category
    ) -> Error? {
        delegate?.settingsViewModel(
            self,
            removeCategory: category)
    }
}

// MARK: - QuantityTypesViewModelDelegate

extension SettingsViewModel: QuantityTypesViewModelDelegate {
    func quantityTypesViewModelGetQuantityTypes(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    ) -> [QuantityType]? {
        delegate?.settingsViewModelGetQuantityTypes(self)
    }

    func quantityTypesViewModelAddType(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        name: String
    ) -> (newType: QuantityType?, error: Error?)? {
        delegate?.settingsViewModelAddType(self, name: name)
    }

    func quantityTypesViewModelUpdateName(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        uuid: String,
        newName: String
    ) -> Error? {
        delegate?.settingsViewModelUpdateQuantityTypeName(
            self,
            uuid: uuid,
            newName: newName)
    }

    func quantityTypesViewModelRemoveType(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        uuid: String
    ) -> Error? {
        delegate?.settingsViewModelRemoveQuantityType(
            self,
            uuid: uuid)
    }
}

// MARK: - ChooseThemeViewModelDelegate

extension SettingsViewModel: RadioButtonOptionsViewModelDelegate {
    func radioButtonOptionsViewModel(
        _ radioButtonOptionsViewModel: BottomCardModalViewModelProtocol,
        optionSelected option: RadioOption,
        tag: Int?
    ) {
        guard
            let themeStyle = ThemeStyle(rawValue: option.id)
        else {
            return
        }

        theme.updateTheme(to: themeStyle)
    }
}

// MARK: - AllListsViewModelSettingsViewModelDelegate

extension SettingsViewModel: AllListsViewModelSettingsViewModelDelegate {
    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        categoriesUpdated categories: [Category]
    ) {
        categoriesViewModelDelegate?.settingsViewModel(self, categoriesUpdated: categories)
    }

    func allListsViewModelUserNameUpdated(
        _ allListsViewModel: AllListsViewModelProtocol
    ) {
        viewControllerDelegate?.settingsViewModelReloadTableView(self)
        manageAccountViewDelegate?.settingsViewModelUserNameUpdated(self)
    }

    func allListsViewModelUpdateColorScheme(
        _ allListsViewModel: AllListsViewModelProtocol
    ) {
        viewControllerDelegate?.settingsViewModelUpdateColorScheme(self)
    }

    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        quantityTypesUpdated types: [QuantityType]
    ) {
        quantityTypesViewDelegate?.settingsViewModel(self, quantityTypesUpdated: types)
    }
}

// MARK: - ManageAccountViewModelDelegate

extension SettingsViewModel: ManageAccountViewModelDelegate {
    func manageAccountViewModelGetUserProfileData(
        _ manageAccountViewModel: ManageAccountViewModelProtocol
    ) -> (userName: String?, email: String?)? {
        delegate?.settingsViewModelGetUserProfileData(self)
    }

    func manageAccountViewModel(
        _ manageAccountViewModel: ManageAccountViewModelProtocol,
        updateUserName userName: String
    ) -> Error? {
        delegate?.settingsViewModel(self, updateUserName: userName)
    }
}

// MARK: - ListSettingsViewModelDelegate

extension SettingsViewModel: ListSettingsViewModelDelegate {
    func listSettingsViewModelGetItemSortingDefault(
        _ listSettingsViewModel: ListSettingsViewModelProtocol
    ) -> List.ItemSortStyle? {
        delegate?.settingsViewModelGetItemSortingDefault(self)
    }

    func listSettingsViewModel(
        _ listSettingsViewModel: ListSettingsViewModelProtocol,
        setItemSortingDefault sortStyle: List.ItemSortStyle
    ) -> Error? {
        delegate?.settingsViewModel(self, setItemSortingDefault: sortStyle)
    }

    func listSettingsViewModelGetCategorySortingDefault(
        _ listSettingsViewModel: ListSettingsViewModelProtocol
    ) -> List.CategorySortStyle? {
        delegate?.settingsViewModelGetCategorySortingDefault(self)
    }

    func listSettingsViewModel(
        _ listSettingsViewModel: ListSettingsViewModelProtocol,
        setCategorySortingDefault sortStyle: List.CategorySortStyle
    ) -> Error? {
        delegate?.settingsViewModel(self, setCategorySortingDefault: sortStyle)
    }
}

// MARK: - AdvancedSettingsViewModelDelegate

extension SettingsViewModel: AdvancedSettingsViewModelDelegate {
    func advancedSettingsViewModelCanUserUploadLocalData(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol
    ) -> Bool {
        delegate?.settingsViewModelCanUserUploadLocalData(self) ?? false
    }

    func advancedSettingsViewModelUploadLocalData(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        completion: @escaping () -> Void
    ) {
        delegate?.settingsViewModelUploadLocalData(self) { completion() }
    }

    func advancedSettingsViewModelDeleteAllItemsHistory(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    ) {
        delegate?.settingsViewModelDeleteAllItemsHistory(self) { completion($0) }
    }

    func advancedSettingsViewModelDeleteAllLists(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        completion: @escaping (Error?) -> Void
    ) {
        delegate?.settingsViewModelDeleteAllLists(self) { completion($0) }
    }
}
