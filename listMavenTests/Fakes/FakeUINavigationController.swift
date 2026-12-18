import UIKit

@testable import listMaven

class FakeUINavigationController: UINavigationController {
    var pushViewControllerCapturedViewController: UIViewController?
    var pushViewControllerCapturedAnimatedParam: Bool?
    
    override func pushViewController(
        _ viewController: UIViewController,
        animated: Bool
    ) {
        pushViewControllerCapturedViewController = viewController
        pushViewControllerCapturedAnimatedParam = animated
    }
    
    var popViewControllerCalled = false
    var popViewControllerCapturedAnimatedParam: Bool?
    var popViewControllerStubReturn: UIViewController?

    override func popViewController(
        animated: Bool
    ) -> UIViewController?  {
        popViewControllerCalled = true
        popViewControllerCapturedAnimatedParam = animated
        return popViewControllerStubReturn
    }
    
    var popToRootViewControllerCalled = false
    var popToRootViewControllerCapturedAnimatedParam: Bool?
    var popToRootViewControllerStubReturn: [UIViewController]?

    override func popToRootViewController(
        animated: Bool
    ) -> [UIViewController]? {
        popToRootViewControllerCalled = true
        popToRootViewControllerCapturedAnimatedParam = animated
        return popToRootViewControllerStubReturn
    }
    
    var dismissCalled = false
    var dismissCapturedAnimatedParam: Bool?
    var dismissStubCompletion = false
    
    override func dismiss(
        animated: Bool,
        completion: (() -> Void)? = nil
    ) {
        dismissCapturedAnimatedParam = animated
        dismissCalled = true
        if dismissStubCompletion {
            completion?()
        }
    }

    var presentCapturedViewControllerParam: UIViewController?
    var presentCapturedAnimatedParam: Bool?
    var presentStubCompletion = false

    override func present(
        _ viewController: UIViewController,
        animated: Bool,
        completion: (() -> Void)? = nil
    ) {
        presentCapturedViewControllerParam = viewController
        presentCapturedAnimatedParam = animated
        if presentStubCompletion {
            completion?()
        }
//        let nav = viewControllerToPresent as! UINavigationController
//        capturedPresentedViewController = nav.viewControllers[0]
    }
}
