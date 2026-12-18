import Foundation

protocol LeftRightJustifiedButtonViewCellViewModelProtocol {
    var leftButtonTitleText: NSAttributedString { get }
    var rightButtonTitleText: NSAttributedString { get }
    var delegate: LeftRightJustifiedButtonViewCellViewModelDelegate? { get set }

    func buttonTapped(_ button: LeftRightJustifiedButtonViewCellViewModel.Button)
}

protocol LeftRightJustifiedButtonViewCellViewModelDelegate: AnyObject {
    func leftRightJustifiedButtonViewCellViewModel(
        _ leftRightJustifiedButtonViewCellViewModel: LeftRightJustifiedButtonViewCellViewModelProtocol,
        buttonTapped button: LeftRightJustifiedButtonViewCellViewModel.Button
    )
}

class LeftRightJustifiedButtonViewCellViewModel: LeftRightJustifiedButtonViewCellViewModelProtocol {
    // MARK: - Init

    init(
        leftButtonTitle: String,
        rightButtonTitle: String
    ) {
        self.leftButtonTitle = leftButtonTitle
        self.rightButtonTitle = rightButtonTitle
    }

    // MARK: - Enum

    enum Button {
        case left
        case right
    }

    // MARK: - Private properties

    private let leftButtonTitle: String

    private let rightButtonTitle: String

    // MARK: - Public properties

    var leftButtonTitleText: NSAttributedString {
        leftButtonTitle.underlined
    }

    var rightButtonTitleText: NSAttributedString {
        rightButtonTitle.underlined
    }

    weak var delegate: LeftRightJustifiedButtonViewCellViewModelDelegate?

    // MARK: - Public Methods

    func buttonTapped(_ button: LeftRightJustifiedButtonViewCellViewModel.Button) {
        delegate?.leftRightJustifiedButtonViewCellViewModel(self, buttonTapped: button)
    }
}
