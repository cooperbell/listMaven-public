import Foundation

protocol AppInfoTableViewCellViewModelProtocol {
    var logoImageName: ImageName { get }
    var versionText: String { get }
    var companyNameText: String { get }
}

class AppInfoTableViewCellViewModel: AppInfoTableViewCellViewModelProtocol {
    // MARK: - Public Properties

    var logoImageName: ImageName {
        .fullLogo
    }

    var versionText: String {
        let prefix = "Version"
        var suffix: String

        if let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String {
            suffix = " \(version)"
        } else {
            suffix = " 2"
        }

        return prefix + suffix
    }

    var companyNameText: String {
        "Columbia Applications, LLC"
    }

    var theme: MavenThemeProtocol = MavenTheme.shared
}
