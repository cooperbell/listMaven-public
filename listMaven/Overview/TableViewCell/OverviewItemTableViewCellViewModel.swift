import Foundation

protocol OverviewItemTableViewCellViewModelProtocol {
    var imageName: ImageName { get set }
    var title: String { get set }
    var subtitle: String { get set }
}

class OverviewItemTableViewCellViewModel: OverviewItemTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        imageName: ImageName,
        title: String,
        subtitle: String
    ) {
        self.imageName = imageName
        self.title = title
        self.subtitle = subtitle
    }

    // MARK: - Public Properties

    var imageName: ImageName

    var title: String

    var subtitle: String
}
