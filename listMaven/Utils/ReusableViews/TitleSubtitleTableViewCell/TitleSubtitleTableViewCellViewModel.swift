import Foundation

protocol TitleSubtitleTableViewCellViewModelProtocol {
    var titleText: String { get }
    var subtitleText: String? { get }
    var maskedCorners: MaskedCorners? { get set }
    var showBottomSeparator: Bool { get }
}

class TitleSubtitleTableViewCellViewModel: TitleSubtitleTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        title: String,
        subtitle: String?,
        maskedCorners: MaskedCorners? = nil
    ) {
        self.titleText = title
        self.subtitleText = subtitle
        self.maskedCorners = maskedCorners
    }

    // MARK: - Public properties

    var titleText: String

    var subtitleText: String?

    var maskedCorners: MaskedCorners?

    var showBottomSeparator: Bool {
        maskedCorners == nil || maskedCorners == .top
    }
}
