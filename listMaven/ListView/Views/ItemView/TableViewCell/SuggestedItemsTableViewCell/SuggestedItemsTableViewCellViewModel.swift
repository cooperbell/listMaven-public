import Foundation

protocol SuggestedItemsTableViewCellViewModelProtocol {
    var delegate: SuggestedItemsTableViewCellViewModelDelegate? { get set }

    func numberOfItemsInSection(_ section: Int) -> Int
    func getItemPropertiesViewCellViewModel(
        at indexPath: IndexPath
    ) -> ItemPropertyViewCellViewModelProtocol?
}

protocol SuggestedItemsTableViewCellViewModelDelegate: AnyObject {
    func suggestedItemsTableViewCellViewModel(
        _ suggestedItemsTableViewCellViewModel: SuggestedItemsTableViewCellViewModelProtocol,
        suggestedItemChosen: String
    )

    func suggestedItemsTableViewCellViewModel(
        _ suggestedItemsTableViewCellViewModel: SuggestedItemsTableViewCellViewModelProtocol,
        suggestedItemLongPressed: String
    )
}

class SuggestedItemsTableViewCellViewModel: SuggestedItemsTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        itemNames: [String],
        delegate: SuggestedItemsTableViewCellViewModelDelegate? = nil
    ) {
        dataSource = itemNames
        self.delegate = delegate
    }

    // MARK: - Private Properties

    private let dataSource: [String]

    // MARK: - Public Properties

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: SuggestedItemsTableViewCellViewModelDelegate?

    // MARK: - Public Methods

    func numberOfItemsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getItemPropertiesViewCellViewModel(
        at indexPath: IndexPath
    ) -> ItemPropertyViewCellViewModelProtocol? {
        let itemName = dataSource[indexPath.row]
        let hashId = itemName.hashValue
        let attrTitle = createAttrTitle(itemName: itemName)

        return ItemPropertyViewCellViewModel(
            hashId: hashId,
            attributedTitle: attrTitle,
            viewType: .filled,
            buttonHeight: .small,
            delegate: self)
    }

    private func createAttrTitle(itemName: String) -> NSAttributedString {
        NSAttributedString(
            string: itemName,
            attributes: [
                .foregroundColor: colors.get(.labelPrimary),
                .font: MavenFonts.latoMedium.withSize(16) as Any
            ])
    }

    private func getItemFromHash(_ hashId: Int) -> String? {
        dataSource.first { $0.hashValue == hashId }
    }
}

// MARK: - ItemPropertyViewCellViewModelDelegate

extension SuggestedItemsTableViewCellViewModel: ItemPropertyViewCellViewModelDelegate {
    func itemPropertyViewCellViewModelPropertyButtonTapped(
        _ itemPropertyViewCellViewModel: ItemPropertyViewCellViewModelProtocol,
        withHashId hashId: Int
    ) {
        guard let itemName = getItemFromHash(hashId) else {
            return
        }

        delegate?.suggestedItemsTableViewCellViewModel(self, suggestedItemChosen: itemName)
    }

    func itemPropertyViewCellViewModelPropertyButtonLongPressed(
        _ itemPropertyViewCellViewModel: ItemPropertyViewCellViewModelProtocol,
        withHashId hashId: Int
    ) {
        guard let itemName = getItemFromHash(hashId) else {
            return
        }

        delegate?.suggestedItemsTableViewCellViewModel(self, suggestedItemLongPressed: itemName)
    }
}
