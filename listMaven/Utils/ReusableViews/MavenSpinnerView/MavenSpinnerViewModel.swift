import Foundation

protocol MavenSpinnerViewModelProtocol {
    var titleText: String? { get set }
}

class MavenSpinnerViewModel: MavenSpinnerViewModelProtocol {
    // MARK: - Init

    init(title: String? = nil) {
        titleText = title
    }

    // MARK: - Public Properties

    var titleText: String?
}
