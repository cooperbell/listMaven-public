import UIKit

class TableViewActionButtonViewController: BaseUIViewController {
    // MARK: - IBOutlets

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var actionButton: MavenButton!

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        viewModel?.viewDidAppear()
    }

    // MARK: - Public Properties

    var viewModel: TableViewActionButtonViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var alertController: MavenAlertControllerProtocol = MavenAlertController()

    // MARK: - Setup Methods

    private func setup() {
        viewModel?.viewControllerDelegate = self
        setupNavItem()
        stylizeView()
        setupSubviews()
    }

    private func setupNavItem() {
        if viewModel?.hideNavBar ?? false {
            self.navigationController?.isNavigationBarHidden = true
            return
        }

        navigationItem.setLeftAlignedTitle(viewModel?.title ?? "")
        let doneButton = UIBarButtonItem(
            title: viewModel?.dismissButtonTitle ?? "Close",
            target: self,
            action: #selector(doneButtonTapped))
        navigationItem.rightBarButtonItem = doneButton
    }

    private func stylizeView() {
        view.backgroundColor = colors.get(.backgroundPrimary)
    }

    private func setupSubviews() {
        setupTableView()
        setupActionButton()
        setupViewTapRecognizer()
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.alwaysBounceVertical = false
        tableView.backgroundColor = .clear
        tableView.showsVerticalScrollIndicator = false
        tableView.separatorStyle = .none
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        if let cellTypes = viewModel?.cellTypes {
            tableView.registerCells(cellTypes)
        }
    }

    private func setupActionButton() {
        guard
            let hideButton = viewModel?.hideButton,
            !hideButton
        else {
            actionButton.isHidden = true
            return
        }

        actionButton.isHidden = false
        stylizeActionButton()
        let title = viewModel?.buttonTitle
        actionButton.setTitle(title, for: .normal)
        actionButton.isEnabled = viewModel?.buttonInitialEnabledState ?? true
    }

    private func setupViewTapRecognizer() {
        let tapRecognizer = UITapGestureRecognizer(
            target: self,
            action: #selector(viewTapped))

        tapRecognizer.cancelsTouchesInView = false
        view.addGestureRecognizer(tapRecognizer)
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

    private func presentCategorySortStyleView(viewModel: CategorySortStyleViewModelProtocol) {
        let vc = CategorySortStyleViewController()
        vc.viewModel = viewModel
        let backItem = UIBarButtonItem()
        backItem.title = nil
        backItem.tintColor = colors.get(.labelPrimary)
        navigationItem.backBarButtonItem = backItem

        self.navigationController?.pushViewController(vc, animated: true)
    }

    // MARK: - Callbacks

    @IBAction func actionButtonTapped(_ sender: Any) {
        viewModel?.actionButtonTapped()
    }

    @objc func viewTapped(_ gestureRecognizer: UITapGestureRecognizer ) {
        view.endEditing(true)
    }

    @objc func doneButtonTapped(_ sender: Any) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }
}

// MARK: - UITableViewDataSource

extension TableViewActionButtonViewController: UITableViewDataSource {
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
        viewModel?.getCell(at: indexPath, tableView: tableView) ?? UITableViewCell()
    }
}

// MARK: - UITableViewDelegate

extension TableViewActionButtonViewController: UITableViewDelegate {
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
}

// MARK: - TableViewActionButtonViewModelViewControllerDelegate

extension TableViewActionButtonViewController: TableViewActionButtonViewModelViewControllerDelegate {
    func tableViewActionButtonViewModelPresentBottomCardModalView(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        withViewModel viewModel: BottomCardModalViewModelProtocol
    ) {
        presentBottomCardModalView(withViewModel: viewModel)
    }

    func tableViewActionButtonViewModelPresentCategorySortStyleView(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        viewModel: CategorySortStyleViewModelProtocol
    ) {
        presentCategorySortStyleView(viewModel: viewModel)
    }

    func tableViewActionButtonViewModelPresentOkAlert(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        title: String,
        message: String?
    ) {
        alertController.showOkayAlert(
            from: self,
            title: title,
            message: message,
            completion: nil)
    }

    func tableViewActionButtonViewModelPresentConfirmCancelAlert(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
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

    func tableViewActionButtonViewModelPresentTextfieldAlert(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        title: String,
        message: String?,
        defaultText: String?,
        completion: @escaping (String?) -> Void
    ) {
        alertController.showTextfieldAlert(
            from: self,
            title: title,
            message: message,
            defaultText: defaultText
        ) {
            completion($0)
        }
    }

    func tableViewActionButtonViewModelUpdateTableView(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol
    ) {
        tableView.reloadData()
    }

    func tableViewActionButtonViewModelUpdateTitle(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol
    ) {
        navigationItem.setLeftAlignedTitle(viewModel?.title ?? "")
    }

    func tableViewActionButtonViewModel(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        toggleActionButtonEnabled enable: Bool
    ) {
        if actionButton.isEnabled != enable {
            actionButton.isEnabled = enable
        }
    }

    func tableViewActionButtonViewModel(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol,
        toggleCellFirstResponder becomeFirstResponder: Bool,
        at indexPath: IndexPath
    ) {
        guard
            let cell = tableView.cellForRow(at: indexPath) as? TextfieldTableViewCell
        else {
            return
        }

        _ = becomeFirstResponder ?
            cell.textField.becomeFirstResponder() :
            cell.textField.resignFirstResponder()
    }

    func tableViewActionButtonViewModelDismissSelf(
        _ tableViewActionButtonViewModel: TableViewActionButtonViewModelProtocol
    ) {
        controllerPresenter.dismiss(animated: true, from: self, completion: nil)
    }
}
