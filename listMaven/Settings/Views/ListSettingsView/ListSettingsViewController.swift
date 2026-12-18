import UIKit

class ListSettingsViewController: BaseUITableViewController {
    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Public properties

    var viewModel: ListSettingsViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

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
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerCell(ofType: InlineTableViewHeaderCell.self)
        tableView.registerCell(ofType: TitleButtonTableViewCell.self)
    }

    // MARK: - Callbacks

    @IBAction func backButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
}

// MARK: - UITableViewDataSource

extension ListSettingsViewController {
    override func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        viewModel?.numberOfRowsInSection(section) ?? 0
    }

    override func tableView(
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
        case .itemSorting:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getItemSortingCellViewModel()
            return cell
        case .categorySorting:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getCategorySortingCellViewModel()
            return cell
        }
    }
}

// MARK: - UITableViewDelegate

extension ListSettingsViewController {
    override func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.getHeightForRow(at: indexPath) ?? 0
    }

    override func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        viewModel?.rowTapped(at: indexPath)
    }
}

// MARK: - ListSettingsViewModelViewControllerDelegate

extension ListSettingsViewController: ListSettingsViewModelViewControllerDelegate {
    func listSettingsViewModelRefreshTableView(
        _ listSettingsViewModel: ListSettingsViewModelProtocol
    ) {
        tableView.reloadData()
    }

    func listSettingsViewModelPopSelf(
        _ listSettingsViewModel: ListSettingsViewModelProtocol
    ) {
        navigationController?.popViewController(animated: true)
    }
}
