import UIKit
import NVActivityIndicatorView
import Toast_Swift

class MavenSpinnerViewController: BaseUIViewController {
    // MARK: - Outlets

    @IBOutlet weak var dimmerView: UIView!

    // MARK: - Public properties

    var controllerPresenter: ControllerPresenterProtocol = ControllerPresenter()

    // MARK: - Lifecycle methods

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        view.makeToastActivity(.center)
    }

    // MARK: - Setup Methods

    private func setup() {
        dimmerView.alpha = 0.0
    }

    // MARK: - Public Methods

    func dismiss(
        delay: Double = 0.0,
        completion: (() -> Void)? = nil
    ) {
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            self.view.hideToastActivity()
            self.controllerPresenter.dismiss(animated: false, from: self) {
                completion?()
            }
        }
    }
}
