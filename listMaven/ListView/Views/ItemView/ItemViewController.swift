import UIKit

class ItemViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var dimmerView: UIView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var cardNegativeView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var cardViewBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var cardViewTopConstraint: NSLayoutConstraint!

    // MARK: - Private properties

    private var dimmerViewAlpha: CGFloat { MavenConstants.dimmerViewAlpha(forTheme: self.theme) }

    private let minContentHeight: CGFloat = 140

    private var cardViewHeight: CGFloat { getContentHeight() + mavenUtils.getSafeAreaBottomHeight() }

    private var fullWindowHeight: CGFloat { MavenUtils.getFullWindowHeight() }

    private var cardViewMinTopConstraint: CGFloat { 20 + MavenUtils.getSafeAreaTopHeight() }

    private var cardViewNormalTopConstraint: CGFloat { fullWindowHeight - cardViewHeight }

    private var keyboardIsShowing = false

    private var capturedKeyboardHeight: CGFloat?

    private lazy var itemNameEditCell = getItemNameEditCell()

    private lazy var itemNotesEditCell = getItemNotesEditTableViewCell()

    // MARK: - Public properties

    var viewModel: ItemViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var notifCenter: MavenNotificationCenterProtocol = MavenNotificationCenter()

    var alertController: MavenAlertControllerProtocol = MavenAlertController()

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    var toaster: MavenToasterProtocol = MavenToaster()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        showCard()
        if viewModel?.shouldActivateNameTextfield ?? false {
            itemNameEditCell?.textField.becomeFirstResponder()
        }
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        removeKeyboardObservers()
    }

    // MARK: - Setup functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        screenTimeoutMinutes = 6
        stylizeView()
        setupSubviews()
    }

    private func stylizeView() {
        stylizeDimmerView()
        stylizeCardView()
    }

    private func setupSubviews() {
        setupTableView()
        setupCardNegativeViewTapGesture()
        registerKeyboardObservers()
        setupInitialCardViewConstraints()
    }

    private func stylizeDimmerView() {
        dimmerView.backgroundColor = colors.get(.dimmerView)
        dimmerView.alpha = 0.0
    }

    private func stylizeCardView() {
        cardView.backgroundColor = colors.get(.cardBackgroundView)
        cardView.clipsToBounds = true
        cardView.maskCorners(.top)
        cardView.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        cardView.applyShadowProperties(for: .modalCard, theme: theme.theme)
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.separatorStyle = .none
        tableView.isScrollEnabled = false
        tableView.backgroundColor = .clear
        tableView.showsVerticalScrollIndicator = false
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerCells([
            ItemNameViewTableViewCell.self,
            ItemNameEditTableViewCell.self,
            SuggestedItemsTableViewCell.self,
            ItemNotesViewTableViewCell.self,
            ItemNotesEditTableViewCell.self,
            ItemPropsTableViewCell.self,
            ItemActionsViewTableViewCell.self
        ])
    }

    private func setupCardNegativeViewTapGesture() {
        let tapRecognizer = UITapGestureRecognizer(
            target: self,
            action: #selector(cardNegativeViewTapped))
        cardNegativeView.addGestureRecognizer(tapRecognizer)
    }

    private func registerKeyboardObservers() {
        notifCenter.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: .keyboardWillShow,
            object: nil)
        notifCenter.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: .keyboardWillHide,
            object: nil)
    }

    private func removeKeyboardObservers() {
        notifCenter.removeObserver(self, name: .keyboardWillShow, object: nil)
        notifCenter.removeObserver(self, name: .keyboardWillHide, object: nil)
    }

    private func setupInitialCardViewConstraints() {
        cardViewTopConstraint.constant = fullWindowHeight
        cardViewBottomConstraint.constant = -cardViewHeight
    }

    // MARK: - Public methods

    func dismissView(
        completion: (() -> Void)? = nil
    ) {
        hideCardAndNavigateBack { completion?() }
    }

    // MARK: - Private functions

    private func showCard() {
        cardViewTopConstraint.constant = getCardTopConstraint()
        cardViewBottomConstraint.constant = 0

        let animations: () -> Void = {
            self.view.layoutIfNeeded()
            self.dimmerView.alpha = self.dimmerViewAlpha
        }

        UIView.animate(
            withDuration: 0.6,
            delay: 0,
            usingSpringWithDamping: 0.8,
            initialSpringVelocity: 0,
            options: [.curveEaseInOut],
            animations: animations,
            completion: nil)
    }

    private func hideCardAndNavigateBack(
        completionHandler: (() -> Void)? = nil
    ) {
        cardViewTopConstraint.constant = fullWindowHeight
        cardViewBottomConstraint.constant = -cardViewHeight

        let hideCardAnimator = UIViewPropertyAnimator(
            duration: MavenConstants.animationDuration,
            curve: .easeIn) {
            self.view.layoutIfNeeded()
            self.dimmerView.alpha = 0.0
        }

        hideCardAnimator.addCompletion { position in
            if position == .end, self.presentingViewController != nil {
                self.controllerPresenter.dismiss(animated: false, from: self) {
                    completionHandler?()
                }
            }
        }

        hideCardAnimator.startAnimation()
    }

    private func getItemNameEditCell() -> ItemNameEditTableViewCell? {
        guard let indexPath = viewModel?.getIndexPathOfRow(.nameEdit) else {
            return nil
        }

        return tableView.cellForRow(at: indexPath) as? ItemNameEditTableViewCell
    }

    private func getItemNotesEditTableViewCell() -> ItemNotesEditTableViewCell? {
        guard let indexPath = viewModel?.getIndexPathOfRow(.notesEdit) else {
            return nil
        }

        return tableView.cellForRow(at: indexPath) as? ItemNotesEditTableViewCell
    }

    private func areAnyCellsFirstResponders() -> Bool {
        (itemNameEditCell?.textField.isFirstResponder ?? false) ||
        (itemNotesEditCell?.textView.isFirstResponder ?? false)
    }

    private func getCardTopConstraint(
        _ keyboardHeight: CGFloat? = nil
    ) -> CGFloat {
        var calculatedConstraint = cardViewNormalTopConstraint
        if keyboardIsShowing, let keyboardHeight = capturedKeyboardHeight {
            calculatedConstraint -= (keyboardHeight + 0)
            calculatedConstraint += mavenUtils.getSafeAreaBottomHeight()
        }

        return calculatedConstraint < cardViewMinTopConstraint ?
            cardViewMinTopConstraint : calculatedConstraint
    }

    private func updateCardTopConstraintIfNeeded() {
        cardViewTopConstraint.constant = getCardTopConstraint()
        let animations: () -> Void = {
            self.view.layoutIfNeeded()
        }

        UIView.animate(
            withDuration: 0.6,
            delay: 0,
            usingSpringWithDamping: 0.8,
            initialSpringVelocity: 0,
            options: [.curveEaseInOut],
            animations: animations,
            completion: nil)
    }

    private func getContentHeight() -> CGFloat {
        let visibleHeight = tableView.visibleHeight
        let esimatedHeight = viewModel?.contentHeight ?? 0
        return visibleHeight < esimatedHeight ? esimatedHeight : visibleHeight
    }

    // MARK: - Presentation Methods

    private func presentCategoriesView(
        viewModel: CategoriesViewModelProtocol
    ) {
        guard
            let vc: CategoriesViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        let nav = UINavigationController(rootViewController: vc)

        controllerPresenter.present(nav, animated: true, from: self, completion: nil)
    }

    private func presentApplyQuantityView(
        viewModel: ApplyQuantityViewModel
    ) {
        guard
            let vc: QuantityTypesViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        let nav = UINavigationController(rootViewController: vc)

        controllerPresenter.present(nav, animated: true, from: self, completion: nil)
    }

    private func presentMoveListItemView(withViewModel viewModel: MoveListItemViewModelProtocol) {
        guard
            let vc: MoveListItemViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        vc.viewModel = viewModel
        let nav = UINavigationController(rootViewController: vc)
        nav.modalPresentationStyle = .pageSheet
        if #available(iOS 15.0, *), let sheet = nav.sheetPresentationController {
            sheet.detents = [.medium(), .large()]
        }
        controllerPresenter.present(nav, animated: true, from: self, completion: nil)
    }

    // MARK: - Callbacks

    @objc func cardNegativeViewTapped() {
        if areAnyCellsFirstResponders() {
            view.endEditing(true)
            if !(viewModel?.isAnyDataPresent ?? true) {
                hideCardAndNavigateBack()
            }
        } else {
            hideCardAndNavigateBack()
        }
    }

    @objc dynamic func keyboardWillShow(_ notification: NSNotification) {
        guard !isPresenting else {
            return
        }

        keyboardIsShowing = true
        animateWithKeyboard(
            notification: notification,
            animations: { keyboardFrame in
                self.capturedKeyboardHeight = keyboardFrame.height
                self.cardViewTopConstraint.constant = self.getCardTopConstraint()
                self.tableView.alwaysBounceVertical = true
            },
            completion: nil)
    }

    @objc dynamic func keyboardWillHide(_ notification: NSNotification) {
        guard !isPresenting else {
            return
        }

        keyboardIsShowing = false
        animateWithKeyboard(
            notification: notification,
            animations: { _ in
                self.cardViewTopConstraint.constant = self.getCardTopConstraint()
                self.tableView.alwaysBounceVertical = false
            },
            completion: nil)
    }
}

