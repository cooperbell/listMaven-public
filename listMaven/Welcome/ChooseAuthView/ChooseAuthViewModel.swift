import Foundation
import UIKit

protocol ChooseAuthViewModelProtocol {
    var dataSource: [AuthOptionData] { get }
    var numberOfSections: Int { get }
    var titleText: String { get }
    var delegate: ChooseAuthViewModelDelegate? { get set }

    func numberOfRows(inSection: Int) -> Int
    func rowSelected(at indexPath: IndexPath)
    func getAuthTypeCellViewModel(
        at indexPath: IndexPath
    ) -> ChooseAuthTypeTableViewCellViewModelProtocol
}

protocol ChooseAuthViewModelDelegate: AnyObject {
    func chooseAuthViewModel(
        _ chooseAuthViewModel: BottomCardModalViewModelProtocol,
        presentViewForAuthOption authOption: AuthOption
    )
}

enum AuthOption: String, CaseIterable {
    case apple
    case google
    case email
    case skip
}

struct AuthOptionData {
    let type: AuthOption
    let title: String
    let imageName: ImageName?
    let backgroundColor: UIColor
    let backgroundColorHighlighted: UIColor
    let titleColor: UIColor
}

class ChooseAuthViewModel: BottomCardModalViewModelProtocol {
    // MARK: - Private properties

    private var dataSource: [AuthOption] {
        #if DEBUG
        return AuthOption.allCases
        #else
        return [.apple, .google, .skip]
        #endif
    }

    private var rowHeight: CGFloat = 60

    private var spacingUnderneathTableView: CGFloat {
        let safeAreaBottomHeight = mavenUtils.getSafeAreaBottomHeight()
        return safeAreaBottomHeight == 0 ? 15 : safeAreaBottomHeight
    }

    enum ChooseAuthViewRowType {
        case authOption(AuthOptionData?)
    }

    // MARK: - Public properties

    var titleText: String = "Choose a way to sign in"

    var showCloseButton = false

    var numberOfSections: Int = 1

    var screenTimeoutMinutes: Double = 1

    var cellTypes: [UITableViewCell.Type] {
        [
            ChooseAuthTypeTableViewCell.self,
            ActionButtonTableViewCell.self
        ]
    }

    var contentHeight: CGFloat {
        var compositeHeight = 0.0
        dataSource.enumerated().forEach { index, _ in
            let indexPath = IndexPath(row: index, section: 0)
            compositeHeight += self.heightForRow(at: indexPath)
        }

        return compositeHeight + spacingUnderneathTableView
    }

    var tableViewTopConstraint: BottomCardModalViewController.TableViewTopConstraint = .expanded

    weak var delegate: ChooseAuthViewModelDelegate?

    weak var viewControllerDelegate: BottomCardModalViewModelViewControllerDelegate?

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Public Methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getCell(
        at indexPath: IndexPath,
        tableView: UITableView
    ) -> UITableViewCell {
        let authOption = dataSource[indexPath.row]
        switch authOption {
        case .apple, .google, .email:
            let cell: ChooseAuthTypeTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = getAuthTypeCellViewModel(at: indexPath)
            return cell
        case .skip:
            let cell: ActionButtonTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = getActionButtonTableViewCellViewModel()
            return cell
        }
    }

    func heightForRow(
        at indexPath: IndexPath
    ) -> CGFloat {
        let authOption = dataSource[indexPath.row]
        switch authOption {
        case .apple, .google, .email:
            return 60
        case .skip:
            return 50
        }
    }

    func rowSelected(at indexPath: IndexPath) {
        let authOption = self.dataSource[indexPath.row]
        guard authOption != .skip else {
            return
        }

        dismissViewAndDelegateAuthOption(authOption)
    }

    func rowHighlighted(at indexPath: IndexPath) { }

    func rowUnhighlighted(at indexPath: IndexPath) { }

    // MARK: - Private methods

    private func getAuthTypeCellViewModel(
        at indexPath: IndexPath
    ) -> ChooseAuthTypeTableViewCellViewModelProtocol? {
        let rowType = dataSource[indexPath.row]

        guard let authOptionData = getAuthOptionData(rowType) else {
            return nil
        }

        return ChooseAuthTypeTableViewCellViewModel(authOptionData: authOptionData)
    }

    private func getActionButtonTableViewCellViewModel() -> ActionButtonTableViewCellViewModelProtocol {
        let title = NSMutableAttributedString(attributedString: "or continue without signing in".underlined)
        title.addForegroundColor(colors.get(.labelSecondary))
        title.addFont(MavenFonts.latoMedium.withSize(14))

        return ActionButtonTableViewCellViewModel(
            attributedTitle: title,
            backgroundColor: colors.get(.backgroundPrimary),
            highlightColor: colors.get(.backgroundPrimary),
            delegate: self)
    }

    private func getAuthOptionData(_ rowType: AuthOption) -> AuthOptionData? {
        guard rowType != .skip else {
            return nil
        }

        let title = "Continue with \(rowType.rawValue.localizedCapitalized)"
        var imageName: ImageName?
        var backgroundColor: UIColor = colors.get(.backgroundSecondary)
        var backgroundColorHighlighted: UIColor = colors.get(.highlightedPrimary)
        var titleColor: UIColor = colors.get(.labelPrimary)

        switch rowType {
        case .apple:
            imageName = .appleLogo
            titleColor = .white
            backgroundColor = .black
        case .google:
            imageName = .googleLogo
            titleColor = .white
            backgroundColor = .googleBlue
            backgroundColorHighlighted = .googleBlueHighlighted
        case .email:
            imageName = .email
        case .skip:
            imageName = nil
        }

        return AuthOptionData(
            type: rowType,
            title: title,
            imageName: imageName,
            backgroundColor: backgroundColor,
            backgroundColorHighlighted: backgroundColorHighlighted,
            titleColor: titleColor)
    }

    private func dismissViewAndDelegateAuthOption(
        _ authOption: AuthOption
    ) {
        viewControllerDelegate?.bottomCardModalViewModelDismissSelf(self) {
            self.delegate?.chooseAuthViewModel(
                self,
                presentViewForAuthOption: authOption)
        }
    }
}

// MARK: - ActionButtonTableViewCellViewModelDelegate

extension ChooseAuthViewModel: ActionButtonTableViewCellViewModelDelegate {
    func actionButtonTableViewCellViewModelActionButtonTapped(
        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
        withTag tag: Int?
    ) {
        dismissViewAndDelegateAuthOption(.skip)
    }
}
