import Foundation
import UIKit

class AboutSendViaListMavenViewModel: CustomTableViewModelProtocol {
    // MARK: - Private properties

    private var sendViaListMavenImageName: MavenImage.ImageName3 {
        theme.isLight ? .sendViaListMavenLight : .sendViaListMavenDark
    }

    private var sendImageName: MavenImage.ImageName3 {
        theme.isLight ? .sendBlack : .sendWhite
    }

    private var shareImageName: MavenImage.ImageName3 {
        theme.isLight ? .share : .shareDark
    }

    private var phoneImageName: MavenImage.ImageName3 {
        theme.isLight ? .phone : .phoneDark
    }

    private var lockImageName: MavenImage.ImageName3 {
        theme.isLight ? .lock : .lockDark
    }

    // MARK: - Private enum

    private enum RowType {
        case h1header
        case h2header
        case h3header
        case h2headerStyled
        case iconBodyText
        case image
        case actionButton
    }

    // MARK: - Public Properties

    var numberOfSections: Int = 1

    private var dataSource: [(rowType: RowType, data: Any?)] {
        [
            (.h1header, "Send via listMaven"),
            (.h2header, "Securely send your lists to anyone!"),
            (.image, sendViaListMavenImageName),
            (.h2headerStyled, "How it works"),
            (.iconBodyText, (sendImageName, "Choose the list you want to send")),
            (.iconBodyText, (shareImageName, "Share the link via messages, social media, etc")),
            (.iconBodyText, (phoneImageName, "The list will appear in their listMaven app!*")),
            (.iconBodyText, (lockImageName, "Sent securely with encryption")),
            (.actionButton, ("Got it", "*Users do not need listMaven installed to accept lists"))
        ]
    }

    var cellTypes: [UITableViewCell.Type] {
        [
            CenterTitleTableViewCell.self,
            CustomImageTableViewCell.self,
            HowItWorksTableViewCell.self,
            IconTitleTableViewCell.self,
            ActionButtonTableViewCell.self
        ]
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    var screenTimeoutMinutes: Double? = 1

    var device: MavenUIDeviceProtocol = MavenUIDevice()

    var theme: MavenThemeProtocol = MavenTheme.shared

    weak var viewControllerDelegate: CustomTableViewModelViewControllerDelegate?

    // MARK: - Public methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        let rowType = dataSource[indexPath.row].rowType
        var height: CGFloat

        switch rowType {
        case .h1header:
            height = 50
        case .h2header:
            height = device.isSmallerThan55Inch ? 60 : 80
        case .h2headerStyled:
            height = 65
        case .image:
            height = device.isSmallerThan55Inch ? 180 : 220
        case .iconBodyText:
            height = device.isSmallerThan55Inch ? 50 : 52
        case .actionButton:
            height = 85
        case .h3header:
            height = 0
        }

        return height
    }

    func getCell(
        at indexPath: IndexPath,
        tableView: UITableView
    ) -> UITableViewCell {
        let rowType = dataSource[indexPath.row].rowType
        switch rowType {
        case .h1header, .h2header, .h3header:
            let cell: CenterTitleTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = getCenterTitleVewModel(at: indexPath)
            return cell
        case .image:
            let cell: CustomImageTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = getCustomImageTableViewCellViewModel(at: indexPath)
            return cell
        case .h2headerStyled:
            let cell: HowItWorksTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            return cell
        case .iconBodyText:
            let cell: IconTitleTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = getIconTitleTableViewCellViewModel(at: indexPath)
            return cell
        case .actionButton:
            let cell: ActionButtonTableViewCell = tableView.dequeueTypedCell(at: indexPath)
            cell.viewModel = getActionButtonTableViewCellViewModel(at: indexPath)
            return cell
        }
    }

    private func getCenterTitleVewModel(
        at indexPath: IndexPath
    ) -> CenterTitleTableViewCellViewModelProtocol? {
        guard let title = dataSource[indexPath.row].data as? String else {
            return nil
        }

        var font: UIFont?
        var yOffset: CGFloat?
        var titleTextColor: UIColor
        let rowType = dataSource[indexPath.row].rowType

        switch rowType {
        case .h1header:
            font = MavenFonts.latoSemiBold.withSize(25)
            yOffset = 10
            titleTextColor = colors.get(.labelPrimary)
        case .h2header:
            font = MavenFonts.latoMedium.withSize(15)
            titleTextColor = colors.get(.labelSecondary)
            yOffset = -15
        case .h2headerStyled:
            font = MavenFonts.latoMedium.withSize(20)
            titleTextColor = colors.get(.labelPrimary)
        default:
            return nil
        }

        return CenterTitleTableViewCellViewModel(
            title: title,
            font: font,
            titleTextColor: titleTextColor,
            yOffset: yOffset)
    }

    private func getCustomImageTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> CustomImageTableViewCellViewModelProtocol? {
        guard let imageName = dataSource[indexPath.row].data as? MavenImage.ImageName3 else {
            return nil
        }

        let image = mavenImage.fromFile(imageName)
        return CustomImageTableViewCellViewModel(image: image)
    }

    private func getIconTitleTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> IconTitleTableViewCellViewModelProtocol? {
        if let data = dataSource[indexPath.row].data as? (MavenImage.ImageName3, String) {
            let icon = mavenImage.fromFile(data.0)
            let title = data.1
            return IconTitleTableViewCellViewModel(icon: icon, title: title)
        }

        return nil
    }

    private func getActionButtonTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> ActionButtonTableViewCellViewModelProtocol? {
        guard let data = dataSource[indexPath.row].data as? (title: String, subtitle: String) else {
            return nil
        }

        return ActionButtonTableViewCellViewModel(
            title: data.title,
            titleColor: colors.get(.labelPrimaryReversed),
            subtitleText: data.subtitle,
            centerYOffset: 17,
            delegate: self)
    }
}

// MARK: - ActionButtonTableViewCellViewModelDelegate

extension AboutSendViaListMavenViewModel: ActionButtonTableViewCellViewModelDelegate {
    func actionButtonTableViewCellViewModelActionButtonTapped(
        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
        withTag tag: Int?
    ) {
        viewControllerDelegate?.customTableViewModelDismissView(self)
    }
}
