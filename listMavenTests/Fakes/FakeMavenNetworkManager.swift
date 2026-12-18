import Foundation

@testable import listMaven

class FakeMavenNetworkManager: MavenNetworkManagerProtocol {
    static var shared: MavenNetworkManagerProtocol = FakeMavenNetworkManager()
    
    var stubIsNetworkConnected: Bool?

    var isNetworkConnected: Bool {
        stubIsNetworkConnected ?? false
    }
}
