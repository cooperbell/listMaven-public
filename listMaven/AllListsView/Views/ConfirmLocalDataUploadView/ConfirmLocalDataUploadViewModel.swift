import Foundation
import UIKit

protocol ConfirmLocalDataUploadViewModelDelegate: AnyObject {
    func confirmLocalDataUploadViewModelConfirmButtonTapped(
        _ confirmLocalDataUploadViewModel: BottomCardModalViewModelProtocol,
        completion: @escaping () -> Void
    )
}

class ConfirmLocalDataUploadViewModel: ConfirmCancelOptionsViewModel {
    // MARK: - Init

    init(delegate: ConfirmLocalDataUploadViewModelDelegate? = nil) {
        super.init(
            title: "Upload Local Data?",
            subtitle: "You have data stored locally on this device, would you like to back it up to the cloud?",
            subtitleRowHeight: 64,
            cancelButtonTitle: "Not now",
            confirmButtonTitle: "Yes")

        self.delegate = delegate
        actionButtonDelegate = self
    }

    // MARK: - Public properties

    weak var delegate: ConfirmLocalDataUploadViewModelDelegate?
}

// MARK: - ActionButtonTableViewCellViewModelDelegate

extension ConfirmLocalDataUploadViewModel: ActionButtonTableViewCellViewModelDelegate {
    func actionButtonTableViewCellViewModelActionButtonTapped(
        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
        withTag tag: Int?
    ) {
        switch tag {
        case RowType.cancelButton.hashValue:
            handleCancelButtonTapped()
        case RowType.confirmButton.hashValue:
            handleConfirmButtonTapped()
        default:
            return
        }
    }

    private func handleCancelButtonTapped() {
        let title = "You can merge at any time in Settings"
        let message = "Settings > Advanced > Merge Local Data"
        viewControllerDelegate?.bottomCardModalViewModelShowOkayAlert(self, title: title, message: message) {
            self.viewControllerDelegate?.bottomCardModalViewModelDismissSelf(self, completion: nil)
        }
    }

    private func handleConfirmButtonTapped() {
        toggleLoadingAnimation(true)
        delegate?.confirmLocalDataUploadViewModelConfirmButtonTapped(self) {
            self.toggleLoadingAnimation(false) {
                self.viewControllerDelegate?.bottomCardModalViewModelDismissSelf(self, completion: nil)
            }
        }
    }
}
