import Foundation
import UIKit

protocol ListOptionViewCellViewModelProtocol {
    var optionText: String { get }
    var optionSubtitleText: String? { get }
    var actionButtonImage: UIImage? { get }
    var actionButtonImageHighlighted: UIImage? { get }
    var enableActionButton: Bool { get }
    var optionStyle: UIAlertAction.Style { get }
    var delegate: ListOptionViewCellViewModelDelegate? { get set }

    func getOptionImageBasedOnHighlightedState(_ isHighlighted: Bool) -> UIImage?
    func getOptionTextColorBasedOnHighlightedState(_ isHighlighted: Bool) -> UIColor
    func actionButtonTapped()
    func buttonTapped()
}

protocol ListOptionViewCellViewModelDelegate: AnyObject {
    func listOptionViewCellViewModel(
        _ listOptionViewCellViewModel: ListOptionViewCellViewModelProtocol,
        optionSelected option: ListOption
    )

    func listOptionViewCellViewModel(
        _ listOptionViewCellViewModel: ListOptionViewCellViewModelProtocol,
        actionButtonTappedForOption option: ListOption
    )
}

class ListOptionViewCellViewModel: ListOptionViewCellViewModelProtocol {
    // MARK: - Init

    init(
        listOptionData: ListOptionData
    ) {
        self.listOptionData = listOptionData
    }

    // MARK: - Private properties

    private let listOptionData: ListOptionData

    // MARK: - Public properties

    var optionText: String {
        listOptionData.title
    }

    var optionSubtitleText: String? {
        listOptionData.subtitle
    }

    var actionButtonImage: UIImage? {
        mavenImage.fromFile(listOptionData.actionButtonImage)
    }

    var actionButtonImageHighlighted: UIImage? {
        mavenImage.fromFile(listOptionData.actionButtonImageHighlighted)
    }

    var enableActionButton: Bool {
        listOptionData.actionButtonImage != nil
    }

    var optionStyle: UIAlertAction.Style {
        listOptionData.style
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: ListOptionViewCellViewModelDelegate?

    // MARK: - Public methods

    func getOptionImageBasedOnHighlightedState(
        _ isHighlighted: Bool
    ) -> UIImage? {
        let imageName = isHighlighted ?
            listOptionData.imageHighlighted :
            listOptionData.imageNormal

        return mavenImage.fromFile(imageName)
    }

    func getOptionTextColorBasedOnHighlightedState(
        _ isHighlighted: Bool
    ) -> UIColor {
        if optionStyle == .destructive {
            return isHighlighted ? colors.get(.destructiveHighlighted) : colors.get(.destructive)
        } else {
            return isHighlighted ? colors.get(.highlightedPrimary) : colors.get(.labelPrimary)
        }
    }

    func actionButtonTapped() {
        delegate?.listOptionViewCellViewModel(
            self,
            actionButtonTappedForOption: listOptionData.option)
    }

    func buttonTapped() {
        delegate?.listOptionViewCellViewModel(
            self,
            optionSelected: listOptionData.option)
    }
}
