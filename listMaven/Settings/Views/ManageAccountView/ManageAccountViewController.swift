import UIKit

class ManageAccountViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var environmentLabel: UILabel!

    // MARK: - Lifecycle Methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    var viewModel: ManageAccountViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var mavenAlertController: MavenAlertControllerProtocol = MavenAlertController()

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
        environmentLabel.text = viewModel?.environmentText
        setupTableView()
    }

    private func setColorScheme() {
        view.backgroundColor = colors.get(.backgroundPrimary)
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.alwaysBounceVertical = false
        tableView.showsVerticalScrollIndicator = false
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerCells([
            ProfileOverviewTableViewCell.self,
            TitleButtonTableViewCell.self
        ])
    }

    // MARK: - Private Methods

    private func presentBottomCardModalView(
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

    @IBAction func closeButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
}

// MARK: - UITableViewDataSource

extension ManageAccountViewController: UITableViewDataSource {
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
        case .profileOverview:
            let cell: ProfileOverviewTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getProfileOverviewCellViewModel()
            return cell
        case .logout:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getLogoutViewModel()
            return cell
        case .updateUserName:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getUpdateUserNameCellViewModel()
            return cell
        case .removeAccount:
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getRemoveAccountCellViewModel()
            return cell
        }
    }
}

// MARK: - UITableViewDelegate

extension ManageAccountViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        estimatedHeightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.getHeightForRow(at: indexPath) ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        viewModel?.rowTapped(at: indexPath)
    }
}

// MARK: - ManageAccountViewModelViewControllerDelegate

extension ManageAccountViewController: ManageAccountViewModelViewControllerDelegate {
    func manageAccountViewModelReloadTableView(
        _ manageAccountViewModel: ManageAccountViewModelProtocol
    ) {
        tableView.reloadData()
    }

    func manageAccountViewModelShowTextfieldAlert(
        _ manageAccountViewModel: ManageAccountViewModelProtocol,
        title: String,
        message: String?,
        defaultText: String?,
        completion: @escaping (String?) -> Void
    ) {
        mavenAlertController.showTextfieldAlert(
            from: self,
            title: title,
            message: message,
            defaultText: defaultText) { completion($0) }
    }

    func manageAccountViewModelPresentBottomCardModalView(
        _ manageAccountViewModel: ManageAccountViewModelProtocol,
        withViewModel viewModel: BottomCardModalViewModelProtocol
    ) {
        presentBottomCardModalView(withViewModel: viewModel)
    }

    func manageAccountViewModelPopSelf(
        _ manageAccountViewModel: ManageAccountViewModelProtocol
    ) {
        navigationController?.popViewController(animated: true)
    }
}
