import UIKit

class CategorySortStyleViewController: BaseUITableViewController {
    // MARK: - Public properties

    var viewModel: CategorySortStyleViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    let impactFeedbackGenerator: MavenImpactFeedbackGeneratorProtocol = MavenImpactFeedBackGenerator()

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Setup functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        setupNavItem()
//        screenTimeoutMinutes = 3
        stylizeView()
        setupSubviews()
    }

    private func setupNavItem() {
        navigationItem.largeTitleDisplayMode = .never
        navigationItem.setLeftAlignedTitle(
            viewModel?.title ?? "",
            subtitle: viewModel?.subtitle)
        if let dismissButtonStyle = viewModel?.dismissButtonStyle {
            switch dismissButtonStyle {
            case .backArrow:
                navigationItem.leftItemsSupplementBackButton = true
            case let .rightBarButton(title):
                let doneButton = UIBarButtonItem(
                    title: title,
                    target: self,
                    action: #selector(doneButtonTapped))
                navigationItem.rightBarButtonItems = [doneButton]
            }
        }
    }

    private func stylizeView() {
        view.backgroundColor = colors.get(.backgroundPrimary)
    }

    private func setupSubviews() {
        setupTableView()
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.dragInteractionEnabled = true
        tableView.dragDelegate = self
        tableView.alwaysBounceVertical = false
        tableView.separatorStyle = .none

        tableView.registerCells([
            TitleButtonTableViewCell.self,
            InlineTableViewHeaderCell.self,
            DraggableCategoryTableViewCell.self,
            CenterTitleTableViewCell.self
        ])
    }

    // MARK: - Callbacks

    @objc func doneButtonTapped(_ sender: Any) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }
}

// MARK: - UITableViewDataSource

extension CategorySortStyleViewController {
    override func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        viewModel?.dataSource.count ?? 0
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        guard let dataSource = self.viewModel?.dataSource else {
            return UITableViewCell()
        }

        let rowType = dataSource[indexPath.row]

        switch rowType {
        case let .sortStyle(cellViewModel):
            let cell: TitleButtonTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = cellViewModel
            return cell
        case let .inlineHeader(cellViewModel):
            let cell: InlineTableViewHeaderCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = cellViewModel
            return cell
        case let .category(cellViewModel):
            let cell: DraggableCategoryTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = cellViewModel
            return cell
        case let .centeredTitle(cellViewModel):
            let cell: CenterTitleTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = cellViewModel
            return cell
        }
    }
}

// MARK: - UITableViewDelegate

extension CategorySortStyleViewController {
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
        viewModel?.rowSelected(at: indexPath)
    }
}

// MARK: - UITableViewDragDropDelegate

extension CategorySortStyleViewController: UITableViewDragDelegate {
    func tableView(
        _ tableView: UITableView,
        itemsForBeginning session: UIDragSession,
        at indexPath: IndexPath
    ) -> [UIDragItem] {
        guard
            let viewModel = viewModel,
            viewModel.itemCanBeMoved(at: indexPath)
        else {
            return []
        }

        impactFeedbackGenerator.generate(style: .medium)
        return [UIDragItem(itemProvider: NSItemProvider())]
    }

    override func tableView(
        _ tableView: UITableView,
        canMoveRowAt indexPath: IndexPath
    ) -> Bool {
        viewModel?.itemCanBeMoved(at: indexPath) ?? false
    }

    override func tableView(
        _ tableView: UITableView,
        targetIndexPathForMoveFromRowAt sourceIndexPath: IndexPath,
        toProposedIndexPath proposedIndexPath: IndexPath
    ) -> IndexPath {
        let itemCanBeDropped = viewModel?.itemCanBeDropped(at: proposedIndexPath) ?? false
        return itemCanBeDropped ? proposedIndexPath : sourceIndexPath
    }

    override func tableView(
        _ tableView: UITableView,
        moveRowAt sourceIndexPath: IndexPath,
        to destIndexPath: IndexPath
    ) {
        viewModel?.itemRowMoved(from: sourceIndexPath, to: destIndexPath)
    }
}

// MARK: - CategorySortStyleViewModelViewControllerDelegate

extension CategorySortStyleViewController: CategorySortStyleViewModelViewControllerDelegate {
    func categorySortStyleViewModelUpdateTableView(
        _ categorySortStyleViewModel: CategorySortStyleViewModelProtocol
    ) {
        tableView.reloadData()
    }
}
