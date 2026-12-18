import UIKit
import NotificationBannerSwift
import SnapKit

class AllListsViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var tableView: UITableView!

    // MARK: - Private Properties

    private lazy var diffableDataSource = createDiffableDataSource()

    private lazy var emptyStateView: UIView? = {
        Bundle.main.loadNibNamed(
            "AllListsEmptyStateView",
            owner: self,
            options: nil)?.first as? UIView
    }()

    // MARK: - Public Properties

    var viewModel: AllListsViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    let impactFeedbackGenerator: MavenImpactFeedbackGeneratorProtocol = MavenImpactFeedBackGenerator()

    var animator: MavenAnimatorProtocol = MavenAnimator()

    lazy var toaster: MavenToasterProtocol = MavenToaster()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateDiffableDataSourceTableView(animate: false)
        setNeedsStatusBarAppearanceUpdate()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        viewModel?.viewDidAppear()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        toaster.dismissActiveToasts(onView: view)
    }

    // MARK: - Setup functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        timeoutDelegate = self
        setupNavItem()
        stylizeView()
        setupSubviews()
        updateDiffableDataSourceTableView(animate: false)
        toggleTableViewEmptyStateView()

        overrideTimeoutReachedBlock = { self.refreshView() }
    }

    private func setupNavItem() {
        navigationItem.largeTitleDisplayMode = .never

        let titleLabel = UILabel()
        titleLabel.attributedText = StringUtils.createImageTitleAttrText(
            image: mavenImage.get(.logo),
            imageSideLength: 38,
            title: "listMaven",
            font: MavenFonts.latoBold.withSize(22))
        let fullAttrString = NSMutableAttributedString(string: "")
        let imageAttrStr = createImageAttrStr(image: UIImage(named: "logo"), imageSideLength: 40, font: MavenFonts.latoBlack.withSize(24))
        let titleAttrPrefixStr = StringUtils.createTitleAttrStr(title: "list", textColor: colors.get(.labelPrimary), font: MavenFonts.latoBlack.withSize(24))
        let titleAttrSuffixStr = StringUtils.createTitleAttrStr(title: "maven", textColor: colors.get(.labelPrimary), font: MavenFonts.latoMedium.withSize(24))

        fullAttrString.append(imageAttrStr)
        fullAttrString.append(titleAttrPrefixStr)
        fullAttrString.append(titleAttrSuffixStr)

        titleLabel.attributedText = fullAttrString
        let titleBarButton = UIBarButtonItem(customView: titleLabel)

        let addButton = UIBarButtonItem(
            image: mavenImage.get(.plus),
            style: .plain,
            target: self,
            action: #selector(addButtonTapped))
        addButton.tintColor = colors.get(.labelPrimary)

        let settingsButton = UIBarButtonItem(
            image: mavenImage.get(.gear),
            style: .plain,
            target: self,
            action: #selector(optionsButtonTapped))
        settingsButton.tintColor = colors.get(.labelPrimary)

        navigationItem.leftBarButtonItem = titleBarButton
        navigationItem.rightBarButtonItems = [settingsButton, addButton]
    }

    private func createImageAttrStr(
        image: UIImage?,
        imageSideLength: CGFloat,
        font: UIFont?
    ) -> NSAttributedString {
        let proposedY = ((font?.capHeight ?? 0) - imageSideLength).rounded() / 2
        let image1Attachment = NSTextAttachment()
        image1Attachment.image = image
        image1Attachment.bounds = CGRect(
            x: 0,
            y: proposedY + 7.5,
            width: imageSideLength,
            height: imageSideLength)

        return NSAttributedString(attachment: image1Attachment)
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
        tableView.dataSource = diffableDataSource
        tableView.delegate = self
        tableView.dragInteractionEnabled = true
        tableView.dragDelegate = self
        tableView.dropDelegate = self
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false

        tableView.registerCell(ofType: LeftJustifiedTextTableViewCell.self)
        tableView.registerCell(ofType: AllListsTableViewCell.self)
    }

    // MARK: - Private functions

    private func refreshView(
        animate: Bool = true,
        completion: (() -> Void)? = nil
    ) {
        runAsyncTaskOnMainThread {
            self.updateDiffableDataSourceTableView(animate: animate)
            self.toggleTableViewEmptyStateView()
            completion?()
        }
    }

    private func runAsyncTaskOnMainThread(task: @escaping () -> Void) {
        DispatchQueue.main.async {
            task()
        }
    }

    // MARK: - Navigation functions

    private func navigateToListView(
        indexPath: IndexPath,
        completion: (() -> Void)? = nil
    ) {
        let vc = ListViewController()
        vc.viewModel = viewModel?.getListViewModel(at: indexPath)
        let backItem = UIBarButtonItem()
        backItem.title = nil
        backItem.tintColor = colors.get(.labelPrimary)
        navigationItem.backBarButtonItem = backItem

        runAsyncTaskOnMainThread {
            self.navigationController?.pushViewController(vc, animated: true)
            completion?()
        }
    }

    // MARK: - Presentation Functions

    private func presentTableViewActionButtonView(viewModel: TableViewActionButtonViewModelProtocol?) {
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

    private func presentSettingsView(viewModel: SettingsViewModelProtocol) {
        let vc = SettingsViewController()
        vc.viewModel = viewModel
        let nav = UINavigationController(rootViewController: vc)
        nav.interactivePopGestureRecognizer?.delegate = nil

        controllerPresenter.present(nav, animated: true, from: self, completion: nil)
    }

    private func presentModalView(viewModel: BottomCardModalViewModelProtocol) {
        guard
            let vc: BottomCardModalViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.modalPresentationStyle = .overFullScreen
        vc.viewModel = viewModel
        controllerPresenter.present(vc, animated: true, from: self, completion: nil)
    }

    private func presentOverviewView() {
        guard
            let vc: TableViewActionButtonViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = OverviewViewModel()
        let nav = UINavigationController(rootViewController: vc)
        nav.interactivePopGestureRecognizer?.delegate = nil

        controllerPresenter.present(nav, animated: true, from: self, completion: nil)
    }

    private func toggleTableViewEmptyStateView() {
        var finalAlpha: CGFloat

        if viewModel?.dataSource.isEmpty ?? false {
            tableView.backgroundView = emptyStateView
            tableView.backgroundView?.alpha = 0
            finalAlpha = 1
        } else {
            tableView.backgroundView = nil
            finalAlpha = 0
        }

        let duration = MavenConstants.animationDuration / 2
        animator.animateOnUIView(withDuration: duration) {
            self.tableView.backgroundView?.alpha = finalAlpha
        }
    }

    // MARK: - Callbacks

    @IBAction func addButtonTapped(_ sender: Any) {
        let createNewListViewModel = viewModel?.getCreateNewListViewModel()
        presentTableViewActionButtonView(viewModel: createNewListViewModel)
    }

    @IBAction func optionsButtonTapped(_ sender: Any) {
        viewModel?.optionsButtonTapped()
    }
}

// MARK: - CustomUITableViewDiffableDataSource

extension AllListsViewController {
    private func createDiffableDataSource() -> CustomUITableViewDiffableDataSource<AllListsSectionType, AllListsRowType> {
        // swiftlint:disable:next line_length
        let dataSource: CustomUITableViewDiffableDataSource<AllListsSectionType, AllListsRowType> = CustomUITableViewDiffableDataSource(tableView: tableView) { tableView, indexPath, _ in
            let cell: AllListsTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = self.viewModel?.getAllListsTableViewCellViewModel(at: indexPath)

            return cell
        }

        dataSource.defaultRowAnimation = .fade
        dataSource.delegate = viewModel

        return dataSource
    }

    private func updateDiffableDataSourceTableView(animate: Bool = true) {
        var snapshot = NSDiffableDataSourceSnapshot<AllListsSectionType, AllListsRowType>()
        snapshot.appendSections([AllListsSectionType.lists])
        snapshot.appendItems(viewModel?.dataSource ?? [], toSection: .lists)

        diffableDataSource.apply(snapshot, animatingDifferences: animate)
    }
}

// MARK: - UITableViewDelegate

extension AllListsViewController: UITableViewDelegate {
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
        guard
            let cell = tableView.cellForRow(at: indexPath) as? AllListsTableViewCell
        else {
            return
        }

        cell.setupCellForSelectedState {
            self.navigateToListView(indexPath: indexPath)
        }
    }

    func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        let backgroundColor = colors.get(.backgroundPrimary)
        let deleteAction = UIContextualAction(style: .destructive, title: nil) { _, _, completion in
            self.viewModel?.removeTrailingSwipeActionTapped(at: indexPath) { bool in
                completion(bool)
            }
        }

        deleteAction.image = mavenImage.get(.trash)
        deleteAction.backgroundColor = backgroundColor

        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])

        return configuration
    }
}

