import UIKit
import MessageUI

class SettingsViewController: BaseUITableViewController {
    // MARK: - Private Properties

    private var navItemBackButton: UIBarButtonItem {
        let backItem = UIBarButtonItem()
        backItem.title = nil
        backItem.tintColor = colors.get(.labelPrimary)

        return backItem
    }

    // MARK: - Public properties

    var viewModel: SettingsViewModelProtocol?

    lazy var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Setup functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        setupNavItem()
        setupViewTapRecognizer()
        stylizeView()
        setupSubviews()
    }

    private func setupNavItem() {
        navigationItem.setLeftAlignedTitle(viewModel?.title ?? "")
        let doneButton = UIBarButtonItem(
            title: "Close",
            target: self,
            action: #selector(doneButtonTapped))
        navigationItem.rightBarButtonItem = doneButton
    }

    private func stylizeView() {
        setColorScheme()
    }

    private func setupSubviews() {
        setupTableView()
    }

    private func setColorScheme() {
        view.backgroundColor = colors.get(.backgroundPrimary)
        setupNavItem()
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.alwaysBounceVertical = false
        tableView.showsVerticalScrollIndicator = false
        tableView.separatorStyle = .none
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerCells([
            InlineTableViewHeaderCell.self,
            ProfileOverviewTableViewCell.self,
            ProfileNameTableViewCell.self,
            TitleButtonTableViewCell.self,
            TitleSubtitleTableViewCell.self,
            AppInfoTableViewCell.self
        ])
    }

    private func setupViewTapRecognizer() {
        let tapRecognizer = UITapGestureRecognizer(
            target: self,
            action: #selector(viewTapped))

        tapRecognizer.cancelsTouchesInView = false
        view.addGestureRecognizer(tapRecognizer)
    }

    // MARK: - Navigation functions

    private func navigateToManageAccountView(
        viewModel: ManageAccountViewModelProtocol
    ) {
        guard
            let vc: ManageAccountViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        navigationItem.backBarButtonItem = navItemBackButton
        navigationController?.pushViewController(vc, animated: true)
    }

    private func navigateToCategoriesView(
        viewModel: CategoriesViewModelProtocol
    ) {
        guard
            let vc: CategoriesViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        navigationItem.backBarButtonItem = navItemBackButton
        navigationController?.pushViewController(vc, animated: true)
    }

    private func navigateToQuantityTypesView(
        viewModel: QuantityTypesViewModelProtocol
    ) {
        guard
            let vc: QuantityTypesViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        navigationItem.backBarButtonItem = navItemBackButton
        navigationController?.pushViewController(vc, animated: true)
    }

    private func navigateToListSettingsView() {
        let vc = ListSettingsViewController()
        vc.viewModel = viewModel?.getListSettingsViewModel()
        navigationItem.backBarButtonItem = navItemBackButton
        navigationController?.pushViewController(vc, animated: true)
    }

    private func navigateToAdvancedSettingsView() {
        guard
            let vc: AdvancedSettingsViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel?.getAdvancedSettingsViewModel()
        navigationItem.backBarButtonItem = navItemBackButton
        navigationController?.pushViewController(vc, animated: true)
    }

    // MARK: - Private Methods

    private func presentChooseThemeView(
        withViewModel viewModel: BottomCardModalViewModelProtocol
    ) {
        guard
            let vc: BottomCardModalViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        vc.modalPresentationStyle = .overCurrentContext
        controllerPresenter.present(vc, animated: false, from: self, completion: nil)
    }

    // MARK: - Callbacks

    @objc func doneButtonTapped() {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }

    @objc func viewTapped() {
        view.endEditing(true)
    }
}

// MARK: - UITableViewDataSource

extension SettingsViewController {
    override func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        viewModel?.numberOfRowsInSection(section) ?? 0
    }

    override func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.getHeightForRow(at: indexPath) ?? 0
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let rowType = viewModel?.getRowType(at: indexPath)
        switch rowType {
        case let .header(sectionRowType):
            return getSectionHeaderRowCell(for: sectionRowType, at: indexPath)
        case let .profile(profileRowType):
            return getProfileSectionRowCell(for: profileRowType)
        case .general:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getGeneralSectionTableViewCellViewModel(at: indexPath)
            return cell
        case .more:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getMoreSectionTableViewCellViewModel(at: indexPath)
            return cell
        case .appInfo:
            let cell: AppInfoTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getAppInfoTableViewCellViewModel()
            return cell
        default:
            return UITableViewCell()
        }
    }

    private func getSectionHeaderRowCell(
        for sectionRowType: SettingsSectionType,
        at indexPath: IndexPath
    ) -> UITableViewCell {
        let cell: InlineTableViewHeaderCell = tableView.dequeueTypedCell()
        cell.viewModel = viewModel?.getInlineTableViewHeaderCellViewModel(at: indexPath)
        return cell
    }

    private func getProfileSectionRowCell(
        for rowType: ProfileSectionRowType
    ) -> UITableViewCell {
        switch rowType {
        case .manageAccount:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getManageAccountCellViewModel()
            return cell
        case .setupAccount:
            let cell: TitleSubtitleTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getSetupAccountCellViewModel()
            return cell
        case .name:
            let cell: ProfileNameTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getProfileNameTableViewCellViewModel()
            return cell
        case .profileOverview:
            let cell: ProfileOverviewTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getProfileOverviewCellViewModel()
            return cell
        }
    }
}

