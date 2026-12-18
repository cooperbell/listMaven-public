import UIKit
import SnapKit

class ListViewController: BaseUITableViewController {
    // MARK: - Private properties

    private lazy var diffableDataSource = getDiffableDataSource()

    private var mavenSpinnerViewController: MavenSpinnerViewController? = {
        UIStoryboard.instantiateTypedVC()
    }()

    // MARK: - Public Properties

    var viewModel: ListViewModelProtocol?

    var mavenImage: MavenImageProtocol = MavenImage()

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var alertController: MavenAlertControllerProtocol = MavenAlertController()

    var impactFeedbackGenerator: MavenImpactFeedbackGeneratorProtocol = MavenImpactFeedBackGenerator()

    var animator: MavenAnimatorProtocol = MavenAnimator()

    var toaster: MavenToasterProtocol = MavenToaster()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Setup Functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        setupNavBar()
        stylizeView()
        setupSubviews()
    }

    private func setupNavBar() {
        title = viewModel?.listNameText ?? "List"
        let addButton = UIBarButtonItem(
            image: mavenImage.get(.plus),
            style: .plain,
            target: self,
            action: #selector(addButtonTapped))
        addButton.tintColor = colors.get(.labelPrimary)

        let optionsButton: UIBarButtonItem
        if #available(iOS 14.0, *) {
            optionsButton = UIBarButtonItem(
                image: mavenImage.get(.more),
                style: .plain,
                target: self,
                action: nil)
            optionsButton.menu = viewModel?.optionsButtonMenu
        } else {
            optionsButton = UIBarButtonItem(
                image: mavenImage.get(.more),
                style: .plain,
                target: self,
                action: #selector(optionsButtonTapped))
        }
        optionsButton.tintColor = colors.get(.labelPrimary)

        navigationItem.rightBarButtonItems = [optionsButton, addButton]
    }

    private func stylizeView() {
        view.backgroundColor = colors.get(.backgroundPrimary)
        let textAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: colors.get(.labelPrimary),
            .font: MavenFonts.latoBold.withSize(20) as Any
        ]
        let largeTextAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: colors.get(.labelPrimary),
            .font: MavenFonts.latoBold.withSize(32) as Any
        ]
        navigationController?.navigationBar.titleTextAttributes = textAttributes
        navigationController?.navigationBar.largeTitleTextAttributes = largeTextAttributes
    }

    private func setupSubviews() {
        setupTableView()
        updateDiffableDataSource(animate: false)
        toggleTableViewEmptyStateView()
    }

    private func setupTableView() {
        tableView.dataSource = diffableDataSource
        tableView.delegate = self
        tableView.dragInteractionEnabled = true
        tableView.dragDelegate = self
        tableView.dropDelegate = self
        tableView.separatorStyle = .none
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerHeaderFooter(ofType: ListTableViewSectionHeader.self)
        tableView.registerCell(ofType: ListItemTableViewCell.self)
    }

    // MARK: - Private functions

    private func refreshView(animateDifferences: Bool = true) {
        runAsyncTaskOnMainThread {
            self.toggleTableViewEmptyStateView()
        }
        self.updateDiffableDataSource(animate: animateDifferences)
    }

    private func toggleTableViewEmptyStateView() {
        if viewModel?.getDataSource().isEmpty ?? false {
            tableView.setBackgroundToEmptyState(
                titleText: viewModel?.emptyStateTitleText,
                imageName: viewModel?.emptyStateImageName)
            tableView.backgroundView?.alpha = 0
            let animations: () -> Void = {
                self.tableView.backgroundView?.alpha = 1
            }

            animator.animateOnUIView(
                withDuration: MavenConstants.animationDuration / 2,
                animations: animations)
        } else {
            tableView.removeBackground()
            let animations: () -> Void = {
                self.tableView.backgroundView?.alpha = 0
            }
            animator.animateOnUIView(
                withDuration: MavenConstants.animationDuration / 2,
                animations: animations)
        }
    }

    private func runAsyncTaskOnMainThread(task: @escaping () -> Void) {
        DispatchQueue.main.async {
            task()
        }
    }

    private func startSpinner() {
        presentSpinnerView()
    }

    private func stopSpinner(
        completion: @escaping () -> Void
    ) {
        mavenSpinnerViewController?.dismiss(delay: 0.6) {
            completion()
        }
    }

    // MARK: - Presentation functions

    private func presentListDetailsView(viewModel: TableViewActionButtonViewModelProtocol) {
        guard
            let vc: TableViewActionButtonViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        let nav = UINavigationController(rootViewController: vc)
        nav.interactivePopGestureRecognizer?.delegate = nil

        controllerPresenter.present(nav, animated: true, from: self, completion: nil)
    }

    private func presentItemView(viewModel: ItemViewModelProtocol) {
        guard
            let vc: ItemViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        vc.modalPresentationStyle = .overFullScreen
        controllerPresenter.present(vc, animated: false, from: self, completion: nil)
    }

    private func presentCategorySortStyleView(viewModel: CategorySortStyleViewModelProtocol) {
        let vc = CategorySortStyleViewController()
        vc.viewModel = viewModel
        let nav = UINavigationController(rootViewController: vc)
        controllerPresenter.present(nav, animated: true, from: self, completion: nil)
    }

    private func presentSpinnerView() {
        guard let vc = mavenSpinnerViewController else {
            return
        }

        vc.modalPresentationStyle = .overFullScreen
        controllerPresenter.present(vc, animated: false, from: self, completion: nil)
    }

    private func presentAddFromRecentItemsView(withViewModel viewModel: AddFromRecentItemsViewModelProtocol) {
        guard
            let vc: AddFromRecentItemsViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        vc.modalPresentationStyle = .overFullScreen
        controllerPresenter.present(vc, animated: false, from: self, completion: nil)
    }

    private func dismissView() {
        runAsyncTaskOnMainThread {
            self.navigationController?.popViewController(animated: true)
        }
    }

    // MARK: - Callbacks

    @objc func addButtonTapped(_ sender: Any) {
        viewModel?.addButtonTapped()
    }

    @objc func optionsButtonTapped(_ sender: Any) {
        viewModel?.optionsButtonTapped()
    }
}

