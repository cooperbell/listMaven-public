import Foundation

protocol DraggableCategoryTableViewCellViewModelProtocol {
    var title: String { get }
    var categoryImageName: ImageName { get }
}

class DraggableCategoryTableViewCellViewModel: DraggableCategoryTableViewCellViewModelProtocol {
    init(category: Category) {
        self.category = category
    }

    private var category: Category

    var title: String {
        category.displayName ?? "Category"
    }

    var categoryImageName: ImageName {
        category.getAssociatedImageName()
    }
}
