import Foundation

class ApplyCategoryViewTableViewCellViewModel: TitleCheckmarkTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        categoryName: String,
        categoryImageName: ImageName,
        showCheckmark: Bool,
        hideSeparator: Bool = false
    ) {
        titleText = categoryName
        self.titleImageName = categoryImageName
        self.showCheckmark = showCheckmark
        self.hideSeparator = hideSeparator
    }

    // MARK: - Private properties

    private var showCheckmark: Bool

    // MARK: - Public properties

    var titleText: String

    var titleImageName: ImageName?

    var checkmarkImageName: ImageName? {
        showCheckmark ? .squircleCheckmarkPrimary : nil
    }

    var hideSeparator: Bool
}
