import UIKit

protocol TitleCheckmarkTableViewCellViewModelProtocol {
    var titleText: String { get set }
    var titleImageName: ImageName? { get set }
    var checkmarkImageName: ImageName? { get }
    var hideSeparator: Bool { get set }
}

class CategoryViewTableViewCellViewModel: TitleCheckmarkTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        categoryName: String,
        categoryImageName: ImageName,
        hideSeparator: Bool = false
    ) {
        titleText = categoryName
        self.titleImageName = categoryImageName
        self.hideSeparator = hideSeparator
    }

    // MARK: - Public properties

    var titleText: String

    var titleImageName: ImageName?

    var checkmarkImageName: ImageName?

    var hideSeparator: Bool
}
