import Foundation

@testable import listMaven

class FakeMavenTheme: MavenThemeProtocol {
    static var shared: MavenThemeProtocol = FakeMavenTheme()
    
    var userRequestedTheme: ThemeStyle = .matchSystem
    
    var theme: Theme = .light
    
    var stubIsLight: Bool?

    var isLight: Bool {
        stubIsLight ?? true
    }
    
    var notificationCenter: MavenNotificationCenterProtocol = FakeMavenNotificationCenter()
    
    var mavenUtils: MavenUtilsProtocol = FakeMavenUtils()
    
    var mavenUserDefaults: MavenUserDefaultsProtocol = FakeMavenUserDefaults()
    
    var updateThemeCapturedThemeParam: ThemeStyle?

    func updateTheme(
        to userRequestedTheme: ThemeStyle
    ) {
        updateThemeCapturedThemeParam = userRequestedTheme
    }
}