// MARK: - UITableViewDataSource

extension ItemViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        viewModel?.numberOfSections ?? 1
    }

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
        switch viewModel?.dataSource[indexPath.row] {
        case .nameView:
            let cell: ItemNameViewTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getItemNameViewTableViewCellViewModel()
            return cell
        case .nameEdit:
            let cell: ItemNameEditTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getItemNameEditTableViewCellViewModel()
            return cell
        case .suggestedItems:
            let cell: SuggestedItemsTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getSuggestedItemsTableViewCellViewModel()
            return cell
        case .notesView:
            let cell: ItemNotesViewTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getItemNotesViewTableViewCellViewModel()
            return cell
        case .notesEdit:
            let cell: ItemNotesEditTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getItemNotesEditTableViewCellViewModel()
            return cell
        case .props:
            let cell: ItemPropsTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getItemPropsViewCellViewModelProtocol()
            return cell
        case .actionsView:
            let cell: ItemActionsViewTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel?.getItemActionsViewTableViewCellViewModel()
            return cell
        case .none:
            return UITableViewCell()
        }
    }
}

// MARK: - UITableViewDelegate

extension ItemViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        estimatedHeightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.estimatedHeightForRow(at: indexPath) ?? 0
    }
}

// MARK: - ItemViewModelViewControllerDelegate

