import Foundation

class TitleCheckmarkTableViewCellViewModel: TitleCheckmarkTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        title: String,
        showCheckmark: Bool,
        hideSeparator: Bool = false
    ) {
        titleText = title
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
