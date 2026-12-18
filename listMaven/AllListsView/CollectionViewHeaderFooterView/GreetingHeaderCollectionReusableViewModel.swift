import Foundation

protocol GreetingHeaderViewModelProtocol: AllListsViewModelHeaderViewDelegate {
    var greetingText: String { get }
    var titleText: String { get set }
    var viewControllerDelegate: GreetingHeaderCollectionReusableViewModelViewControllerDelegate? { get set }
}

protocol GreetingHeaderViewModelViewControllerDelegate: AnyObject {
    func greetingHeaderViewModelUpdateLabels(
        _ greetingHeaderViewModel: GreetingHeaderViewModel
    )

    func greetingHeaderViewModel(
        _ greetingHeaderViewModel: GreetingHeaderViewModel,
        animateSpinnerView: Bool
    )
}

class GreetingHeaderViewModel: GreetingHeaderViewModelProtocol {
    // MARK: - Init

    init(
        userName: String?,
        titleText: String
    ) {
        self.userName = userName
        self.titleText = titleText
    }

    // MARK: - Private properties

    private var userName: String?

    // MARK: - Public properties

    var greetingText: String {
        var message = ""
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:
            message = "Good morning"
        case 12..<18:
            message = "Good afternoon"
        case 18..<24:
            message = "Good evening"
        default:
            message = "Hello"
        }
        if let userName = userName, !userName.isEmpty {
            message.append(", \(userName)")
        }

        return message
    }

    var titleText: String

    weak var viewControllerDelegate: GreetingHeaderCollectionReusableViewModelViewControllerDelegate?
}

extension GreetingHeaderViewModel: AllListsViewModelHeaderViewDelegate {
    func allListsViewModelUpdateLabels(
        _ allListsViewModel: AllListsViewModel,
        userName: String?,
        title: String
    ) {
        self.userName = userName
        titleText = title

        viewControllerDelegate?.greetingHeaderCollectionReusableViewModelUpdateLabels(self)
    }

    func allListsViewModel(
        _ allListsViewModel: AllListsViewModel,
        animateSpinnerView: Bool
    ) {
        viewControllerDelegate?.greetingHeaderCollectionReusableViewModel(self, animateSpinnerView: animateSpinnerView)
    }
}
