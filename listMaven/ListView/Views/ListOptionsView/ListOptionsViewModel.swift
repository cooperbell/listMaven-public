import Foundation
import UIKit

protocol ListOptionsViewModelProtocol {
    var collectionViewDataSource: [ListOptionData] { get }
    var tableViewDataSource: [ListOptionData] { get }
    var tableViewCellHeight: CGFloat { get }
    var viewControllerDelegate: ListOptionsViewModelViewControllerDelegate? { get set }
    var theme: MavenThemeProtocol { get set }

    func collectionViewNumberOfItems(inSection section: Int) -> Int
    func tableViewNumberOfRows(inSection section: Int) -> Int
    func rowSelected(at indexPath: IndexPath)

    func getListOptionsViewCellViewModel(
        at indexPath: IndexPath
    ) -> ListOptionViewCellViewModelProtocol

    func getListOptionTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> ListOptionViewCellViewModelProtocol

    func getAboutSendViaListMavenViewModel() -> CustomTableViewModelProtocol
}

protocol ListOptionsViewModelViewControllerDelegate: AnyObject {
    func listOptionsViewModel(
        _ listOptionsViewModel: ListOptionsViewModelProtocol,
        optionSelected option: ListOption
    )
}

enum ListOption: String {
    case details = "Details"
    case rename = "Rename"
    case remove = "Remove"
    case send = "Send via listMaven"
    case configureItemSortOrder = "Item Sorting"
    case categorySorting = "Category Sorting"
}

struct ListOptionData: Equatable {
    let option: ListOption
    let imageNormal: MavenImage.ImageName3?
    let imageHighlighted: MavenImage.ImageName3?
    let title: String
    let subtitle: String?
    let style: UIAlertAction.Style
    let actionButtonImage: MavenImage.ImageName3?
    let actionButtonImageHighlighted: MavenImage.ImageName3?

    init(
        option: ListOption,
        imageNormal: MavenImage.ImageName3?,
        imageHighlighted: MavenImage.ImageName3? = nil,
        subtitle: String? = nil,
        style: UIAlertAction.Style = .default,
        actionButtonImage: MavenImage.ImageName3? = nil,
        actionButtonImageHighlighted: MavenImage.ImageName3? = nil
    ) {
        self.imageNormal = imageNormal
        self.imageHighlighted = imageHighlighted
        self.title = option.rawValue
        self.subtitle = subtitle
        self.style = style
        self.actionButtonImage = actionButtonImage
        self.actionButtonImageHighlighted = actionButtonImageHighlighted
        self.option = option
    }
}

class ListOptionsViewModel: ListOptionsViewModelProtocol {
    // MARK: - Init

    init(
        categorySortStyle: List.CategorySortStyle?,
        itemSortStyle: List.ItemSortStyle?
    ) {
        self.categorySortStyle = categorySortStyle
        self.itemSortStyle = itemSortStyle
    }

    // MARK: - Private properties

    private let categorySortStyle: List.CategorySortStyle?

    private let itemSortStyle: List.ItemSortStyle?

    // MARK: - Public properties

    var collectionViewDataSource: [ListOptionData] {
        [
            ListOptionData(
                option: .details,
                imageNormal: theme.isLight ? .infoBlack : .infoWhite,
                imageHighlighted: .infoHighlighted),

            ListOptionData(
                option: .rename,
                imageNormal: theme.isLight ? .penBlack : .penWhite,
                imageHighlighted: .penHighlighted),

            ListOptionData(
                option: .remove,
                imageNormal: theme.isLight ? .trash : .trash,
                imageHighlighted: .trashHighlighted,
                style: .destructive)
        ]
    }

    var tableViewDataSource: [ListOptionData] {
        [
            ListOptionData(
                option: .send,
                imageNormal: theme.isLight ? .sendBlack : .sendWhite,
                subtitle: "BETA",
                actionButtonImage: .questionMarkBlueGray,
                actionButtonImageHighlighted: .questionMarkHighlighted),

            ListOptionData(
                option: .categorySorting,
                imageNormal: theme.isLight ? .categorySorting : .categorySortingDark,
                subtitle: categorySortStyle?.toString
            ),

            ListOptionData(
                option: .configureItemSortOrder,
                imageNormal: theme.isLight ? .itemSortingBlack : .itemSortingWhite,
                subtitle: itemSortStyle?.toString
            )
        ]
    }

    var tableViewCellHeight: CGFloat = 46

    var theme: MavenThemeProtocol = MavenTheme.shared

    weak var viewControllerDelegate: ListOptionsViewModelViewControllerDelegate?

    // MARK: - Public methods

    func collectionViewNumberOfItems(inSection section: Int) -> Int {
        collectionViewDataSource.count
    }

    func tableViewNumberOfRows(inSection section: Int) -> Int {
        tableViewDataSource.count
    }

    func rowSelected(at indexPath: IndexPath) {
        let listOptionData = tableViewDataSource[indexPath.row]
        viewControllerDelegate?.listOptionsViewModel(
            self,
            optionSelected: listOptionData.option)
    }

    func getListOptionsViewCellViewModel(
        at indexPath: IndexPath
    ) -> ListOptionViewCellViewModelProtocol {
        let listOptionData = collectionViewDataSource[indexPath.row]
        return ListOptionViewCellViewModel(
            listOptionData: listOptionData
        )
    }

    func getListOptionTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> ListOptionViewCellViewModelProtocol {
        let listOptionData = tableViewDataSource[indexPath.row]
        return ListOptionViewCellViewModel(
            listOptionData: listOptionData
        )
    }

    func getAboutSendViaListMavenViewModel() -> CustomTableViewModelProtocol {
        AboutSendViaListMavenViewModel()
    }
}
