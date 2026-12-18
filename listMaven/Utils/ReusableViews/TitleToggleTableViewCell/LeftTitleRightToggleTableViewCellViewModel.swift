import Foundation

protocol TitleToggleTableViewCellViewModelProtocol {
    var titleText: String { get set }
    var switchIsOn: Bool { get set }
    var hideTopSeparator: Bool { get set }
    var hideBottomSeparator: Bool { get set }
    var hideSpinnerView: Bool { get set }
}

class TitleToggleTableViewCellViewModel: TitleToggleTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        title: String,
        switchIsOn: Bool = false,
        showTopSeparatorView: Bool,
        showBottomSeparatorView: Bool
    ) {
        titleText = title
        self.switchIsOn = switchIsOn
        self.hideTopSeparator = !showTopSeparatorView
        self.hideBottomSeparator = !showBottomSeparatorView
        hideSpinnerView = true
    }

    // MARK: - Public properties

    var titleText: String

    var switchIsOn: Bool

    var hideTopSeparator: Bool

    var hideBottomSeparator: Bool

    var hideSpinnerView: Bool
}
