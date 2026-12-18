import Foundation
import Network

protocol MavenNetworkManagerProtocol {
    static var shared: MavenNetworkManagerProtocol { get set }
    var isNetworkConnected: Bool { get }
}

class MavenNetworkManager: MavenNetworkManagerProtocol {
    // MARK: - Static Properties

    static var shared: MavenNetworkManagerProtocol = MavenNetworkManager()

    // MARK: - Init

    private init() {
        observeNWPathUpdates()
    }

    // MARK: - Private Properties

    private let monitor = NWPathMonitor()

    private var currentPathStatus: NWPath.Status?

    // MARK: - Public Properties

    var isNetworkConnected: Bool {
        currentPathStatus == .satisfied
    }

    // MARK: - Private methods

    private func observeNWPathUpdates() {
        monitor.pathUpdateHandler = { self.currentPathStatus = $0.status }

        let queue = DispatchQueue(label: "NWPathMonitor")
        monitor.start(queue: queue)
    }
}
