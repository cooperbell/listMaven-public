import Foundation

protocol MavenUserDefaultsProtocol {
    func getObject(
        forKey key: MavenUserDefaults.Key
    ) -> Any?

    func getBool(
        forKey key: MavenUserDefaults.Key
    ) -> Bool

    func getBool(
        forKey key: String
    ) -> Bool

    func setObject(
        _ value: Any?,
        forKey key: MavenUserDefaults.Key
    )

    func setObject(
        _ value: Any?,
        forKey key: String
    )
}

class MavenUserDefaults: MavenUserDefaultsProtocol, MavenLoggerProtocol {
    // MARK: - Private properties

    private let userDefaults = UserDefaults.standard

    // MARK: - Public methods

    func getObject(
        forKey key: MavenUserDefaults.Key
    ) -> Any? {
        log(.debug, message: "Retrieving object from key: \(key.rawValue)")
        return userDefaults.object(forKey: key.rawValue)
    }

    func getBool(
        forKey key: MavenUserDefaults.Key
    ) -> Bool {
        log(.debug, message: "Retrieving boolean from key: \(key.rawValue)")
        return userDefaults.bool(forKey: key.rawValue)
    }

    func getBool(
        forKey key: String
    ) -> Bool {
        return userDefaults.bool(forKey: key)
    }

    func setObject(
        _ value: Any?,
        forKey key: MavenUserDefaults.Key
    ) {
        log(.debug, message: "Setting value: \(value ?? "nil") for key: \(key.rawValue)")
        userDefaults.set(value, forKey: key.rawValue)
    }

    func setObject(
        _ value: Any?,
        forKey key: String
    ) {
        userDefaults.set(value, forKey: key)
    }

    // MARK: - Keys Enum

    enum Key: String {
        case appSessionCount
        case userName
        case savedVersion
        case onboardingCompleted
        case itemHistoryMigrationCompleted
        case itemAddCount
        case dateOfLastReviewRequest
        case categoryMergeCompleted
        case sendViaListMavenIntro
        case sessionType
        case userRequestedTheme
        case firstAppOpenOccurred
        case whatsNewv21Shown
        case mergeLocalDataToRealmCompleted
        case hasPromptedForLocalDataMerge
        case itemSortingDefault
        case categorySortingDefault
        case allowedRealmClients

        func appending(_ str: String) -> String {
            self.rawValue + "_" + str
        }
    }
}
