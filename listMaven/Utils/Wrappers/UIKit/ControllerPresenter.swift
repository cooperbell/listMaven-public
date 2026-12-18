import UIKit

protocol ControllerPresenterProtocol {
    func present(
        _ controller: UIViewController,
        animated: Bool,
        from: UIViewController,
        completion: (() -> Void)?
    )

    func dismiss(
        animated: Bool,
        from: UIViewController
    )

    func dismiss(
        animated: Bool,
        from: UIViewController,
        completion: (() -> Void)?
    )
}

class ControllerPresenter: ControllerPresenterProtocol {
    // MARK: - Init methods

    public init() { }

    // MARK: - Public methods

    func present(
        _ controller: UIViewController,
        animated: Bool,
        from view: UIViewController,
        completion: (() -> Void)?
    ) {
        view.present(controller, animated: animated, completion: completion)
    }

    func dismiss(
        animated: Bool,
        from view: UIViewController
    ) {
        dismiss(animated: animated, from: view, completion: nil)
    }

    func dismiss(
        animated: Bool,
        from view: UIViewController,
        completion: (() -> Void)?
    ) {
        view.dismiss(animated: animated, completion: completion)
    }
}
