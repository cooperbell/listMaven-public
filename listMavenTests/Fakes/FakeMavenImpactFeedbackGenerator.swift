import UIKit

@testable import listMaven

class FakeMavenImpactFeedbackGenerator: MavenImpactFeedbackGeneratorProtocol {
    var generateImpactFeedbackCapturedStyleParam: UIImpactFeedbackGenerator.FeedbackStyle?
    
    func generate(
        style: UIImpactFeedbackGenerator.FeedbackStyle
    ) {
        generateImpactFeedbackCapturedStyleParam = style
    }
}
