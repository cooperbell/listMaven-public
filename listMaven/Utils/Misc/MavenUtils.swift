import Foundation
import UIKit

protocol MavenUtilsProtocol {
    func getCurrentDate() -> Date
    func generateUUIDString() -> String
    func getUserInterfaceStyle() -> UIUserInterfaceStyle
    func getSafeAreaBottomHeight() -> CGFloat
}

// TODO: Make singleton

class MavenUtils: MavenUtilsProtocol {
    // MARK: - Public methods

    func getCurrentDate() -> Date {
        Date()
    }

    func generateUUIDString() -> String {
        UUID().uuidString
    }

    func getUserInterfaceStyle() -> UIUserInterfaceStyle {
        UIScreen.main.traitCollection.userInterfaceStyle
    }

    func getSafeAreaBottomHeight() -> CGFloat {
        guard !UIApplication.shared.windows.isEmpty else {
            return 0.0
        }

        let window = UIApplication.shared.windows[0]
        return window.safeAreaInsets.bottom
    }

    // MARK: - Static methods

    static func getSafeAreaTopHeight() -> CGFloat {
        let window = UIApplication.shared.windows[0]
        return window.safeAreaInsets.top
    }

    static func getFullWindowHeight() -> CGFloat {
        UIScreen.main.bounds.height
    }

    static func getTopMostViewController() -> UIViewController? {
        let keyWindow = UIApplication.shared.windows.first { $0.isKeyWindow }
        guard var topController = keyWindow?.rootViewController else {
            return nil
        }

        while let presentedViewController = topController.presentedViewController {
            topController = presentedViewController
        }

        return topController
    }
}