// MARK: - UITableViewDragDropDelegate

extension AllListsViewController: UITableViewDragDelegate, UITableViewDropDelegate {
    func tableView(
        _ tableView: UITableView,
        itemsForBeginning session: UIDragSession,
        at indexPath: IndexPath
    ) -> [UIDragItem] {
        guard
            let viewModel = viewModel,
            viewModel.itemCanBeMoved(indexPath: indexPath),
            let cell = tableView.cellForRow(at: indexPath) as? AllListsTableViewCell
        else {
            return []
        }

        impactFeedbackGenerator.generate(style: .medium)
        let dragItem = UIDragItem(itemProvider: NSItemProvider())
        dragItem.previewProvider = {
            cell.clipsToBounds = true
            cell.layer.cornerRadius = 25
            return UIDragPreview(view: cell)
        }
        return [dragItem]
    }

    func tableView(
        _ tableView: UITableView,
        dropSessionDidUpdate session: UIDropSession,
        withDestinationIndexPath destinationIndexPath: IndexPath?
    ) -> UITableViewDropProposal {
        guard
            destinationIndexPath?.row != 0,
            session.localDragSession != nil
        else {
            return UITableViewDropProposal(
                operation: .forbidden,
                intent: .unspecified)
        }

        return UITableViewDropProposal(
            operation: .move,
            intent: .insertAtDestinationIndexPath)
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
            let viewModel = viewModel,
            items.count == 1,
            let item = items.first,
            let srcIndexPath = item.sourceIndexPath
        else {
            return
        }

        if srcIndexPath == destIndexPath, let firstDragItem = items.first?.dragItem {
            coordinator.drop(firstDragItem, toRowAt: destIndexPath)
            return
        }

        guard
            let sourceItemId = diffableDataSource.itemIdentifier(for: srcIndexPath),
            let destItemId = diffableDataSource.itemIdentifier(for: destIndexPath),
            let firstDragItem = items.first?.dragItem
        else {
            return
        }

        viewModel.itemMoved(from: srcIndexPath, to: destIndexPath)
        var snapshot = diffableDataSource.snapshot()

        if srcIndexPath < destIndexPath {
            snapshot.moveItem(sourceItemId, afterItem: destItemId)
        } else {
            snapshot.moveItem(sourceItemId, beforeItem: destItemId)
        }

        diffableDataSource.apply(snapshot, animatingDifferences: true)
        coordinator.drop(firstDragItem, toRowAt: destIndexPath)
    }
}

