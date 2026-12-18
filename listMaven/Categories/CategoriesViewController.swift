import UIKit

class CategoriesViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var tableView: UITableView!

    // MARK: - Private Properties

    private lazy var diffableDataSource = getDiffableDataSource()

    // MARK: - Public properties

    var viewModel: CategoriesViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var alertController: MavenAlertControllerProtocol = MavenAlertController()

    var animator: MavenAnimatorProtocol = MavenAnimator()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Setup functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        diffableDataSource.defaultRowAnimation = .fade
        setupNavItem()
        stylizeView()
        setupSubviews()

        updateDiffableDataSource(with: viewModel?.dataSource, animate: false)
        toggleTableViewEmptyStateView()
    }

    private func setupNavItem() {
        navigationItem.setLeftAlignedTitle(
            viewModel?.title ?? "",
            subtitle: viewModel?.subtitle)
        navigationItem.leftItemsSupplementBackButton = true
        var rightBarButtonItems: [UIBarButtonItem] = []
        if let showDoneButton = viewModel?.showDoneButton, showDoneButton {
            let doneButton = UIBarButtonItem(
                title: "Close",
                target: self,
                action: #selector(doneButtonTapped))
            rightBarButtonItems.append(doneButton)
        }

        if let showAddButton = viewModel?.showAddButton, showAddButton {
            let addButton = UIBarButtonItem(
                image: mavenImage.get(.plus),
                style: .plain,
                target: self,
                action: #selector(addButtonTapped))
            addButton.tintColor = colors.get(.labelPrimary)
            rightBarButtonItems.append(addButton)
        }

        navigationItem.rightBarButtonItems = rightBarButtonItems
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
        tableView.dataSource = diffableDataSource
        tableView.delegate = self
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerCell(ofType: TitleCheckmarkTableViewCell.self)
    }

    // MARK: - Private Methods

    private func refreshView() {
        updateDiffableDataSource(with: viewModel?.dataSource)
        toggleTableViewEmptyStateView()
    }

    private func toggleTableViewEmptyStateView() {
        if viewModel?.dataSource.isEmpty ?? false {
            tableView.setBackgroundToEmptyState(
                titleText: viewModel?.emptyStateTitleText,
                imageName: viewModel?.emptyStateImageName)
            tableView.backgroundView?.alpha = 0
            tableView.isScrollEnabled = false
            let animations: () -> Void = {
                self.tableView.backgroundView?.alpha = 1
            }

            animator.animateOnUIView(
                withDuration: MavenConstants.animationDuration / 2,
                animations: animations)
        } else {
            tableView.removeBackground()
            tableView.isScrollEnabled = true
            let animations: () -> Void = {
                self.tableView.backgroundView?.alpha = 0
            }
            animator.animateOnUIView(
                withDuration: MavenConstants.animationDuration / 2,
                animations: animations)
        }
    }

    // MARK: - Presentation Methods

    private func presentAddNewCategoryView(viewModel: AddNewCategoryViewModelProtocol? = nil) {
        guard
            let vc: AddNewCategoryViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        vc.modalPresentationStyle = .overCurrentContext
        controllerPresenter.present(vc, animated: false, from: self, completion: nil)
    }

    // MARK: - Callbacks

    @objc func doneButtonTapped(_ sender: Any) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }

    @objc func addButtonTapped(_ sender: Any) {
        viewModel?.addButtonTapped()
    }
}

// MARK: - CustomUITableViewDiffableDataSource

extension CategoriesViewController {
    private func getDiffableDataSource() -> CustomUITableViewDiffableDataSource<CategoriesViewTableViewSection, Category> {
        // swiftlint:disable:next line_length
        let dataSource: CustomUITableViewDiffableDataSource<CategoriesViewTableViewSection, Category> = CustomUITableViewDiffableDataSource(tableView: tableView) { tableView, indexPath, _ in
            let cell: TitleCheckmarkTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            let cellViewModel = self.viewModel?.getCategoryViewTableViewCellViewModel(at: indexPath)
            cell.viewModel = cellViewModel

            return cell
        }

        dataSource.delegate = viewModel

        return dataSource
    }

    private func updateDiffableDataSource(
        with data: [Category]?,
        animate: Bool = true
    ) {
        guard let data = data else {
            return
        }

        var snapshot = NSDiffableDataSourceSnapshot<CategoriesViewTableViewSection, Category>()

        snapshot.appendSections([.categories])
        snapshot.appendItems(data, toSection: .categories)

        diffableDataSource.apply(snapshot, animatingDifferences: animate)
    }
}

// MARK: - UITableViewDelegate

extension CategoriesViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.heightForRow(at: indexPath) ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        viewModel?.rowSelected(at: indexPath)
        tableView.deselectRow(at: indexPath, animated: true)
    }

    func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Remove") { _, _, completion in
            self.viewModel?.removeTrailingSwipeActionTapped(at: indexPath) { bool in
                completion(bool)
            }
        }

        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])

        return configuration
    }
}

// MARK: - CategoriesViewModelViewControllerDelegate

extension CategoriesViewController: CategoriesViewModelViewControllerDelegate {
    func categoriesViewModelUpdateTableViewDataSource(
        _ categoriesViewModel: CategoriesViewModelProtocol
    ) {
        refreshView()
    }

    func categoriesViewModel(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        scrollToRowAt row: Int
    ) {
        let indexPath = IndexPath(row: row, section: 0)
        guard tableView.indexPathExists(indexPath: indexPath) else {
            return
        }

        tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
    }

    func categoriesViewModelReloadTableView(
        _ categoriesViewModel: CategoriesViewModelProtocol
    ) {
        tableView.reloadData()
    }

    func categoriesViewModelPresentNewCategoryView(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        withViewModel viewModel: AddNewCategoryViewModelProtocol
    ) {
        presentAddNewCategoryView(viewModel: viewModel)
    }

    func categoriesViewModelPresentConfirmCancelAlert(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool?) -> Void
    ) {
        alertController.showConfirmCancelAlert(
            from: self,
            title: title,
            message: message
        ) {
            completion($0)
        }
    }

    func categoriesViewModelPresentOkayAlert(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        title: String,
        message: String?
    ) {
        alertController.showOkayAlert(from: self, title: title, message: message, completion: nil)
    }

    func categoriesViewModelPopSelf(
        _ categoriesViewModel: CategoriesViewModelProtocol
    ) {
        navigationController?.popViewController(animated: true)
    }

    func categoriesViewModelDismissSelf(
        _ categoriesViewModel: CategoriesViewModelProtocol
    ) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }
}
