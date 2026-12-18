import UIKit

@testable import listMaven

class FakeControllerPresenter: ControllerPresenterProtocol {
    var capturedPresentedController: UIViewController?
    var capturedAnimated: Bool?
    var capturedPresentedFromController: UIViewController?
    var capturedCompletion: (() -> Void)?

    func present(
        _ controller: UIViewController,
        animated: Bool,
        from: UIViewController,
        completion: (() -> Void)?
    ) {
        self.capturedPresentedController = controller
        self.capturedAnimated = animated
        self.capturedPresentedFromController = from
        self.capturedCompletion = completion
    }

    var dismissCalled: Bool?

    func dismiss(animated: Bool, from: UIViewController) {}

    func dismiss(
        animated: Bool,
        from: UIViewController,
        completion: (() -> Void)?
    ) {
        dismissCalled = true
    }
}
