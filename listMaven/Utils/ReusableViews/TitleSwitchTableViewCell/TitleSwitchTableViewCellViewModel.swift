import Foundation
import UIKit

protocol TitleSwitchTableViewCellViewModelProtocol {
    var titleText: String { get }
    var maskedCorners: MaskedCorners? { get set }
    var toggleInitialValue: Bool { get set }
    var delegate: TitleSwitchTableViewCellViewModelDelegate? { get set }

    func toggleValueChanged(_ isOn: Bool)
}

protocol TitleSwitchTableViewCellViewModelDelegate: AnyObject {
    func titleSwitchTableViewCellViewModel(
        _ titleSwitchTableViewCellViewModel: TitleSwitchTableViewCellViewModelProtocol,
        toggleValueChanged: Bool
    )
}

class TitleSwitchTableViewCellViewModel: TitleSwitchTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        titleText: String,
        maskedCorners: MaskedCorners? = nil,
        toggleInitialValue: Bool,
        delegate: TitleSwitchTableViewCellViewModelDelegate? = nil
    ) {
        self.titleText = titleText
        self.maskedCorners = maskedCorners
        self.toggleInitialValue = toggleInitialValue
        self.delegate = delegate
    }

    // MARK: - Public Properties

    var titleText: String

    var maskedCorners: MaskedCorners?

    var toggleInitialValue: Bool

    weak var delegate: TitleSwitchTableViewCellViewModelDelegate?

    // MARK: - Public Properties

    func toggleValueChanged(_ isOn: Bool) {
        delegate?.titleSwitchTableViewCellViewModel(self, toggleValueChanged: isOn)
    }
}
