import Foundation
import UIKit

@testable import listMaven

class FakeMavenSelectionFeedbackGenerator: MavenSelectionFeedbackGeneratorProtocol {
    var selectionChangedCalled = false
    
    func selectionChanged() {
        selectionChangedCalled = true
    }
}
