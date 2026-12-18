import UIKit

class ItemSortStyleViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var closeButton: MavenButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var dimmerView: UIView!
    @IBOutlet weak var cardViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var cardViewBottomConstraint: NSLayoutConstraint!

    // MARK: - Private properties

    private var dimmerViewAlpha: CGFloat {
        MavenConstants.dimmerViewAlpha(forTheme: self.theme)
    }
    private let titleLabelTopConstraint: CGFloat = 15
    private let titleLabelHeight: CGFloat = 23.5
    private let titleLabelBottomConstraint: CGFloat = 25
    private lazy var cardViewHeight = calculateCardViewHeight()
    private lazy var safeAreaBottomHeight = getSafeAreaBottomHeight()

    // MARK: - Public properties

    var viewModel: ItemSortStyleViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        showCard()
    }

    // MARK: - Setup functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        screenTimeoutMinutes = 3
        stylizeView()
        setupSubviews()
    }

    private func stylizeView() {
        stylizeDimmerView()
        stylizeCardView()
    }

    private func setupSubviews() {
        setupTableView()
        setupDimmerView()
        setupCloseButton()
        setupTitleLabel()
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
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.isScrollEnabled = false
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear

        tableView.registerCell(ofType: RadioButtonOptionTableViewCell.self)
    }

    private func setupDimmerView() {
        dimmerView.isUserInteractionEnabled = true
        setupDimmerViewTapGesture()
    }

    private func setupDimmerViewTapGesture() {
        let dimmerTap = UITapGestureRecognizer(
            target: self,
            action: #selector(dimmerViewTapped(_:)))
        dimmerView.addGestureRecognizer(dimmerTap)
    }

    private func setupCloseButton() {
        closeButton.setImage(mavenImage.get(.close), for: .normal)
        closeButton.setImage(mavenImage.get(.closeHighlighted), for: .highlighted)
    }

    private func setupTitleLabel() {
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    // MARK: - Private functions

    private func showCard() {
        cardViewHeightConstraint.constant = cardViewHeight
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

    private func getSafeAreaBottomHeight() -> CGFloat {
        MavenUtils().getSafeAreaBottomHeight()
    }

    private func calculateCardViewHeight() -> CGFloat {
        let tableViewHeight = CGFloat(viewModel?.dataSource.count ?? 0) * (viewModel?.cellHeight ?? 0)
        return
            tableViewHeight +
            titleLabelTopConstraint +
            titleLabelHeight +
            titleLabelBottomConstraint +
            getSpacingUnderneathTableView()
    }

    private func getSpacingUnderneathTableView() -> CGFloat {
        safeAreaBottomHeight == 0 ? 15 : safeAreaBottomHeight
    }

    // MARK: - Callbacks

    @objc func dimmerViewTapped(_ tapRecognizer: UITapGestureRecognizer) {
        hideCardAndNavigateBack()
    }

    @IBAction func closeButtonTapped(_ sender: Any) {
        hideCardAndNavigateBack()
    }
}

// MARK: - UITableViewDataSource

extension ItemSortStyleViewController: UITableViewDataSource {
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        viewModel?.dataSource.count ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let cell: RadioButtonOptionTableViewCell = tableView.dequeueTypedCell(at: indexPath)
        cell.viewModel = viewModel?.getItemSortStyleOptionViewModel(at: indexPath)

        return cell
    }
}

// MARK: - UITableViewDelegate

extension ItemSortStyleViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        viewModel?.cellHeight ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)
        viewModel?.optionSelected(at: indexPath)
    }

    func tableView(
        _ tableView: UITableView,
        didHighlightRowAt indexPath: IndexPath
    ) {
        tableView
            .cellForRow(at: indexPath)?
            .backgroundColor = colors.get(.highlightedSecondary)
    }

    func tableView(
        _ tableView: UITableView,
        didUnhighlightRowAt indexPath: IndexPath
    ) {
        tableView
            .cellForRow(at: indexPath)?
            .backgroundColor = .clear
    }
}

// MARK: - ItemSortStyleViewModelViewControllerDelegate

extension ItemSortStyleViewController: ItemSortStyleViewModelViewControllerDelegate {
    func itemSortStyleViewModelReloadTableView(
        _ itemSortStyleViewModel: ItemSortStyleViewModelProtocol
    ) {
        tableView.reloadData()
    }
}
