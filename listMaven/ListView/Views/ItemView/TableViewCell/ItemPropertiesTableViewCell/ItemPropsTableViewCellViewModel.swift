import Foundation
import UIKit

protocol ItemPropsTableViewCellViewModelProtocol {
    var actionButtonState: ItemPropsTVCVMActionButtonState { get set }
    var actionButtonImageNormal: ImageName { get }
    var actionButtonImageDisabled: ImageName { get }
    var delegate: ItemPropsTableViewCellViewModelDelegate? { get set }
    var viewControllerDelegate: ItemPropsTableViewCellViewModelViewControllerDelegate? { get set }

    func numberOfItemsInSection(_ section: Int) -> Int
    func getItemPropsViewCellViewModel(
        at indexPath: IndexPath
    ) -> ItemPropertyViewCellViewModelProtocol?
    func addButtonTapped()
}

protocol ItemPropsTableViewCellViewModelDelegate: AnyObject {
    func itemPropsTableViewCellViewModel(
        _ itemPropsTableViewCellViewModel: ItemPropsTableViewCellViewModelProtocol,
        propertyButtonTapped: ItemProperty
    )

    func itemPropsTableViewCellViewModelAddButtonTapped(
        _ itemPropsTableViewCellViewModel: ItemPropsTableViewCellViewModelProtocol
    )
}

protocol ItemPropsTableViewCellViewModelViewControllerDelegate: AnyObject {
    func itemPropsTableViewCellViewModelUpdateAddButtonState(
        _ itemPropsTableViewCellViewModel: ItemPropsTableViewCellViewModelProtocol
    )
}

enum ItemPropsTVCVMActionButtonState {
    case enabled
    case disabled
    case hidden
}

enum ItemPropsTVCVMActionButtonContext {
    case add
    case save
}

class ItemPropsTableViewCellViewModel: ItemPropsTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        properties: [ItemProperty],
        userInteractionEnabled: Bool = true,
        actionButtonState: ItemPropsTVCVMActionButtonState,
        actionButtonContext: ItemPropsTVCVMActionButtonContext = .add,
        delegate: ItemPropsTableViewCellViewModelDelegate? = nil
    ) {
        self.properties = properties
        self.userInteractionEnabled = userInteractionEnabled
        self.actionButtonState = actionButtonState
        self.actionButtonContext = actionButtonContext
        self.delegate = delegate
    }

    // MARK: - Private properties

    private let properties: [ItemProperty]

    private let userInteractionEnabled: Bool

    private var dataSource: [ItemProperty] {
        properties.activeSortedFirst
    }

    private let actionButtonContext: ItemPropsTVCVMActionButtonContext

    // MARK: - Public properties

    var actionButtonState: ItemPropsTVCVMActionButtonState {
        didSet {
            viewControllerDelegate?.itemPropsTableViewCellViewModelUpdateAddButtonState(self)
        }
    }

    var actionButtonImageNormal: ImageName {
        actionButtonContext == .save ? .checkmarkSmallWhite : .plusSmallWhite
    }

    var actionButtonImageDisabled: ImageName {
        actionButtonContext == .save ? .checkmarkSmallGray : .plusSmallGray
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: ItemPropsTableViewCellViewModelDelegate?

    weak var viewControllerDelegate: ItemPropsTableViewCellViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func numberOfItemsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getItemPropsViewCellViewModel(
        at indexPath: IndexPath
    ) -> ItemPropertyViewCellViewModelProtocol? {
        guard let property = getProperty(atRow: indexPath.row) else {
            return nil
        }

        var hashId: Int
        var propertyData: ItemPropertyData

        switch property {
        case let .category(data):
            hashId = property.hashValue
            propertyData = data
        case let .quantity(data):
            hashId = property.hashValue
            propertyData = data
        }

        let viewType: ItemPropertyViewCellBackgroundViewType = propertyData.active ? .filled : .outlined
        let primaryColor: MavenColor = propertyData.active ? .labelPrimary : .textViewPlaceholder
        let attributedTitle = createAttritubedTitle(from: propertyData, textColor: primaryColor)

        return ItemPropertyViewCellViewModel(
            hashId: hashId,
            attributedTitle: attributedTitle,
            viewType: viewType,
            enabled: userInteractionEnabled,
            delegate: self)
    }

    func addButtonTapped() {
        delegate?.itemPropsTableViewCellViewModelAddButtonTapped(self)
    }

    // MARK: - Private Methods

    private func getProperty(atRow row: Int) -> ItemProperty? {
        guard dataSource.indices.contains(row) else {
            return nil
        }

        return dataSource[row]
    }

    private func createAttritubedTitle(
        from propertyData: ItemPropertyData,
        textColor: MavenColor
    ) -> NSAttributedString {
        let font = MavenFonts.latoBold.withSize(16)
        let image = mavenImage.get(propertyData.imageName)

        return StringUtils.createImageTitleAttrText(
            image: image,
            imageSideLength: 18,
            title: propertyData.title,
            textColor: colors.get(textColor),
            font: font,
            separatorSpaces: 2)
    }
}

// MARK: - ItemPropertyViewCellViewModelDelegate

extension ItemPropsTableViewCellViewModel: ItemPropertyViewCellViewModelDelegate {
    func itemPropertyViewCellViewModelPropertyButtonTapped(
        _ itemPropertyViewCellViewModel: ItemPropertyViewCellViewModelProtocol,
        withHashId hash: Int
    ) {
        guard
            let property = dataSource.first(where: { $0.hashValue == hash })
        else {
            return
        }

        delegate?.itemPropsTableViewCellViewModel(self, propertyButtonTapped: property)
    }

    func itemPropertyViewCellViewModelPropertyButtonLongPressed(
        _ itemPropertyViewCellViewModel: ItemPropertyViewCellViewModelProtocol,
        withHashId hashId: Int
    ) { }
}

// MARK: - ItemViewModelActionsRowViewModelDelegate

extension ItemPropsTableViewCellViewModel: ItemViewModelPropsRowViewModelDelegate {
    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        toggleActionButtonEnabled enabled: Bool
    ) {
        if actionButtonState != .hidden {
            actionButtonState = enabled ? .enabled : .disabled
        }
    }
}
