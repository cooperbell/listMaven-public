import UIKit

class AddNewCategoryViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var dimmerView: UIView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var closeButton: MavenButton!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var cardViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var cardViewBottomConstraint: NSLayoutConstraint!

    // MARK: - Private properties

    private var dimmerViewAlpha: CGFloat { theme.isLight ? 0.4 : 0.7 }

    private var cardViewDefaultBottomConstraint: CGFloat {
        MavenUtils.getFullWindowHeight() * 0.55 - 150
    }

    private lazy var enterNameHeader = getEnterNameHeader()

    private lazy var actionButtonCell = getActionButtonCell()

    // MARK: - Public properties

    var viewModel: AddNewCategoryViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var animator: MavenAnimatorProtocol = MavenAnimator()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        showCard()
        enterNameHeader?.textfield.becomeFirstResponder()
    }

    // MARK: - Setup functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        stylizeDimmerView()
        stylizeCardView()
        setupTitleLabel()
        setupCloseButton()
        setupDimmerViewTapGesture()
        setupTableView()
        registerKeyboardObservers()
    }

    private func stylizeDimmerView() {
        dimmerView.backgroundColor = colors.get(.dimmerView)
        dimmerView.alpha = 0.0
    }

    private func stylizeCardView() {
        cardView.alpha = 0
        cardView.backgroundColor = colors.get(.cardBackgroundView)
        cardView.clipsToBounds = true
        cardView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        cardView.applyShadowProperties(for: .modalCard, theme: theme.theme)
        cardViewHeightConstraint.constant = viewModel?.cardHeight ?? 300
        cardViewBottomConstraint.constant = cardViewDefaultBottomConstraint
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    private func setupCloseButton() {
        closeButton.setImage(mavenImage.get(.close), for: .normal)
        closeButton.setImage(mavenImage.get(.closeHighlighted), for: .highlighted)
    }

    private func setupDimmerViewTapGesture() {
        let dimmerTap = UITapGestureRecognizer(
            target: self,
            action: #selector(dimmerViewTapped(_:)))
        dimmerView.addGestureRecognizer(dimmerTap)
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.isScrollEnabled = false
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerHeaderFooter(ofType: SearchBarTableViewHeader.self)
        tableView.registerCell(ofType: CategoriesCollectionViewTableViewCell.self)
        tableView.registerCell(ofType: ActionButtonTableViewCell.self)
    }

    private func registerKeyboardObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }

    // MARK: - Private methods

    private func showCard() {
        let animations: () -> Void = {
            self.view.layoutIfNeeded()
            self.cardView.alpha = 1
            self.dimmerView.alpha = self.dimmerViewAlpha
        }

        animator.animateOnUIView(
            withDuration: 0.6,
            delay: 0,
            usingSpringWithDamping: 0.8,
            initialSpringVelocity: 0,
            options: [.curveEaseInOut],
            animations: animations,
            completion: nil)
    }

    private func hideCardAndNavigateBack(
        completion: (() -> Void)? = nil
    ) {
        if enterNameHeader?.textfield.isFirstResponder ?? false {
            view.endEditing(true)
        }

        let hideCardAnimator = UIViewPropertyAnimator(duration: 0.2, curve: .easeIn) {
            self.view.layoutIfNeeded()
            self.cardView.alpha = 0
            self.dimmerView.alpha = 0.0
        }

        hideCardAnimator.addCompletion { position in
            guard
                position == .end,
                self.presentingViewController != nil
            else {
                return
            }

            self.controllerPresenter.dismiss(animated: false, from: self) {
                completion?()
            }
        }

        hideCardAnimator.startAnimation()
    }

    private func getEnterNameHeader() -> SearchBarTableViewHeader? {
        tableView.headerView(forSection: 0) as? SearchBarTableViewHeader
    }

    private func getActionButtonCell() -> ActionButtonTableViewCell? {
        let indexPath = IndexPath(row: 1, section: 0)
        return tableView.cellForRow(at: indexPath) as? ActionButtonTableViewCell
    }

    // MARK: - Callbacks

    @objc dynamic func keyboardWillShow(_ notification: NSNotification) {
        animateWithKeyboard(
            notification: notification,
            animations: { keyboardFrame in
                self.cardViewBottomConstraint.constant = keyboardFrame.height + 20
            },
            completion: nil)
    }

    @objc func keyboardWillHide(_ notification: NSNotification) {
        animateWithKeyboard(
            notification: notification,
            animations: { _ in
                self.cardViewBottomConstraint.constant = self.cardViewDefaultBottomConstraint
            },
            completion: nil)
    }

    @objc func dimmerViewTapped(_ tapRecognizer: UITapGestureRecognizer) {
        if enterNameHeader?.textfield.isFirstResponder ?? false {
            view.endEditing(true)
        } else {
            hideCardAndNavigateBack()
        }
    }

    @IBAction func closeButtonTapped(_ sender: Any) {
        hideCardAndNavigateBack()
    }
}

// MARK: - UITableViewDataSource

extension AddNewCategoryViewController: UITableViewDataSource {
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

extension AddNewCategoryViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.heightForRow(at: indexPath) ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        heightForHeaderInSection section: Int
    ) -> CGFloat {
        viewModel?.heightForHeader(inSection: section) ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        viewForHeaderInSection section: Int
    ) -> UIView? {
        viewModel?.getHeader(forSection: section, tableView: tableView)
    }
}

// MARK: - AddNewCategoryViewModelViewControllerDelegate

extension AddNewCategoryViewController: AddNewCategoryViewModelViewControllerDelegate {
    func addNewCategoryViewModelDismissView(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol
    ) {
        hideCardAndNavigateBack()
    }

    func addNewCategoryViewModel(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        updateActionButtonEnabledState enabled: Bool
    ) {
        actionButtonCell?.setEnabledState(enabled)
    }
}
