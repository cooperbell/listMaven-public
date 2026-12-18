import UIKit

protocol MavenImpactFeedbackGeneratorProtocol {
    func generate(
        style: UIImpactFeedbackGenerator.FeedbackStyle
    )
}

class MavenImpactFeedBackGenerator: MavenImpactFeedbackGeneratorProtocol {
    // MARK: - Public methods

    func generate(
        style: UIImpactFeedbackGenerator.FeedbackStyle
    ) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.prepare()
        generator.impactOccurred()
    }
}
