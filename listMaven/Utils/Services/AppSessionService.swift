import Foundation

protocol AppSessionServiceProtocol {
    static var shared: AppSessionServiceProtocol { get set }
    var totalAppSessions: Int { get }
    var firstAppOpenOccurred: Bool { get }
    var userDefaults: MavenUserDefaultsProtocol { get set }

    func recordAppSession()
}

class AppSessionService: AppSessionServiceProtocol {
    // MARK: - Static properties

    static var shared: AppSessionServiceProtocol = AppSessionService()

    // MARK: - Private properties

    private init(userDefaults: MavenUserDefaultsProtocol = MavenUserDefaults()) {
        self.userDefaults = userDefaults
    }

    // MARK: - Public properties

    var totalAppSessions: Int {
        guard
            let appSessionCount = userDefaults.getObject(forKey: .appSessionCount) as? Int
        else {
            let count = 0
            userDefaults.setObject(count, forKey: .appSessionCount)
            return count
        }

        return appSessionCount
    }

    var firstAppOpenOccurred: Bool {
        userDefaults.getObject(forKey: .firstAppOpenOccurred) as? Bool ?? false
    }

    var userDefaults: MavenUserDefaultsProtocol

    // MARK: - Public methods

    func recordAppSession() {
        let appSessionCount = totalAppSessions + 1
        userDefaults.setObject(appSessionCount, forKey: .appSessionCount)
        updateFirstAppOpenOccurredFlagIfNeeded(appSessionCount)
    }

    // MARK: - Private methods

    private func updateFirstAppOpenOccurredFlagIfNeeded(_ appSessionCount: Int) {
        guard
            appSessionCount > 1,
            !firstAppOpenOccurred
        else {
            return
        }

        userDefaults.setObject(true, forKey: .firstAppOpenOccurred)
    }
}
