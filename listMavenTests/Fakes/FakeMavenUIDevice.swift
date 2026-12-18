import Foundation

@testable import listMaven

class FakeMavenUIDevice: MavenUIDeviceProtocol {
    var clientID: String?
    
    var stubIsSmallerThan55Inch: Bool?

    var isSmallerThan55Inch: Bool {
        stubIsSmallerThan55Inch ?? false
    }
    
    var stubIsSmallerThan47Inch: Bool?

    var isSmallerThan47Inch: Bool {
        stubIsSmallerThan47Inch ?? false
    }
}
