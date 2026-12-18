import Foundation
import UIKit

protocol MavenThemeProtocol {
    static var shared: MavenThemeProtocol { get set }
    var userRequestedTheme: ThemeStyle { get set }
    var theme: Theme { get set }
    var isLight: Bool { get }
    var mavenUserDefaults: MavenUserDefaultsProtocol { get set }
    var notificationCenter: MavenNotificationCenterProtocol { get set }
    var mavenUtils: MavenUtilsProtocol { get set }

    func updateTheme(to userRequestedTheme: ThemeStyle)
}

enum Theme: String, CaseIterable {
    case light
    case dark
}

enum ThemeStyle: Int, CaseIterable {
    case light
    case dark
    case matchSystem

    var toString: String {
        switch self {
        case .light:
            return "Light"
        case .dark:
            return "Dark"
        case .matchSystem:
            return "Match System"
        }
    }
}

class MavenTheme: MavenThemeProtocol {
    // MARK: - Static Properties

    static var shared: MavenThemeProtocol = MavenTheme()

    // MARK: - Init

    private init() {
        self.userRequestedTheme = storedUserRequestedTheme
        setTheme()
        registerObservers()
    }

    private func registerObservers() {
        notificationCenter.addObserver(
            self,
            selector: #selector(applicationWillEnterForeground),
            name: .appWillEnterForeground,
            object: nil)
    }

    // MARK: - Private properties

    private var storedUserRequestedTheme: ThemeStyle {
        guard
            let themeRawValue = mavenUserDefaults.getObject(forKey: .userRequestedTheme) as? Int,
            let theme = ThemeStyle.init(rawValue: themeRawValue)
        else {
            let defaultTheme = ThemeStyle.matchSystem
            mavenUserDefaults.setObject(defaultTheme.rawValue, forKey: .userRequestedTheme)
            return defaultTheme
        }

        return theme
    }


    // MARK: - Public properties

    var theme: Theme = .dark

    var userRequestedTheme: ThemeStyle = .matchSystem

    var isLight: Bool {
        theme == .light
    }

    var mavenUserDefaults: MavenUserDefaultsProtocol = MavenUserDefaults()

    var notificationCenter: MavenNotificationCenterProtocol = MavenNotificationCenter()

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    // MARK: - Public methods

    func updateTheme(to userRequestedTheme: ThemeStyle) {
        mavenUserDefaults.setObject(userRequestedTheme.rawValue, forKey: .userRequestedTheme)
        self.userRequestedTheme = userRequestedTheme
        setTheme()
        notificationCenter.post(name: .themeUpdated, object: nil)
    }

    // MARK: - Private methods

    private func setTheme() {
        switch userRequestedTheme {
        case .light:
            theme = .light
        case .dark:
            theme = .dark
        case .matchSystem:
            theme = getThemeFromSystemTheme()
        }
    }

    private func getThemeFromSystemTheme() -> Theme {
        let userInterfaceStyle = mavenUtils.getUserInterfaceStyle()
        switch userInterfaceStyle {
        case .light:
            return .light
        case .dark, .unspecified:
            return .dark
        @unknown default:
            return .dark
        }
    }

    // MARK: - Callbacks

    @objc func applicationWillEnterForeground(_ notification: NSNotification) {
        guard
            userRequestedTheme == .matchSystem,
            theme != getThemeFromSystemTheme()
        else {
            return
        }

        setTheme()
        notificationCenter.post(name: .themeUpdated, object: nil)
    }
}
