import Foundation
import UIKit

class ConfirmRemoveAccountViewModel: ConfirmCancelOptionsViewModel {
    // MARK: - Init

    init() {
        super.init(
            title: "Remove your account",
            subtitle: "This action cannot be undone.",
            confirmButtonTitle: "Yes, remove my account")

        titleColor = .white
        confirmButtonBackgroundColor = .destructive
        confirmButtonHighlightedColor = .destructiveHighlighted
        actionButtonDelegate = self
    }

    // MARK: - Public properties

    var sessionManager: SessionManagerProtocol? = SessionManager.shared
}

// MARK: - ActionButtonTableViewCellViewModelDelegate

extension ConfirmRemoveAccountViewModel: ActionButtonTableViewCellViewModelDelegate {
    func actionButtonTableViewCellViewModelActionButtonTapped(
        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
        withTag tag: Int?
    ) {
        switch tag {
        case RowType.cancelButton.hashValue:
            viewControllerDelegate?.bottomCardModalViewModelDismissSelf(self, completion: nil)
        case RowType.confirmButton.hashValue:
            toggleLoadingAnimation(true)
            sessionManager?.removeUser { error in
                self.toggleLoadingAnimation(false) {
                    self.showErrorIfNeeded(error)
                }
            }
        default:
            return
        }
    }
}