// MARK: - UITableViewDelegate

extension SettingsViewController {
    override func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        viewModel?.rowTapped(indexPath: indexPath)
    }
}

// MARK: - SettingsViewModelViewControllerDelegate

extension SettingsViewController: SettingsViewModelViewControllerDelegate {
    func settingsViewModelDisplayVerifyDeleteAlert(
        _ settingsViewModel: SettingsViewModelProtocol,
        withTitle title: String,
        withMessage message: String?,
        completionHandler: @escaping (Bool) -> Void
    ) {
        showVerifyDeleteAlert(title: title, message: message) { confirmed in
            completionHandler(confirmed)
        }
    }

    func settingsViewModelDisplayAlert(
        _ settingsViewModel: SettingsViewModelProtocol,
        withTitle title: String?,
        withMessage message: String
    ) {
        showGeneralAlert(title: title, message: message)
    }

    func settingsViewModelShowUIActivityViewController(
        _ settingsViewModel: SettingsViewModelProtocol,
        withItems items: [Any]
    ) {
        let activityViewController = UIActivityViewController(
            activityItems: items,
            applicationActivities: nil)

        controllerPresenter.present(
            activityViewController,
            animated: true,
            from: self,
            completion: nil)
    }

    func settingsViewModelReloadTableView(
        _ settingsViewModel: SettingsViewModelProtocol
    ) {
        tableView.reloadData()
    }

    func settingsViewModelNavigateToCategoriesView(
        _ settingsViewModel: SettingsViewModelProtocol,
        withViewModel viewModel: CategoriesViewModelProtocol
    ) {
        navigateToCategoriesView(viewModel: viewModel)
    }

    func settingsViewModelNavigateToQuantityTypesView(
        _ settingsViewModel: SettingsViewModelProtocol,
        withViewModel viewModel: QuantityTypesViewModelProtocol
    ) {
        navigateToQuantityTypesView(viewModel: viewModel)
    }

    func settingsViewModelPresentChooseThemeView(
        _ settingsViewModel: SettingsViewModelProtocol,
        withViewModel viewModel: BottomCardModalViewModelProtocol
    ) {
        presentChooseThemeView(withViewModel: viewModel)
    }

    func settingsViewModelUpdateColorScheme(
        _ settingsViewModel: SettingsViewModelProtocol
    ) {
        setColorScheme()
        tableView.reloadData()
        setNeedsStatusBarAppearanceUpdate()
    }

    func settingsViewModelNavigateToManageAccountView(
        _ settingsViewModel: SettingsViewModelProtocol,
        withViewModel viewModel: ManageAccountViewModelProtocol
    ) {
        navigateToManageAccountView(viewModel: viewModel)
    }

    func settingsViewModelNavigateToListSettingsView(
        _ settingsViewModel: SettingsViewModelProtocol
    ) {
        navigateToListSettingsView()
    }

    func settingsViewModelNavigateToAdvancedSettingsView(
        _ settingsViewModel: SettingsViewModelProtocol
    ) {
        navigateToAdvancedSettingsView()
    }

    func settingsViewModelDismissSelf(
        _ settingsViewModel: SettingsViewModelProtocol
    ) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }

    func settingsViewModelPresentSafariVC(
        _ settingsViewModel: SettingsViewModelProtocol,
        url: URL
    ) {
        let safariVC = MavenSFSafariViewController(url: url)
        controllerPresenter.present(safariVC, animated: true, from: self, completion: nil)
    }

    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        openURL url: URL
    ) {
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
    }

    func settingsViewModelPresentMailComposeVC(
        _ settingsViewModel: SettingsViewModelProtocol,
        recipients: [String]
    ) {
        let mailComposeVC = MFMailComposeViewController()
        mailComposeVC.mailComposeDelegate = self
        mailComposeVC.setToRecipients(recipients)

        controllerPresenter.present(mailComposeVC, animated: true, from: self, completion: nil)
    }
}

// MARK: - MFMailComposeViewControllerDelegate

extension SettingsViewController: MFMailComposeViewControllerDelegate {
    func mailComposeController(
        _ controller: MFMailComposeViewController,
        didFinishWith result: MFMailComposeResult,
        error: Error?
    ) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }
}

// MARK: - Alerts

extension SettingsViewController {
    private func showVerifyDeleteAlert(
        title: String,
        message: String?,
        completionHandler: @escaping (Bool) -> Void
    ) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert)

        let okayAction = UIAlertAction(title: "Yes", style: .default) { _ in
            completionHandler(true)
        }

        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel) { _ in
            completionHandler(false)
        }

        alert.addAction(okayAction)
        alert.addAction(cancelAction)

        controllerPresenter.present(alert, animated: true, from: self, completion: nil)
    }

    private func showGeneralAlert(
        title: String? = nil,
        message: String
    ) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert)

        let okayAction = UIAlertAction(title: "Okay", style: .default, handler: nil)

        alert.addAction(okayAction)

        controllerPresenter.present(alert, animated: true, from: self, completion: nil)
    }
}
