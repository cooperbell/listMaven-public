import UIKit
import Toast_Swift

class AdvancedSettingsViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var tableView: UITableView!

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Public properties

    var viewModel: AdvancedSettingsViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var alertController: MavenAlertControllerProtocol = MavenAlertController()

    // MARK: - Setup functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        setupNavItem()
        stylizeView()
        setupSubviews()
    }

    private func setupNavItem() {
        navigationItem.setLeftAlignedTitle(viewModel?.title ?? "")
        navigationItem.leftItemsSupplementBackButton = true
    }

    private func stylizeView() {
        setColorScheme()
    }

    private func setupSubviews() {
        setupTableView()
    }

    private func setColorScheme() {
        view.backgroundColor = colors.get(.backgroundPrimary)
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.alwaysBounceVertical = false
        tableView.showsVerticalScrollIndicator = false
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerCells([
            InlineTableViewHeaderCell.self,
            TitleButtonTableViewCell.self,
            LeftJustifiedTextTableViewCell.self])
    }

    // MARK: - Callbacks

    @IBAction func backButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
}

// MARK: - UITableViewDataSource

extension AdvancedSettingsViewController: UITableViewDataSource {
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        viewModel?.numberOfRowsInSection(section) ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        guard let rowType = viewModel?.getRowType(at: indexPath) else {
            return UITableViewCell()
        }

        switch rowType {
        case .header:
            let cell: InlineTableViewHeaderCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getInlineTableViewHeaderCellViewModel(at: indexPath)
            return cell
        case .deleteSavedAllItemsHistory, .deleteAllListData:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.delegate = viewModel
            cell.viewModel = viewModel?.getDataManagementTableViewCellModel(at: indexPath)
            return cell
        case .uploadLocalData:
            let cell: LeftJustifiedTextTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getLocalDataMergeCellViewModel()
            return cell
        case .clientId:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getClientIDTableViewCellViewModel()
            return cell
        }
    }
}

// MARK: - UITableViewDelegate

extension AdvancedSettingsViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.getHeightForRow(at: indexPath) ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        viewModel?.rowTapped(at: indexPath)
    }

    func tableView(
        _ tableView: UITableView,
        didHighlightRowAt indexPath: IndexPath
    ) {
        if let cell = tableView.cellForRow(at: indexPath) as? LeftJustifiedTextTableViewCell {
            cell.cellBackgroundView.backgroundColor = colors.get(.highlightedPrimary)
        }
    }

    func tableView(
        _ tableView: UITableView,
        didUnhighlightRowAt indexPath: IndexPath
    ) {
        if let cell = tableView.cellForRow(at: indexPath) as? LeftJustifiedTextTableViewCell {
            cell.cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
        }
    }
}

// MARK: - AdvancedSettingsViewModelViewControllerDelegate

extension AdvancedSettingsViewController: AdvancedSettingsViewModelViewControllerDelegate {
    func advancedSettingsViewModelReloadTableView(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol
    ) {
        tableView.reloadData()
    }

    func advancedSettingsViewModelDisplayAlert(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        withTitle title: String,
        withMessage message: String
    ) {
        alertController.showOkayAlert(from: self, title: title, message: message, completion: nil)
    }

    func advancedSettingsViewModelDisplayVerifyDeleteAlert(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        withTitle title: String,
        withMessage message: String?,
        completion: @escaping (Bool) -> Void
    ) {
        alertController.showConfirmCancelAlert(from: self, title: title, message: message) { completion($0) }
    }

    func advancedSettingsViewModelShowToast(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol,
        withMessage message: String
    ) {
        view.makeToast(message)
    }

    func advancedSettingsViewModelPopSelf(
        _ advancedSettingsViewModel: AdvancedSettingsViewModelProtocol
    ) {
        navigationController?.popViewController(animated: true)
    }
}
