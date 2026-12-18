import Foundation

@testable import listMaven

class FakeAppSessionService: AppSessionServiceProtocol {
    static var shared: AppSessionServiceProtocol = FakeAppSessionService()
    
    var stubTotalAppSessions: Int?

    var totalAppSessions: Int {
        stubTotalAppSessions ?? 0
    }
    
    var stubFirstAppOpenOccurred: Bool?

    var firstAppOpenOccurred: Bool {
        stubFirstAppOpenOccurred ?? false
    }
    
    var userDefaults: MavenUserDefaultsProtocol = FakeMavenUserDefaults()
    
    var recordAppSessionCalled = false

    func recordAppSession() {
        recordAppSessionCalled = true
    }
}
