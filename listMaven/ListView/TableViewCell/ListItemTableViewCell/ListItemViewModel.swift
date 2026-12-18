import Foundation
import UIKit

protocol ListItemViewModelProtocol {
    var checkmarkButtonImageName: ImageName { get }
    var listItemNameText: NSAttributedString { get }
    var listItemNameTextColor: MavenColor { get }
    var hideNotesLabel: Bool { get }
    var noteImageName: ImageName { get }
    var noteText: String { get }
    var noteTextColor: MavenColor { get }
    var hidePropertiesCollectionView: Bool { get }
    var delegate: ListItemViewModelDelegate? { get set }
    var viewControllerDelegate: ListItemViewModelViewControllerDelegate? { get set }

    func numberOfItemsInSection(_ section: Int) -> Int
    func getItemPropertiesViewCellViewModel(at indexPath: IndexPath) -> ItemPropertyViewCellViewModelProtocol?
    func checkedCircleButtonTapped()
}

protocol ListItemViewModelDelegate: AnyObject {
    func checkedCircleButtonTapped(
        _ self: ListItemViewModelProtocol,
        listItem: ListItem
    )
}

protocol ListItemViewModelViewControllerDelegate: AnyObject {
    func listItemViewModel(
        _ listItemViewModel: ListItemViewModelProtocol,
        updateCheckmarkImage: ImageName
    )
}

class ListItemViewModel: ListItemViewModelProtocol {
    // MARK: - Init

    init(
        listItem: ListItem,
        delegate: ListItemViewModelDelegate? = nil
    ) {
        self.listItem = listItem
        self.delegate = delegate
    }

    // MARK: - Private properties

    private var listItem: ListItem

    // MARK: - Public Properties

    var checkmarkButtonImageName: ImageName {
        (listItem.checked ?? false) ?
            .squircleCheckmarkGray :
            .squircleUnfilled
    }

    var listItemNameText: NSAttributedString {
        guard let listItemName = listItem.name else {
            return NSAttributedString(string: "Unknown")
        }

        guard let checked = listItem.checked else {
            return NSAttributedString(string: listItemName)
        }

        return checked ?
            listItemName.addStrikeThrough :
            NSAttributedString(string: listItemName)
    }

    var listItemNameTextColor: MavenColor {
        guard let checked = listItem.checked else {
            return .labelPrimary
        }

        return checked ? .labelTertiary : .labelPrimary
    }

    var hideNotesLabel: Bool {
        listItem.notes.isNilOrEmpty
    }

    var noteImageName: ImageName {
        guard let checked = listItem.checked else {
            return .notesSecondary
        }

        return checked ? .notesTertiary : .notesSecondary
    }

    var noteText: String {
        listItem.notes ?? ""
    }

    var noteTextColor: MavenColor {
        guard let checked = listItem.checked else {
            return .labelSecondary
        }

        return checked ? .labelTertiary : .labelSecondary
    }

    var hidePropertiesCollectionView: Bool {
        listItem.quantity == nil
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var mavenTheme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: ListItemViewModelDelegate?

    weak var viewControllerDelegate: ListItemViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func numberOfItemsInSection(_ section: Int) -> Int {
        listItem.quantity != nil ? 1 : 0
    }

    func getItemPropertiesViewCellViewModel(
        at indexPath: IndexPath
    ) -> ItemPropertyViewCellViewModelProtocol? {
        guard let quantity = listItem.quantity else {
            return nil
        }

        let titleColorName: MavenColor
        let imageName: ImageName
        let backgroundColorName: MavenColor

        if listItem.checked ?? false {
            titleColorName = .listViewItemPropTitleChecked
            imageName = .quantityListViewItemPropChecked
            backgroundColorName = .listViewItemPropBackgroundChecked
        } else {
            titleColorName = .labelPrimary
            imageName = .quantity
            backgroundColorName = .listViewItemPropBackgroundNormal
        }

        var quantityString = quantity.asFormattedString ?? quantity.asString
        if let quantityTypeName = listItem.quantityType?.name {
            quantityString += " \(quantityTypeName)"
        }

        let title = StringUtils.createImageTitleAttrText(
            image: mavenImage.get(imageName),
            imageSideLength: 15,
            title: quantityString,
            textColor: colors.get(titleColorName),
            font: MavenFonts.latoSemiBold.withSize(14),
            separatorSpaces: 2)

        return ItemPropertyViewCellViewModel(
            hashId: 1,
            attributedTitle: title,
            viewType: .filled,
            backgroundColor: backgroundColorName,
            buttonHeight: .small)
    }

    func checkedCircleButtonTapped() {
        let imageName: ImageName = (listItem.checked ?? false) ?
            .squircleUnfilled :
            .squircleCheckmarkGray
        viewControllerDelegate?.listItemViewModel(
            self,
            updateCheckmarkImage: imageName)

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.125) {
            self.delegate?.checkedCircleButtonTapped(
                self,
                listItem: self.listItem)
        }
    }
}