// MARK: - AllListsViewModelDelegate

extension AllListsViewController: AllListsViewModelViewControllerDelegate {
    func allListsViewModelRefreshView(
        _ allListsViewModel: AllListsViewModel,
        completion: (() -> Void)?
    ) {
        refreshView {
            completion?()
        }
    }

    func allListsViewModelShowVerifyDeleteAlert(
        _ allListsViewModel: AllListsViewModel,
        title: String,
        message: String,
        completion: @escaping (Bool) -> Void
    ) {
        showVerifyDeleteAlert(title: title, message: message) {
            completion($0)
        }
    }

    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        scrollToListAt indexPath: IndexPath
    ) {
        if let cell = tableView.cellForRow(at: indexPath) as? AllListsTableViewCell {
            tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
            cell.animateIn()
        }
    }

    func allListsViewModelShowErrorAlert(
        _ allListsViewModel: AllListsViewModel,
        message: String
    ) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.toaster.showToast(
                message: message,
                context: .error,
                onView: self.view) { _ in }
        }
    }

    func allListsViewModelShowInfoAlert(
        _ allListsViewModel: AllListsViewModel,
        message: String,
        onTap tapped: (() -> Void)?
    ) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.toaster.showToast(
                message: message,
                context: .normal,
                onView: self.view) { didTap in
                if didTap {
                    tapped?()
                }
            }
        }
    }

    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        navigateToListAt indexPath: IndexPath
    ) {
        navigateToListView(indexPath: indexPath)
    }

    func allListsViewModelPresentTableViewActionButtonView(
        _ allListsViewModel: AllListsViewModel,
        withViewModel viewModel: TableViewActionButtonViewModelProtocol
    ) {
        presentTableViewActionButtonView(viewModel: viewModel)
    }

    func allListsViewModelUpdateColorScheme(
        _ allListsViewModel: AllListsViewModel
    ) {
        setColorScheme()
        tableView.reloadData()
    }

    func allListsViewModelDismissAnyPresentedViews(
        _ allListsViewModel: AllListsViewModel
    ) {
        navigationController?.popViewController(animated: false)
    }

    func allListsViewModelPresentModalView(
        _ allListsViewModel: AllListsViewModel,
        withViewModel viewModel: BottomCardModalViewModelProtocol
    ) {
        presentModalView(viewModel: viewModel)
    }

    func allListsViewModelPresentSettingsView(
        _ allListsViewModel: AllListsViewModel,
        withViewModel viewModel: SettingsViewModelProtocol
    ) {
        presentSettingsView(viewModel: viewModel)
    }
}

// MARK: - Alerts

extension AllListsViewController {
    private func showVerifyDeleteAlert(
        title: String = "Are you sure?",
        message: String = "This action cannot be undone.",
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

    private func showCustomErrorAlert(
        title: String = "Error",
        message: String
    ) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert)

        let okayAction = UIAlertAction(title: "Yes", style: .default, handler: nil)

        alert.addAction(okayAction)

        controllerPresenter.present(alert, animated: true, from: self, completion: nil)
    }
}

// MARK: - BaseUIViewControllerDelegate

extension AllListsViewController: BaseUIViewControllerDelegate {
    func baseUIViewControllerTimeoutReached(
        _ baseUIViewController: BaseUIViewController
    ) {
        dismissAllPresentedViews()
    }
}
