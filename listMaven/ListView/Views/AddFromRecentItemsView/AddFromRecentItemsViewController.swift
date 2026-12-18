import UIKit

class AddFromRecentItemsViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var dimmerView: UIView!
    @IBOutlet weak var cardHandleView: UIView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var actionButton: MavenButton!
    @IBOutlet weak var gradientView: UIView!
    @IBOutlet weak var cardViewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var cardViewBottomConstraint: NSLayoutConstraint!

    // MARK: - Private properties

    private lazy var diffableDataSource = getDiffableDataSource()
    private var cardPanStartingTopConstraint: CGFloat = 50.0
    private var cardTopConstraint: CGFloat = 50.0
    private var dimmerViewAlpha: CGFloat {
        MavenConstants.dimmerViewAlpha(forTheme: self.theme)
    }
    private let cardViewHeight: CGFloat = 500
    private var fullWindowHeight: CGFloat { MavenUtils.getFullWindowHeight() }
    private var currentCardHeight: CardHeight = .normal

    enum CardHeight {
        case normal
        case tall
    }

    // MARK: - Public properties

    var viewModel: AddFromRecentItemsViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var notifCenter: MavenNotificationCenterProtocol = MavenNotificationCenter()

    var selectionFeedbackGenerator: MavenSelectionFeedbackGeneratorProtocol = MavenSelectionFeedbackGenerator()

    var mavenAlertController: MavenAlertControllerProtocol = MavenAlertController()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        showCard(atHeight: currentCardHeight)
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        removeKeyboardObservers()
    }

    // MARK: - Setup methods

    private func setup() {
        viewModel?.viewControllerDelegate = self
        diffableDataSource.defaultRowAnimation = .fade
        stylizeView()
        setupSubviews()
        updateDiffableDataSource()
    }

    private func stylizeView() {
        stylizeDimmerView()
        stylizeCardView()
        stylizeActionButton()
    }

    private func setupSubviews() {
        setupTitleLabel()
        setupTableView()
        setupActionButton()
        setupDimmerViewTapGesture()
        setupViewPanningGesture()
        registerKeyboardObservers()
        gradientView.addGradient(color: colors.get(.cardBackgroundView))

        cardViewTopConstraint.constant = fullWindowHeight
        cardViewBottomConstraint.constant = -cardViewHeight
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
        stylizeCardHandleView()
    }

    private func stylizeActionButton() {
        actionButton.backgroundColor = .mavenGreen
        actionButton.setTitleColor(colors.get(.labelPrimaryReversed), for: .normal)
        actionButton.titleLabel?.font = MavenFonts.latoSemiBold.withSize(16)
        actionButton.applyCornerRadius(MavenConstants.cornerRadiusDefault)
        actionButton.applyShadowProperties(for: .actionButton, theme: theme.theme)
        actionButton.attachDefaultHighlightChangeAnimation(
            highlightShape: .fill,
            highlightColor: .mavenGreenHighlighted,
            defaultColor: .mavenGreen)
    }

    private func setupTableView() {
        tableView.dataSource = diffableDataSource
        tableView.delegate = self
        tableView.separatorStyle = .none
        tableView.alwaysBounceVertical = false
        tableView.backgroundColor = .clear
        tableView.showsVerticalScrollIndicator = false
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerHeaderFooter(ofType: SearchBarTableViewHeader.self)
        tableView.registerCell(ofType: RecentItemTableViewCell.self)
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    private func setupActionButton() {
        actionButton.setTitle(viewModel?.actionButtonTitle, for: .normal)
        setEnabledStateOfActionButton(viewModel?.enableActionButton ?? true)
    }

    private func stylizeCardHandleView() {
        cardHandleView.backgroundColor = colors.get(.backgroundSecondary)
        cardHandleView.applyMaxCornerRadius()
    }

    private func setEnabledStateOfActionButton(
        _ isEnabled: Bool,
        animate: Bool = true
    ) {
        actionButton.isEnabled = isEnabled
        let block: () -> Void = {
            self.actionButton.backgroundColor = isEnabled ? .mavenGreen : self.colors.get(.disabled)
        }

        animate ?
            UIView.animate(
                withDuration: MavenConstants.animationDuration,
                animations: block) :
            block()
    }

    private func setupDimmerViewTapGesture() {
        let tapRecognizer = UITapGestureRecognizer(
            target: self,
            action: #selector(dimmerViewTapped))
        dimmerView.addGestureRecognizer(tapRecognizer)
    }

    private func setupViewPanningGesture() {
        let viewPan = UIPanGestureRecognizer(
            target: self,
            action: #selector(viewPanned(_:)))
        viewPan.delaysTouchesBegan = false
        viewPan.delaysTouchesEnded = false

        view.addGestureRecognizer(viewPan)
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

    // MARK: - Private methods

    private func showCard(atHeight cardHeight: CardHeight) {
        currentCardHeight = cardHeight
        cardViewTopConstraint.constant = getValueforCardHeight(cardHeight)
        cardViewBottomConstraint.constant = 0

        cardPanStartingTopConstraint = cardViewTopConstraint.constant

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

    private func refreshView() {
        updateDiffableDataSource()
        setupActionButton()
    }

    private func getValueforCardHeight(_ cardHeight: CardHeight) -> CGFloat {
        switch cardHeight {
        case .normal:
            return fullWindowHeight - cardViewHeight
        case .tall:
            return cardTopConstraint + MavenUtils.getSafeAreaTopHeight()
        }
    }

    private func updateCardHeight(dragVelocity: CGPoint) {
        guard dragVelocity.y > -1200.0 else {
            showCard(atHeight: .tall)
            return
        }
        guard dragVelocity.y < 1200.0 else {
            switch currentCardHeight {
            case .tall:
                if cardViewTopConstraint.constant > fullWindowHeight / 2 {
                    hideCardAndNavigateBack { }
                } else {
                    showCard(atHeight: .normal)
                }
            case .normal:
                hideCardAndNavigateBack { }
            }
            return
        }

        showCardBasedOnTopConstraint()
    }

    private func showCardBasedOnTopConstraint() {
        if cardViewTopConstraint.constant < fullWindowHeight * 0.25 {
            showCard(atHeight: .tall)
        } else if cardViewTopConstraint.constant < fullWindowHeight * 0.85 {
            showCard(atHeight: .normal)
        } else {
            hideCardAndNavigateBack { }
        }
    }

    // MARK: - Callbacks

    @objc func dimmerViewTapped() {
        view.endEditing(true)
        currentCardHeight == .tall ?
            showCard(atHeight: .normal) :
            hideCardAndNavigateBack()
    }

    @IBAction func actionButtonTapped(_ sender: Any) {
        viewModel?.actionButtonTapped()
    }

    @objc func viewPanned(_ panRecognizer: UIPanGestureRecognizer) {
        view.endEditing(true)

        switch panRecognizer.state {
        case .began:
            cardPanStartingTopConstraint = cardViewTopConstraint.constant
        case .changed:
            let dragTranslation = panRecognizer.translation(in: view)
            if cardPanStartingTopConstraint + dragTranslation.y > cardTopConstraint {
                cardViewTopConstraint.constant = cardPanStartingTopConstraint + dragTranslation.y

                if cardViewTopConstraint.constant >= getValueforCardHeight(.normal), dragTranslation.y > 0 {
                    let offset = getValueforCardHeight(.normal) - cardViewTopConstraint.constant
                    cardViewBottomConstraint.constant = offset
                }
            }

            dimmerView.alpha = getAlphaValue(fromTopCardConstraint: cardViewTopConstraint.constant)
        case .ended:
            let dragVelocity = panRecognizer.velocity(in: view)
            updateCardHeight(dragVelocity: dragVelocity)
        default:
            break
        }
    }

    private func getAlphaValue(
        fromTopCardConstraint value: CGFloat
    ) -> CGFloat {
        let fullDimPosition = fullWindowHeight / 2.0
        let noDimPosition = fullWindowHeight

        let dimRange: Range<CGFloat> = fullDimPosition..<noDimPosition
        let alphaRange: Range<CGFloat> = 0.0..<dimmerViewAlpha

        let alphaDelta = NumberUtils.normalizeFloatingPoint(
            value: value,
            range: dimRange,
            domain: alphaRange)

        let newAlpha = alphaDelta < 0 ? dimmerViewAlpha : dimmerViewAlpha - alphaDelta

        return newAlpha
    }

    @objc dynamic func keyboardWillShow(_ notification: NSNotification) {
        animateWithKeyboard(
            notification: notification,
            animations: { _ in
                self.cardViewTopConstraint.constant = self.getValueforCardHeight(CardHeight.tall)
            },
            completion: nil)
    }

    @objc dynamic func keyboardWillHide(_ notification: NSNotification) {
        animateWithKeyboard(
            notification: notification,
            animations: { _ in
                self.cardViewTopConstraint.constant = self.getValueforCardHeight(self.currentCardHeight)
            },
            completion: nil)
    }
}

extension AddFromRecentItemsViewController {
    private func getDiffableDataSource() -> CustomUITableViewDiffableDataSource<RecentItemsViewSection, RecentItemRowData> {
        CustomUITableViewDiffableDataSource(tableView: tableView) { tableView, indexPath, _ in
            let cell: RecentItemTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = self.viewModel?.getRecentItemTableViewCellViewModel(at: indexPath)

            return cell
        }
    }

    private func updateDiffableDataSource() {
        guard let data = viewModel?.dataSource else {
            return
        }

        var snapshot = NSDiffableDataSourceSnapshot<RecentItemsViewSection, RecentItemRowData>()
        let sections = [RecentItemsViewSection.lone]
        snapshot.appendSections(sections)
        snapshot.appendItems(data, toSection: RecentItemsViewSection.lone)

        diffableDataSource.apply(snapshot, animatingDifferences: true)
    }
}

// MARK: - UITableViewDelegate

extension AddFromRecentItemsViewController: UITableViewDelegate {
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
        70
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        selectionFeedbackGenerator.selectionChanged()
        viewModel?.rowSelected(at: indexPath)
    }

    func tableView(
        _ tableView: UITableView,
        viewForHeaderInSection section: Int
    ) -> UIView? {
        let header: SearchBarTableViewHeader? = tableView.dequeueTypedHeaderFooterView()
        header?.viewModel = viewModel?.getSearchBarTableviewCellViewModel()

        return header
    }
}

// MARK: - AddFromRecentItemsViewModelViewControllerDelegate

extension AddFromRecentItemsViewController: AddFromRecentItemsViewModelViewControllerDelegate {
    func addFromRecentItemsViewModelRefreshView(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol
    ) {
        refreshView()
    }

    func addFromRecentItemsViewModelDismissSelf(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol
    ) {
        hideCardAndNavigateBack(completionHandler: nil)
    }

    func addFromRecentItemsViewModelShowConfirmCancelAlert(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool) -> Void
    ) {
        mavenAlertController.showConfirmCancelAlert(
            from: self,
            title: title,
            message: message,
            completion: completion)
    }
}
