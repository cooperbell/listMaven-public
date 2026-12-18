//
//  AppDelegate.swift
//  listMaven
//
//  Created by Cooper Bell on 8/10/20.
//  Copyright © 2020 Columbia. All rights reserved.
//

import UIKit
import RealmSwift
import Mixpanel
import Firebase
import GoogleSignIn

class AppDelegate: UIResponder, UIApplicationDelegate {
    // MARK: - Public Properties

    var window: UIWindow?

    let dynamicLinkService: DynamicLinkServiceProtocol = DynamicLinkService()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup Methods

    private func setup() {
        configureServices()
        setupWindow()
    }

    private func configureServices() {
        FirebaseApp.configure()
        MavenMixpanel.configure()
        MavenReviewRequesterService.configure()
        AppSessionService.shared.recordAppSession()
    }

    private func setupWindow() {
        window = UIWindow(frame: UIScreen.main.bounds)
        window?.rootViewController = getInitalViewController()
        setUserInterfaceStyle()
    }

    // MARK: - Public Methods

    func goToHomeView() {
        let allListsVC = createAllListsViewController()
        fadeToRootVC(allListsVC)
    }

    func goToWelcomeView() {
        let rootVC = createWelcomeViewController()
        fadeToRootVC(rootVC)
    }

    func setUserInterfaceStyle() {
        window?.overrideUserInterfaceStyle = MavenTheme.shared.isLight ? .light : .dark
    }

    // MARK: - Private methods

    private func getInitalViewController() -> UIViewController? {
        switch SessionManager.shared.sessionType {
        case .local, .signedIn:
            return createAllListsViewController()
        case .notSignedIn:
            return createWelcomeViewController()
        }
    }

    private func createAllListsViewController() -> UINavigationController? {
        guard let vc: AllListsViewController = UIStoryboard.instantiateTypedVC() else {
            return nil
        }

        let dataManagementService = DataManagementService()
        let allListsViewModel = AllListsViewModel(dataManagementService: dataManagementService)
        vc.viewModel = allListsViewModel
        let nav = UINavigationController(rootViewController: vc)
        nav.navigationBar.prefersLargeTitles = true
        nav.navigationBar.sizeToFit()
        nav.interactivePopGestureRecognizer?.delegate = nil
        let textAttributes = [
            NSAttributedString.Key.foregroundColor: colors.get(.labelPrimary),
            NSAttributedString.Key.font: MavenFonts.latoBold.withSize(20)!
        ]
        let largeTextAttributes = [
            NSAttributedString.Key.foregroundColor: colors.get(.labelPrimary),
            NSAttributedString.Key.font: MavenFonts.latoBold.withSize(32)!
        ]
        nav.navigationBar.titleTextAttributes = textAttributes
        nav.navigationBar.largeTitleTextAttributes = largeTextAttributes

        return nav
    }

    private func createWelcomeViewController() -> WelcomeViewController? {
        UIStoryboard.instantiateTypedVC()
    }

    private func fadeToRootVC(_ vc: UIViewController?) {
        DispatchQueue.main.async {
            if let window = self.window {
                window.rootViewController = vc
                UIView.transition(
                    with: window,
                    duration: 0.5,
                    options: [.transitionCrossDissolve],
                    animations: nil,
                    completion: nil)
            }
        }
    }

    // MARK: - Application Delegate

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        setup()
        return true
    }

    func application(
        _ application: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey: Any] = [:]
    ) -> Bool {
        var handled: Bool

        handled = GIDSignIn.sharedInstance.handle(url)

        if handled {
            return true
        }

        return self.application(
            application,
            open: url,
            sourceApplication: options[UIApplication.OpenURLOptionsKey.sourceApplication] as? String,
            annotation: "")
    }

    func application(
        _ application: UIApplication,
        continue userActivity: NSUserActivity,
        restorationHandler: @escaping ([UIUserActivityRestoring]?) -> Void
    ) -> Bool {
        guard let webpageURL = userActivity.webpageURL else {
            return false
        }

        let handled = DynamicLinks.dynamicLinks().handleUniversalLink(webpageURL) { dynamiclink, error in
            guard error == nil else {
                debugPrint("Error: \(String(describing: error))")
                return
            }

            guard let dynamicLinkUrl = dynamiclink?.url else {
                print("DynamicLink url malformed or missing")
                return
            }

            self.dynamicLinkService.handleLink(dynamicLinkUrl)
        }

        return handled
    }

    func application(
        _ application: UIApplication,
        open url: URL,
        sourceApplication: String?,
        annotation: Any
    ) -> Bool {
        if let dynamicLink = DynamicLinks.dynamicLinks().dynamicLink(fromCustomSchemeURL: url) {
            guard let dynamicLinkUrl = dynamicLink.url else {
                print("DynamicLink url malformed or missing")
                return false
            }
            goToHomeView() // vet
            dynamicLinkService.handleLink(dynamicLinkUrl)
            return true
        }
        return false
    }
}
