import Foundation
import UIKit

protocol CustomImageTableViewCellViewModelProtocol {
    var imageName: ImageName { get set }
    var orientation: CustomImageTableViewCellViewModel.Orientation { get set }
}

class CustomImageTableViewCellViewModel: CustomImageTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        imageName: ImageName,
        orientation: Orientation = .edges
    ) {
        self.imageName = imageName
        self.orientation = orientation
    }

    // MARK: - Enum

    enum Orientation {
        case edges
        case square(CGFloat)
    }

    // MARK: - Public Properties

    var imageName: ImageName

    var orientation: Orientation
}
