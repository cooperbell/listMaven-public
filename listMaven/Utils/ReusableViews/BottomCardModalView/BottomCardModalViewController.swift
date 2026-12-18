import UIKit

class BottomCardModalViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var dimmerView: UIView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var closeButton: MavenButton!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var cardViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var cardViewBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var tableViewTopConstraint: NSLayoutConstraint!

    // MARK: - Private properties

    private var dimmerViewAlpha: CGFloat {
        MavenConstants.dimmerViewAlpha(forTheme: self.theme)
    }

    private let titleLabelTopConstraint: CGFloat = 15
    private let titleLabelHeight: CGFloat = 23.5
    private var tableViewTopConstraintConstant: CGFloat {
        viewModel?.tableViewTopConstraint.rawValue ??
        TableViewTopConstraint.normal.rawValue
    }

    private var cardViewHeight: CGFloat {
        calculateCardViewHeight()
    }

    private var mavenSpinnerViewController: MavenSpinnerViewController? = {
        UIStoryboard.instantiateTypedVC()
    }()

    // MARK: - Public properties

    var viewModel: BottomCardModalViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var animator: MavenAnimatorProtocol = MavenAnimator()

    var alertController: MavenAlertControllerProtocol = MavenAlertController()

    // MARK: - Enum

    enum TableViewTopConstraint: CGFloat {
        case shrunk = 10
        case normal = 15
        case expanded = 25
    }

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
        screenTimeoutMinutes = viewModel?.screenTimeoutMinutes
        stylizeSubviews()
        setupSubviews()
    }

    private func stylizeSubviews() {
        stylizeDimmerView()
        stylizeCardView()
    }

    private func setupSubviews() {
        setupTableView()
        setupDimmerView()
        setupCloseButton()
        setupTitleLabel()
        cardViewHeightConstraint.constant = cardViewHeight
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
        tableViewTopConstraint.constant = tableViewTopConstraintConstant

        viewModel?.cellTypes.forEach {
            tableView.registerCell(ofType: $0)
        }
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
        guard viewModel?.showCloseButton ?? true else {
            closeButton.isHidden = true
            return
        }

        closeButton.setImage(mavenImage.get(.close), for: .normal)
        closeButton.setImage(mavenImage.get(.closeHighlighted), for: .highlighted)
    }

    private func setupTitleLabel() {
        titleLabel.text = viewModel?.titleText
        titleLabel.textColor = colors.get(.labelPrimary)
    }

    // MARK: - Private methods

    private func showCard() {
        cardViewBottomConstraint.constant = 0

        let animations: () -> Void = {
            self.view.layoutIfNeeded()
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
        cardViewBottomConstraint.constant = -cardViewHeight

        let hideCardAnimator = UIViewPropertyAnimator(
            duration: MavenConstants.animationDuration,
            curve: .easeIn) {
            self.view.layoutIfNeeded()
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

    private func calculateCardViewHeight() -> CGFloat {
        return
            titleLabelTopConstraint +
            titleLabelHeight +
            tableViewTopConstraintConstant +
            (viewModel?.contentHeight ?? 0)
    }

    private func startSpinner() {
        guard let vc = mavenSpinnerViewController else {
            return
        }

        vc.modalPresentationStyle = .overFullScreen
        controllerPresenter.present(vc, animated: false, from: self, completion: nil)
    }

    private func stopSpinner(completion: @escaping () -> Void) {
        mavenSpinnerViewController?.dismiss { completion() }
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

extension BottomCardModalViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        viewModel?.numberOfSections ?? 0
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
        viewModel?.getCell(at: indexPath, tableView: tableView) ?? UITableViewCell()
    }
}

// MARK: - UITableViewDelegate

extension BottomCardModalViewController: UITableViewDelegate {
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

    func tableView(
        _ tableView: UITableView,
        didHighlightRowAt indexPath: IndexPath
    ) {
        viewModel?.rowHighlighted(at: indexPath)
    }

    func tableView(
        _ tableView: UITableView,
        didUnhighlightRowAt indexPath: IndexPath
    ) {
        viewModel?.rowUnhighlighted(at: indexPath)
    }
}

// MARK: - BottomCardModalViewModelViewControllerDelegate

extension BottomCardModalViewController: BottomCardModalViewModelViewControllerDelegate {
    func bottomCardModalViewModelReloadTableView(_ chooseThemeViewModel: BottomCardModalViewModelProtocol) {
        tableView.reloadData()
    }

    func bottomCardModalViewModelDismissSelf(
        _ chooseThemeViewModel: BottomCardModalViewModelProtocol,
        completion: (() -> Void)?
    ) {
        hideCardAndNavigateBack { completion?() }
    }

    func bottomCardModalViewModel(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        setCellBackgroundColorTo color: UIColor,
        at indexPath: IndexPath
    ) {
        tableView
            .cellForRow(at: indexPath)?
            .backgroundColor = color
    }

    func bottomCardModalViewModel(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        toggleLoadingAnimation show: Bool,
        completion: (() -> Void)?
    ) {
        show ? startSpinner() : stopSpinner { completion?() }
    }

    func bottomCardModalViewModelShowOkayAlert(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        title: String,
        message: String?,
        completion: (() -> Void)?
    ) {
        alertController.showOkayAlert(
            from: self,
            title: title,
            message: message) { completion?() }
    }
}
