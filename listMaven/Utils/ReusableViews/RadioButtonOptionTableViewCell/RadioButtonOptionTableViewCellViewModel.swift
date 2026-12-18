import Foundation

protocol RadioButtonOptionTableViewCellViewModelProtocol {
    var optionTitle: String { get }
    var fillRadioButton: Bool { get }
}

struct RadioOption: Equatable {
    var id: Int
    var title: String
    var selected: Bool
}

class RadioButtonOptionTableViewCellViewModel: RadioButtonOptionTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        radioOption: RadioOption
    ) {
        self.radioOption = radioOption
    }

    // MARK: - private properties

    private var radioOption: RadioOption

    // MARK: - Public properties

    var optionTitle: String {
        radioOption.title
    }

    var fillRadioButton: Bool {
        radioOption.selected
    }
}
