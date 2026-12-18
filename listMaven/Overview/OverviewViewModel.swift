import Foundation
import UIKit

// swiftlint:disable line_length
class OverviewViewModel: TableViewActionButtonViewModelProtocol {
    // MARK: - Private Properties

    private var dataSource: [RowType] = [
        .image,
        .title,
        .overviewPoint(
            OverviewItemTableViewCellViewModel(
                imageName: .overviewLists,
                title: "Keep Multiple Lists",
                subtitle: "Keep grocery lists for stores, events, or any occasion. Order them according to your needs.")),
        .overviewPoint(
            OverviewItemTableViewCellViewModel(
                imageName: .overviewList,
                title: "Add Your Items",
                subtitle: "Get relevant suggestions, associate categories and quantities, and access powerful sorting features.")),
        .overviewPoint(
            OverviewItemTableViewCellViewModel(
                imageName: .overviewSend,
                title: "Securely Share Copies",
                subtitle: "Easily and securely share copies of your lists with others and have it show up in their listMaven app."))
    ]

    private var imageRowViewModel: CustomImageTableViewCellViewModelProtocol {
        CustomImageTableViewCellViewModel(imageName: .logo, orientation: .square(80))
    }

    private var titleRowViewModel: CenterTitleTableViewCellViewModelProtocol {
        CenterTitleTableViewCellViewModel(
            title: "Welcome to listMaven",
            font: MavenFonts.latoBold.withSize(32),
            titleTextColor: .labelPrimary,
            yOffset: -10)
    }

    // MARK: - Enum

    private enum RowType {
        case image
        case title
        case overviewPoint(OverviewItemTableViewCellViewModelProtocol)
    }

    // MARK: - Public Properties

    var hideNavBar = true

    var title: String?

    var dismissButtonTitle: String?

    var hideButton = false

    var buttonTitle: String = "Get Started"

    var buttonInitialEnabledState = true

    var cellTypes: [UITableViewCell.Type] = [
        CustomImageTableViewCell.self,
        CenterTitleTableViewCell.self,
        OverviewItemTableViewCell.self
    ]

    var viewControllerDelegate: TableViewActionButtonViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func viewDidAppear() {
        SessionManager.shared.overviewShown()
    }

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
        let rowType = dataSource[indexPath.row]
        switch rowType {
        case .image:
            return 150
        case .title:
            return 60
        case .overviewPoint:
            return 120
        }
    }

    func rowTapped(at indexPath: IndexPath) {}

    func actionButtonTapped() {
        viewControllerDelegate?.tableViewActionButtonViewModelDismissSelf(self)
    }

    func getCell(
        at indexPath: IndexPath,
        tableView: UITableView
    ) -> UITableViewCell {
        let rowType = dataSource[indexPath.row]
        switch rowType {
        case .image:
            let cell: CustomImageTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = imageRowViewModel
            return cell
        case .title:
            let cell: CenterTitleTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = titleRowViewModel
            return cell
        case let .overviewPoint(viewModel):
            let cell: OverviewItemTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = viewModel
            return cell
        }
    }
}
