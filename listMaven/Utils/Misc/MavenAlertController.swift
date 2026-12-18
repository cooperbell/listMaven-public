import Foundation
import UIKit

protocol MavenAlertControllerProtocol {
    func showOkayAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        completion: (() -> Void)?
    )

    func showConfirmCancelAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        completion: @escaping (Bool) -> Void
    )

    func showMultiOptionAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        options: [AlertOption]
    )

    func showNumericTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        defaultValue: Int?,
        completion: @escaping (Int?) -> Void
    )

    func showTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        defaultText: String?,
        completion: @escaping (String?) -> Void
    )

    func showTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        configurationHandler: @escaping (UITextField) -> Void,
        completion: @escaping (String?) -> Void
    )

    func showActionSheet(
        from vc: UIViewController,
        title: String?,
        actions: [UIAlertAction]
    )
}

struct AlertOption {
    let title: String
    let completion: () -> Void
}

class MavenAlertController: MavenAlertControllerProtocol {
    // MARK: - Public properties

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Public Methods

    func showOkayAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        completion: (() -> Void)?
    ) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert)

        let okayAction = UIAlertAction(title: "Okay", style: .default) { _ in
            completion?()
        }

        alert.addAction(okayAction)

        presentAlert(alert, from: vc)
    }

    func showConfirmCancelAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        completion: @escaping (Bool) -> Void
    ) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert)

        let okayAction = UIAlertAction(title: "Yes", style: .default) { _ in
            completion(true)
        }

        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel) { _ in
            completion(false)
        }

        alert.addAction(okayAction)
        alert.addAction(cancelAction)

        presentAlert(alert, from: vc)
    }

    func showMultiOptionAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        options: [AlertOption]
    ) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert)

        var actions = options.map { option in
            UIAlertAction(title: option.title, style: .default) { _ in
                option.completion()
            }
        }

        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        actions.append(cancelAction)

        actions.forEach {
            alert.addAction($0)
        }

        presentAlert(alert, from: vc)
    }

    func showNumericTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        defaultValue: Int?,
        completion: @escaping (Int?) -> Void
    ) {
        let config: (UITextField) -> Void = { textField in
            textField.returnKeyType = .done
            textField.enablesReturnKeyAutomatically = true
            textField.keyboardType = .numberPad
            textField.text = defaultValue?.asString
        }

        buildAndShowTextfieldAlert(
            from: vc,
            title: title,
            message: message,
            configurationHandler: config) { completion($0?.asInt) }
    }

    func showTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        defaultText: String?,
        completion: @escaping (String?) -> Void
    ) {
        let config: (UITextField) -> Void = { textField in
            textField.returnKeyType = .done
            textField.enablesReturnKeyAutomatically = true
            textField.autocapitalizationType = .words
            textField.text = defaultText
        }

        buildAndShowTextfieldAlert(
            from: vc,
            title: title,
            message: message,
            configurationHandler: config) { completion($0) }
    }

    func showTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        configurationHandler: @escaping (UITextField) -> Void,
        completion: @escaping (String?) -> Void
    ) {
        buildAndShowTextfieldAlert(
            from: vc,
            title: title,
            message: message,
            configurationHandler: configurationHandler) { completion($0) }
    }

    func showActionSheet(
        from vc: UIViewController,
        title: String?,
        actions: [UIAlertAction]
    ) {
        let alert = UIAlertController(
            title: title,
            message: nil,
            preferredStyle: .actionSheet)

        actions.forEach { alert.addAction($0) }

        let dismissAction = UIAlertAction(
            title: "Dismiss",
            style: .cancel,
            handler: nil)
        dismissAction.setTitleTextColor(colors.get(.labelPrimary))

        alert.addAction(dismissAction)

        presentAlert(alert, from: vc)
    }

    // MARK: - Private properties

    private func buildAndShowTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String? = nil,
        configurationHandler: @escaping (UITextField) -> Void,
        completion: @escaping (String?) -> Void
    ) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert)

        alert.addTextField(configurationHandler: configurationHandler)

        let okayAction = UIAlertAction(title: "Done", style: .default) { _ in
            let textField = alert.textFields?[0]
            if let newName = textField?.text {
                completion(newName)
            }
        }

        alert.addAction(okayAction)

        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        alert.addAction(cancelAction)

        presentAlert(alert, from: vc)
    }

    private func presentAlert(
        _ alert: UIViewController,
        from vc: UIViewController
    ) {
        controllerPresenter.present(
            alert,
            animated: true,
            from: vc,
            completion: nil)
    }
}