// MARK: - CustomUITableViewDiffableDataSource

extension ListViewController {
    private func getDiffableDataSource() -> CustomUITableViewDiffableDataSource<ListViewSection, ListItem> {
        // swiftlint:disable:next line_length
        let dataSource: CustomUITableViewDiffableDataSource<ListViewSection, ListItem> = CustomUITableViewDiffableDataSource(tableView: tableView) { tableView, indexPath, _ in
            let cell: ListItemTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = self.viewModel?.getListItemViewModel(at: indexPath)

            return cell
        }

        // not sure why it's making me cast
        dataSource.delegate = viewModel as? CustomUITableViewDiffableDataSourceDelegate
        dataSource.defaultRowAnimation = .fade

        return dataSource
    }

    private func updateDiffableDataSource(animate: Bool = true) {
        guard let data = viewModel?.getDataSource() else {
            return
        }

        var snapshot = NSDiffableDataSourceSnapshot<ListViewSection, ListItem>()
        let sections = data.map { $0.sectionData }
        snapshot.appendSections(sections)
        data.forEach {
            snapshot.appendItems($0.rowData, toSection: $0.sectionData)
        }

        diffableDataSource.apply(snapshot, animatingDifferences: animate)
    }
}

// MARK: - UITableViewDelegate

extension ListViewController {
    override func tableView(
        _ tableView: UITableView,
        heightForHeaderInSection section: Int
    ) -> CGFloat {
        viewModel?.getHeightForHeaderInSection(section) ?? 0
    }

    override func tableView(
        _ tableView: UITableView,
        viewForHeaderInSection section: Int
    ) -> UIView? {
        guard
            viewModel?.showHeaderForSection(section) ?? false
        else {
            return nil
        }

        let header: ListTableViewSectionHeader? = tableView.dequeueTypedHeaderFooterView()
        header?.viewModel = viewModel?.getListTableViewSectionHeaderViewModel(for: section)
        return header
    }

    override func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.getRowHeight(at: indexPath) ?? 70
    }

    override func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        viewModel?.rowSelected(at: indexPath)
        tableView.deselectRow(at: indexPath, animated: true)
    }

    override func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: nil) { _, _, completion in
            self.viewModel?.rowSwipedDestructiveAction(at: indexPath) { removed in
                completion(removed)
            }
        }

        deleteAction.title = "Remove"

        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
        return configuration
    }
}

// MARK: - UITableViewDragDropDelegate

extension ListViewController: UITableViewDragDelegate, UITableViewDropDelegate {
    func tableView(
        _ tableView: UITableView,
        itemsForBeginning session: UIDragSession,
        at indexPath: IndexPath
    ) -> [UIDragItem] {
        impactFeedbackGenerator.generate(style: .medium)
        let dragItem = UIDragItem(itemProvider: NSItemProvider())
        return [dragItem]
    }

    func tableView(
        _ tableView: UITableView,
        dropSessionDidUpdate session: UIDropSession,
        withDestinationIndexPath destinationIndexPath: IndexPath?
    ) -> UITableViewDropProposal {
        if session.localDragSession != nil {
            return UITableViewDropProposal(
                operation: .move,
                intent: .insertAtDestinationIndexPath)
        }
        return UITableViewDropProposal(
            operation: .cancel,
            intent: .unspecified)
    }

