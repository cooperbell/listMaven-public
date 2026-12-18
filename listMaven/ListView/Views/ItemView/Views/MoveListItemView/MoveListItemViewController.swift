import UIKit

class MoveListItemViewController: UIViewController {
    // MARK: - IBOutlets

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var actionButton: MavenButton!

    // MARK: - Lifecycle Methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if #available(iOS 15.0, *), let sheet = navigationController?.sheetPresentationController {
            sheet.preferredCornerRadius = MavenConstants.cornerRadiusDefault
        }
    }

    // MARK: - Public Properties

    var viewModel: MoveListItemViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Setup Methods

    private func setup() {
        viewModel?.viewControllerDelegate = self
        view.backgroundColor = colors.get(.backgroundPrimary)
        setupNavItem()
        setupTableView()
        setupAddButton()
    }

    private func setupNavItem() {
        navigationItem.setLeftAlignedTitle(
            viewModel?.title ?? "",
            subtitle: viewModel?.subtitle)
        let doneButton = UIBarButtonItem(
            title: "Cancel",
            target: self,
            action: #selector(doneButtonTapped))
        navigationItem.rightBarButtonItem = doneButton
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorStyle = .none
        tableView.alwaysBounceVertical = false
        tableView.backgroundColor = .clear
        tableView.showsVerticalScrollIndicator = false
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerCell(ofType: TitleCheckmarkTableViewCell.self)
    }

    private func setupAddButton() {
        actionButton.setTitle(viewModel?.actionButtonTitle, for: .normal)
        stylizeActionButton()
        setEnabledStateOfActionButton()
    }

    private func stylizeActionButton() {
        actionButton.setTitleFont(.latoSemiBold, size: 16)
        actionButton.setTitleColor(.white, for: .normal)
        actionButton.setTitleColor(.textViewPlaceholder, for: .disabled)
        actionButton.setBackgroundColor(.green, for: .normal)
        actionButton.setBackgroundColor(.disabled, for: .disabled)
        actionButton.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        actionButton.applyShadowProperties(for: .actionButton, theme: theme.theme)
        actionButton.attachDefaultHighlightChangeAnimation(
            highlightShape: .fill,
            highlightColor: .mavenGreenHighlighted,
            defaultColor: .mavenGreen)
    }

    private func setEnabledStateOfActionButton() {
        actionButton.isEnabled = viewModel?.actionButtonEnabled ?? true
    }

    // MARK: - Callbacks

    @objc func doneButtonTapped(_ sender: Any) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }

    @IBAction func actionButtonTapped(_ sender: Any) {
        viewModel?.actionButtonTapped()
    }
}

// MARK: - UITableViewDataSource

extension MoveListItemViewController: UITableViewDataSource {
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
        let cell: TitleCheckmarkTableViewCell = tableView.dequeueTypedCell()
        cell.viewModel = viewModel?.getMoveListItemViewTableViewCellViewModel(at: indexPath)
        return cell
    }
}

// MARK: - UITableViewDelegate

extension MoveListItemViewController: UITableViewDelegate {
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
    }
}

// MARK: - MoveListItemViewModelViewControllerDelegate

extension MoveListItemViewController: MoveListItemViewModelViewControllerDelegate {
    func moveListItemViewModelReloadTableView(
        _ moveListItemViewModel: MoveListItemViewModelProtocol
    ) {
        tableView.reloadData()
        setEnabledStateOfActionButton()
    }

    func moveListItemViewModelDismissSelf(
        _ moveListItemViewModel: MoveListItemViewModelProtocol,
        completion: (() -> Void)?
    ) {
        controllerPresenter.dismiss(animated: true, from: self) {
            completion?()
        }
    }
}
