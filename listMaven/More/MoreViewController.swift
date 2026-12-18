import UIKit

class MoreViewController: BaseUIViewController {
    // MARK: - Init

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var logoImageView: UIImageView!
    @IBOutlet weak var versionLabel: UILabel!
    @IBOutlet weak var companyNameLabel: UILabel!

    // MARK: - Public properties

    var viewModel: MoreViewModelProtocol?

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    // MARK: - Setup functions

    private func setup() {
        viewModel?.viewControllerDelegate = self
        definesPresentationContext = true
        stylizeView()
        setupSubviews()
    }

    private func stylizeView() {
        setColorScheme()
    }

    private func setupSubviews() {
        setupTableView()
        setupLabels()
        setupLogoImageView()
    }

    private func setColorScheme() {
        view.backgroundColor = colors.get(.backgroundPrimary)
        versionLabel.textColor = colors.get(.labelSecondary)
        companyNameLabel.textColor = colors.get(.labelSecondary)
        setupLogoImageView()
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.isScrollEnabled = false
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.turnOffSectionHeaderSpacingIfNeeded()

        tableView.registerHeaderFooter(ofType: LargeTitleTableViewHeader.self)
        tableView.registerCell(ofType: LeftJustifiedTextTableViewCell.self)
    }

    private func setupLabels() {
        versionLabel.text = viewModel?.versionString
        companyNameLabel.text = viewModel?.companyNameString
        setupTitleLabel()
    }

    private func setupTitleLabel() {
//        titleLabel.text = viewModel?.titleText
    }

    private func setupLogoImageView() {
        let imageName: MavenImage.ImageName3 = theme.isLight ?
            .fullLogoBlack :
            .fullLogoWhite

        logoImageView.image = mavenImage.fromFile(imageName)
    }

    // MARK: - Navigation fucntions

    private func navigateToHelpView() {
        guard
            let vc: HelpViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        navigationController?.pushViewController(vc, animated: true)
    }

    private func navigateToAboutView() {
        guard
            let vc: AboutViewController = UIStoryboard.instantiateTypedVC()
        else {
            return
        }

        navigationController?.pushViewController(vc, animated: true)
    }

    private func navigateToLeaveAReviewPage() {
        guard let url = viewModel?.leaveReviewURL else {
            return
        }

        UIApplication.shared.open(url, options: [:], completionHandler: nil)
    }
}

// MARK: - UITableViewDataSource

extension MoreViewController: UITableViewDataSource {
    func tableView(
        _ tableView: UITableView,
        viewForHeaderInSection section: Int
    ) -> UIView? {
        let header: LargeTitleTableViewHeader? = tableView.dequeueTypedHeaderFooterView()
        header?.viewModel = viewModel?.getLargeTitleTableViewHeaderViewModel(for: section)
        return header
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
        let cell: LeftJustifiedTextTableViewCell = tableView.dequeueTypedCell(at: indexPath)
        cell.viewModel = viewModel?.getTableViewCellModel(forRow: indexPath.row)
        return cell
    }
}

// MARK: - UITableViewDelegate

extension MoreViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        heightForHeaderInSection section: Int
    ) -> CGFloat {
        70 // debug
    }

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
        switch viewModel?.dataSource[indexPath.row].rowType {
        case .help:
            navigateToHelpView()
        case .about:
            navigateToAboutView()
        case .leaveReview:
            navigateToLeaveAReviewPage()
        default:
            return
        }
    }

    func tableView(
        _ tableView: UITableView,
        didHighlightRowAt indexPath: IndexPath
    ) {
        guard
            let cell = tableView.cellForRow(at: indexPath)
                as? LeftJustifiedTextTableViewCell
        else {
            return
        }

        cell.cellBackgroundView.backgroundColor = colors.get(.highlightedPrimary)
    }

    func tableView(
        _ tableView: UITableView,
        didUnhighlightRowAt indexPath: IndexPath
    ) {
        guard
            let cell = tableView.cellForRow(at: indexPath)
                as? LeftJustifiedTextTableViewCell
        else {
            return
        }

        cell.cellBackgroundView.backgroundColor = colors.get(.backgroundSecondary)
    }
}

// MARK: - MoreViewModelViewControllerDelegate

extension MoreViewController: MoreViewModelViewControllerDelegate {
    func moreViewModelDismissAnyPresentedViews(
        _ moreViewModel: MoreViewModelProtocol
    ) {
        guard
            let viewController = presentedViewController as? AboutViewController ??
                presentedViewController as? HelpViewController
        else {
            return
        }

        controllerPresenter.dismiss(
            animated: true,
            from: viewController,
            completion: nil)
    }

    func moreViewModelDismissUpdateColorScheme(
        _ moreViewModel: MoreViewModelProtocol
    ) {
        setColorScheme()
        tableView.reloadData()
    }
}