    func tableView(
        _ tableView: UITableView,
        performDropWith coordinator: UITableViewDropCoordinator
    ) {
        var destinationIndexPath: IndexPath
        if let indexPath = coordinator.destinationIndexPath {
            destinationIndexPath = indexPath
        } else {
            let section = tableView.numberOfSections - 1
            let row = tableView.numberOfRows(inSection: section)
            destinationIndexPath = IndexPath(row: row, section: section)
        }
        if coordinator.proposal.operation == .move {
            self.reorderItems(
                coordinator: coordinator,
                destIndexPath: destinationIndexPath,
                tableView: tableView)
        }
    }

    private func reorderItems(
        coordinator: UITableViewDropCoordinator,
        destIndexPath: IndexPath,
        tableView: UITableView
    ) {
        let items = coordinator.items
        guard
            items.count == 1,
            let item = items.first,
            let sourceIndexPath = item.sourceIndexPath
        else {
            return
        }
        if sourceIndexPath == destIndexPath, let firstDragItem = items.first?.dragItem {
            coordinator.drop(firstDragItem, toRowAt: destIndexPath)
            return
        }
        viewModel?.itemRowMoved(from: sourceIndexPath, to: destIndexPath)
    }

    private func dismissAnyPresentedViews(
        completion: (() -> Void)?
    ) {
        guard let presentedViewController = presentedViewController else {
            completion?()
            return
        }

        presentedViewController.dismiss(animated: true) {
            completion?()
        }
    }
}

// MARK: - ListViewModelViewControllerDelegate

extension ListViewController: ListViewModelViewControllerDelegate {
    func listViewModelShouldRefreshView(
        _ listViewModel: ListViewModelProtocol,
        animate: Bool
    ) {
        refreshView(animateDifferences: animate)
    }

    func listViewModelPresentItemView(
        _ listViewModel: ListViewModelProtocol,
        withViewModel viewModel: ItemViewModelProtocol
    ) {
        presentItemView(viewModel: viewModel)
    }

    func listViewModel(
        _ listViewModel: ListViewModelProtocol,
        scrollToRowAt indexPath: IndexPath
    ) {
        runAsyncTaskOnMainThread {
            self.tableView.scrollToRow(at: indexPath, at: .top, animated: true)
        }
    }

    func listViewModelUpdateListName(
        _ listViewModel: ListViewModelProtocol
    ) {
        runAsyncTaskOnMainThread {
            if let title = self.viewModel?.listNameText {
                self.title = title
            }
        }
    }

    func listViewModelShouldDismissView(
        _ listViewModel: ListViewModelProtocol
    ) {
        dismissAnyPresentedViews {
            self.dismissView()
        }
    }

    func listViewModelShouldDismissAnyPresentedViews(
        _ listViewModel: ListViewModelProtocol,
        completion: (() -> Void)?
    ) {
        dismissAnyPresentedViews { completion?() }
    }

    func listViewModelShowConfirmCancelAlert(
        _ listViewModel: ListViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool) -> Void
    ) {
        alertController.showConfirmCancelAlert(from: self, title: title, message: message) {
            completion($0)
        }
    }

    func listViewModelShowOkAlert(
        _ listViewModel: ListViewModelProtocol,
        title: String,
        message: String?
    ) {
        alertController.showOkayAlert(from: self, title: title, message: message, completion: nil)
    }

    func listViewModelShowAddRecentItemsView(
        _ listViewModel: ListViewModelProtocol,
        viewModel: AddFromRecentItemsViewModelProtocol
    ) {
        presentAddFromRecentItemsView(withViewModel: viewModel)
    }

    func listViewModelShowActionSheet(
        _ listViewModel: ListViewModelProtocol,
        title: String?,
        actions: [UIAlertAction]
    ) {
        alertController.showActionSheet(from: self, title: title, actions: actions)
    }

    func listViewModelPresentListDetailsView(
        _ listViewModel: ListViewModelProtocol,
        viewModel: TableViewActionButtonViewModelProtocol
    ) {
        presentListDetailsView(viewModel: viewModel)
    }

    func listViewModelPresentCategorySortStyleView(
        _ listViewModel: ListViewModelProtocol,
        viewModel: CategorySortStyleViewModelProtocol
    ) {
        presentCategorySortStyleView(viewModel: viewModel)
    }

    func listViewModelToggleLoadingAnimation(
        _ listViewModel: ListViewModelProtocol,
        show: Bool,
        completion: (() -> Void)?
    ) {
        show ? startSpinner() : stopSpinner { completion?() }
    }

    func listViewModelPresentActivityView(
        _ listViewModel: ListViewModelProtocol,
        withItems items: [Any]
    ) {
        let activityVC = UIActivityViewController(
            activityItems: items,
            applicationActivities: nil)

        controllerPresenter.present(
            activityVC,
            animated: true,
            from: self,
            completion: nil)
    }

    func listViewModelShowTitleUndoToast(
        _ listViewModel: ListViewModelProtocol,
        message: String,
        completion: @escaping (Bool) -> Void
    ) {
        toaster.showToastWithUndo(
            message: message,
            onView: view) { completion($0) }
    }
}
