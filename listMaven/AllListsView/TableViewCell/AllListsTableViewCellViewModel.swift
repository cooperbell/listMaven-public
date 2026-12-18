import Foundation
import UIKit

protocol AllListsTableViewCellViewModelProtocol {
    var listNameText: String { get }
    var itemCountText: String? { get }
    var itemsPreviewText: String { get }
    var removeButtonImage: UIImage? { get }
    var mavenImage: MavenImageProtocol { get set }
}

class AllListsTableViewCellViewModel: AllListsTableViewCellViewModelProtocol {
    // MARK: - Init

    init(list: List) {
        self.list = list
    }

    // MARK: - Private Properties

    private let list: List

    // MARK: - Public Properties

    var listNameText: String {
        list.name ?? "List"
    }

    var itemCountText: String? {
        list.visibleItems.count.asString
    }

    var itemsPreviewText: String {
        let items = list.visibleItems
        return items.isNotEmpty ? items.namesFormatted : "No items"
    }

    var removeButtonImage: UIImage? {
        mavenImage.get(.trash)
    }

    var mavenImage: MavenImageProtocol = MavenImage()
}
