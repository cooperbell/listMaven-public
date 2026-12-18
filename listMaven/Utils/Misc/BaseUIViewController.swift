import Foundation
import UIKit

protocol BaseUIViewControllerDelegate: AnyObject {
    func baseUIViewControllerTimeoutReached(
        _ baseUIViewController: BaseUIViewController
    )
}

class BaseUIViewController: TrackedViewController {
    // MARK: - Private Properties

    private var screenTimeoutMinutesDefault: Double = 6

    // MARK: - Public Properties

    var screenTimeoutMinutes: Double?

    var timeEnteredBackground: Date?

    var appWillEnterForegroundBlock: (() -> Void)?

    var overrideTimeoutReachedBlock: (() -> Void)?

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    var theme: MavenThemeProtocol = MavenTheme.shared

    override var preferredStatusBarStyle: UIStatusBarStyle {
        theme.isLight ? .darkContent : .lightContent
    }

    weak var timeoutDelegate: BaseUIViewControllerDelegate?

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        registerObservers()
    }

    // MARK: - Private functions

    private func registerObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appWillEnterToForeground),
            name: UIApplication.willEnterForegroundNotification,
            object: nil)

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appMovedToBackground),
            name: UIApplication.didEnterBackgroundNotification,
            object: nil)
    }

    // MARK: - Callbacks

    @objc func appWillEnterToForeground() {
        appWillEnterForegroundBlock?()
        guard
            let timeAppEnteredBackground = timeEnteredBackground,
            timeAppEnteredBackground.isLongerThan(minutes: screenTimeoutMinutes ?? screenTimeoutMinutesDefault)
        else {
            return
        }

        if let overrideTimeoutReachedBlock = overrideTimeoutReachedBlock {
            overrideTimeoutReachedBlock()
            return
        }

        dismissAllPresentedViews()
        isPresented ? dismissSelf() : popSelf()
        timeoutDelegate?.baseUIViewControllerTimeoutReached(self)
    }

    @objc func appMovedToBackground() {
        timeEnteredBackground = Date()
    }
}
