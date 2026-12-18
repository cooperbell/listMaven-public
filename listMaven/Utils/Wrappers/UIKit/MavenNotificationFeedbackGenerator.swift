import UIKit

protocol MavenNotificationFeedbackGeneratorProtocol {
    func notificationOccurred(_ type: UINotificationFeedbackGenerator.FeedbackType)
}

class MavenNotificationFeedbackGenerator: MavenNotificationFeedbackGeneratorProtocol {
    // MARK: - Public properties

    let generator = UINotificationFeedbackGenerator()

    // MARK: - Public methods

    func notificationOccurred(
        _ type: UINotificationFeedbackGenerator.FeedbackType
    ) {
        generator.notificationOccurred(type)
    }
}
