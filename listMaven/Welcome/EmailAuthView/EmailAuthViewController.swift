import UIKit

class EmailAuthViewController: UIViewController {
    // MARK: - Outlets

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var closeButton: MavenButton!

    // MARK: - Private Properties

    private var mavenSpinnerViewController: MavenSpinnerViewController? = {
        UIStoryboard.instantiateTypedVC()
    }()

    // MARK: - Public Properties

    var viewModel: EmailAuthViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Lifecycle Methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Setup methods

    private func setup() {
        viewModel?.viewControllerDelegate = self
        stylizeView()
        setupSubviews()
        setupViewTapGestureRecognizer()
    }

    private func stylizeView() {
        view.backgroundColor = colors.get(.backgroundPrimary)
    }

    private func setupSubviews() {
        setupTableView()
    }

    private func setupViewTapGestureRecognizer() {
        let tap = UITapGestureRecognizer(
            target: self,
            action: #selector(viewTapped(_:)))

        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.alwaysBounceVertical = false
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear

        tableView.registerCell(ofType: CustomImageTableViewCell.self)
        tableView.registerCell(ofType: CredentialFieldTableViewCell.self)
        tableView.registerCell(ofType: CenterTitleTableViewCell.self)
        tableView.registerCell(ofType: ActionButtonTableViewCell.self)
        tableView.registerCell(ofType: LeftRightJustifiedButtonTableViewCell.self)
        tableView.registerCell(ofType: CenteredTextViewTableViewCell.self)
    }

    // MARK: - Private methods

    private func presentSpinnerView() {
        guard let vc = mavenSpinnerViewController else {
            return
        }

        vc.modalPresentationStyle = .overFullScreen
        controllerPresenter.present(vc, animated: false, from: self, completion: nil)
    }

    private func dismissSpinnerView(
        completion: @escaping () -> Void
    ) {
        mavenSpinnerViewController?.dismiss {
            completion()
        }
    }

    // MARK: - Callbacks

    @IBAction func closeButtonTapped(_ sender: Any) {
        controllerPresenter.dismiss(
            animated: true,
            from: self,
            completion: nil)
    }

    @objc func viewTapped(_ gestureRecognizer: UITapGestureRecognizer ) {
        view.endEditing(true)
    }
}

// MARK: - UITableViewDataSource

extension EmailAuthViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        viewModel?.numberOfSections ?? 1
    }

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        viewModel?.numberOfRows(inSection: section) ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        guard let rowType = viewModel?.dataSource[indexPath.row] else {
            return UITableViewCell()
        }

        switch rowType {
        case .heroImage:
            let cell: CustomImageTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = viewModel?.getCustomImageTableViewCellViewModel()
            return cell
        case .title:
            let cell: CenterTitleTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = viewModel?.getTitleLabelViewCellViewModel()
            return cell
        case .credentialField:
            let cell: CredentialFieldTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = viewModel?.getCredentialFieldTableViewCellViewModel(at: indexPath)
            cell.credentialTextfield.delegate = self
            return cell
        case .errorLabel:
            let cell: CenterTitleTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = viewModel?.getErrorLabelViewCellViewModel()
            return cell
        case .actionButton:
            let cell: ActionButtonTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = viewModel?.getActionButtonTableViewCell()
            return cell
        case .loginSupplementaryItem:
            let cell: LeftRightJustifiedButtonTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = viewModel?.getLeftRightJustifiedButtonsViewCellViewModel()
            return cell
        case .signUpSupplementaryItem:
            let cell: CenteredTextViewTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = viewModel?.getCenteredTextViewCellViewModel()
            return cell
        }
    }
}

// MARK: - UITableViewDelegate

extension EmailAuthViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.heightForRow(at: indexPath) ?? 0
    }
}

// MARK: - UITextFieldDelegate

extension EmailAuthViewController: UITextFieldDelegate {
    func textFieldShouldReturn(
        _ textField: UITextField
    ) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}

// MARK: - EmailAuthViewModelViewControllerDelegate

extension EmailAuthViewController: EmailAuthViewModelViewControllerDelegate {
    func emailAuthViewModelDismissView(
        _ emailAuthViewModel: EmailAuthViewModelProtocol,
        completion: @escaping () -> Void
    ) {
        controllerPresenter.dismiss(animated: true, from: self) { completion() }
    }

    func emailAuthViewModel(
        _ emailAuthViewModel: EmailAuthViewModelProtocol,
        toggleLoading bool: Bool
    ) {
        bool ? presentSpinnerView() : dismissSpinnerView { }
    }

    func emailAuthViewModel(
        _ emailAuthViewModel: EmailAuthViewModelProtocol,
        displayErrorMessage errorMessage: String?
    ) {
        guard let row = viewModel?.dataSource.firstIndex(
            where: {
                guard case .errorLabel = $0 else {
                    return false
                }
                return true
            })
        else {
            return
        }

        let indexPath = IndexPath(row: row, section: 0)

        DispatchQueue.main.async {
            guard
                let cell = self.tableView.cellForRow(at: indexPath)
                    as? CenterTitleTableViewCell
            else {
                return
            }

            cell.updateTitle(errorMessage)
        }
    }

    func emailAuthViewModelDimsissKeyboardIfNeeded(
        _ emailAuthViewModel: EmailAuthViewModelProtocol
    ) {
        view.endEditing(true)
    }
}
