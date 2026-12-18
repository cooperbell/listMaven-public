import UIKit

class QuantityTypesViewController: BaseUIViewController {
    // MARK: - Init

    @IBOutlet weak var tableView: UITableView!

    // MARK: - Lifecycle Methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Private Properties

    private lazy var diffableDataSource = getDiffableDataSource()

    // MARK: - Public Properties

    var viewModel: QuantityTypesViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var alertController: MavenAlertControllerProtocol = MavenAlertController()

    var animator: MavenAnimatorProtocol = MavenAnimator()

    // MARK: - Setup Methods

    private func setup() {
        viewModel?.viewControllerDelegate = self
        setupNavItem()
        stylizeView()
        setupTableView()
        updateDiffableDataSource(animate: false)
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
                title: "Done",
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
        view.backgroundColor = colors.get(.backgroundPrimary)
    }

    private func setupTableView() {
        tableView.dataSource = diffableDataSource
        tableView.delegate = self
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerCells([
            InlineTableViewHeaderCell.self,
            QuantityValueTableViewCell.self,
            TitleCheckmarkTableViewCell.self
        ])
    }

    // MARK: - Private Methods

    private func refreshView() {
        updateDiffableDataSource()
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
}

extension QuantityTypesViewController {
    private func getDiffableDataSource() -> CustomUITableViewDiffableDataSource<QuantityTypesViewSectionType, QuantityTypesViewRowType> {
        // swiftlint:disable:next line_length
        let dataSource: CustomUITableViewDiffableDataSource<QuantityTypesViewSectionType, QuantityTypesViewRowType> = CustomUITableViewDiffableDataSource(tableView: tableView) { tableView, indexPath, _ in
            switch self.viewModel?.dataSource[indexPath.row] {
            case .header:
                let cell: InlineTableViewHeaderCell = tableView.dequeueTypedCell()
                cell.viewModel = self.viewModel?.getInlineTableViewHeaderCellViewModel(at: indexPath)

                return cell
            case .value:
                let cell: QuantityValueTableViewCell = tableView.dequeueTypedCell()
                cell.viewModel = self.viewModel?.getQuantityValueTableViewCellViewModel()

                return cell
            case .type:
                let cell: TitleCheckmarkTableViewCell = tableView.dequeueTypedCell(at: indexPath)
                cell.viewModel = self.viewModel?.getQuantityTypeTableViewCelViewModel(at: indexPath)

                return cell
            default:
                return UITableViewCell()
            }
        }

        dataSource.defaultRowAnimation = .fade
        dataSource.delegate = viewModel

        return dataSource
    }

    private func updateDiffableDataSource(
        animate: Bool = true
    ) {
        guard let data = viewModel?.dataSource else {
            return
        }

        var snapshot = NSDiffableDataSourceSnapshot<QuantityTypesViewSectionType, QuantityTypesViewRowType>()

        snapshot.appendSections([.lone])
        snapshot.appendItems(data, toSection: .lone)

        diffableDataSource.apply(snapshot, animatingDifferences: animate)
    }

    // MARK: - Callbacks

    @objc func addButtonTapped(_ sender: Any) {
        viewModel?.addButtonTapped()
    }

    @objc func doneButtonTapped(_ sender: Any) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }
}

// MARK: - UITableViewDelegate

extension QuantityTypesViewController: UITableViewDelegate {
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

// MARK: - QuantityTypesViewModelViewControllerDelegate

extension QuantityTypesViewController: QuantityTypesViewModelViewControllerDelegate {
    func quantityTypesViewModelPresentConfirmCancelAlert(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool?) -> Void
    ) {
        alertController.showConfirmCancelAlert(
            from: self,
            title: title,
            message: message) { completion($0) }
    }

    func quantityTypesViewModelRefreshDiffableDataSource(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    ) {
        refreshView()
    }

    func quantityTypesViewModelReloadTableView(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    ) {
        tableView.reloadData()
    }

    func quantityTypesViewModelPresentTextfieldAlert(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        title: String,
        message: String?,
        configurationHandler: @escaping (UITextField) -> Void,
        completion: @escaping (String?) -> Void
    ) {
        alertController.showTextfieldAlert(
            from: self,
            title: title,
            message: message,
            configurationHandler: configurationHandler) { completion($0) }
    }

    func quantityTypesViewModelPresentOkayAlert(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol,
        title: String,
        message: String?
    ) {
        alertController.showOkayAlert(
            from: self,
            title: title,
            message: message,
            completion: nil)
    }

    func quantityTypesViewModelPopSelf(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    ) {
        navigationController?.popViewController(animated: true)
    }

    func quantityTypesViewModelDismissView(
        _ quantityTypesViewModel: QuantityTypesViewModelProtocol
    ) {
        controllerPresenter.dismiss(animated: true, from: self)
    }
}

// MARK: - UITextFieldDelegate

extension QuantityTypesViewController: UITextFieldDelegate {
    func textField(
        _ textField: UITextField,
        shouldChangeCharactersIn range: NSRange,
        replacementString string: String
    ) -> Bool {
        guard let text = textField.text else {
            return true
        }

        return viewModel?.shouldReplaceTextInTextfield(
            text,
            range: range,
            replacementText: string) ?? true
    }
}