extension ItemViewController: ItemViewModelViewControllerDelegate {
    func itemViewModelPresentAddCategoryView(
        _ itemViewModel: ItemViewModelProtocol,
        withViewModel viewModel: CategoriesViewModelProtocol
    ) {
        presentCategoriesView(viewModel: viewModel)
    }

    func itemViewModelPresentAddQuantityView(
        _ itemViewModel: ItemViewModelProtocol,
        withViewModel viewModel: ApplyQuantityViewModel
    ) {
        presentApplyQuantityView(viewModel: viewModel)
    }

    func itemViewModelPresentMoveListItemView(
        _ itemViewModel: ItemViewModelProtocol,
        withViewModel viewModel: MoveListItemViewModelProtocol
    ) {
        presentMoveListItemView(withViewModel: viewModel)
    }

    func itemViewModelPresentOkAlert(
        _ itemViewModel: ItemViewModelProtocol,
        title: String,
        message: String?
    ) {
        alertController.showOkayAlert(
            from: self,
            title: title,
            message: message,
            completion: nil)
    }

    func itemViewModelPresentConfirmCancelAlert(
        _ itemViewModel: ItemViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool) -> Void
    ) {
        alertController.showConfirmCancelAlert(
            from: self,
            title: title,
            message: message) { completion($0) }
    }

    func itemViewModelPresentMultiOptionAlert(
        title: String,
        message: String?,
        options: [AlertOption]
    ) {
        alertController.showMultiOptionAlert(
            from: self,
            title: title,
            message: message,
            options: options)
    }

    func itemViewModelMakeNameRowFirstResponder(
        _ itemViewModel: ItemViewModelProtocol
    ) {
        itemNameEditCell?.textField.becomeFirstResponder()
    }

    func itemViewModelDismissSelf(
        _ itemViewModel: ItemViewModelProtocol,
        completion: (() -> Void)?
    ) {
        view.endEditing(true)
        hideCardAndNavigateBack { completion?() }
    }

    func itemViewModelReloadTableView(
        _ itemViewModel: ItemViewModelProtocol
    ) {
        tableView.reloadData()
        updateCardTopConstraintIfNeeded()
    }

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        insertRowAt indexPath: IndexPath
    ) {
        tableView.insertRows(at: [indexPath], with: .fade)
        updateCardTopConstraintIfNeeded()
    }

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        removeRowAt indexPath: IndexPath
    ) {
        tableView.deleteRows(at: [indexPath], with: .fade)
        updateCardTopConstraintIfNeeded()
    }

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        reloadRowAt indexPath: IndexPath
    ) {
        tableView.reloadRows(at: [indexPath], with: .fade)
    }

    func itemViewModelShowToast(
        _ itemViewModel: ItemViewModelProtocol,
        message: String,
        completion: @escaping (Bool) -> Void
    ) {
        toaster.showToastWithUndo(
            message: message,
            onView: cardNegativeView) { completion($0) }
    }
}
