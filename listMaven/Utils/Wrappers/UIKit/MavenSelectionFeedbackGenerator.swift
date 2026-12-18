import UIKit

protocol MavenSelectionFeedbackGeneratorProtocol {
    func selectionChanged()
}

class MavenSelectionFeedbackGenerator: MavenSelectionFeedbackGeneratorProtocol {
    // MARK: - Private properties

    private let generator = UISelectionFeedbackGenerator()

    // MARK: - Public methods

    func selectionChanged() {
        generator.prepare()
        generator.selectionChanged()
    }
}
