import Foundation
import UIKit

class ConfirmLogoutViewModel: ConfirmCancelOptionsViewModel {
    // MARK: - Init

    init() {
        super.init(
            title: "Log out",
            subtitle: "Are you sure you want to log out?",
            confirmButtonTitle: "Log out")

        actionButtonDelegate = self
    }

    // MARK: - Public properties

    var sessionManager: SessionManagerProtocol? = SessionManager.shared
}

// MARK: - ActionButtonTableViewCellViewModelDelegate

extension ConfirmLogoutViewModel: ActionButtonTableViewCellViewModelDelegate {
    func actionButtonTableViewCellViewModelActionButtonTapped(
        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
        withTag tag: Int?
    ) {
        switch tag {
        case RowType.cancelButton.hashValue:
            viewControllerDelegate?.bottomCardModalViewModelDismissSelf(self, completion: nil)
        case RowType.confirmButton.hashValue:
            toggleLoadingAnimation(true)
            sessionManager?.logOutUser { error in
                self.toggleLoadingAnimation(false) {
                    self.showErrorIfNeeded(error)
                }
            }
        default:
            return
        }
    }
}
