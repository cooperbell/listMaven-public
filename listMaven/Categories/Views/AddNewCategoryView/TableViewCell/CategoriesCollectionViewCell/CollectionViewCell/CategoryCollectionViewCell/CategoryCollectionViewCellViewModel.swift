import Foundation
import UIKit

protocol CategoryCollectionViewCellViewModelProtocol {
    var image: UIImage? { get }
    var showBackgroundView: Bool { get set }
    var mavenImage: MavenImageProtocol { get set }
}

class CategoryCollectionViewCellViewModel: CategoryCollectionViewCellViewModelProtocol {
    // MARK: - Init

    init(
        imageName: ImageName,
        selected: Bool
    ) {
        self.imageName = imageName
        self.showBackgroundView = selected
    }

    // MARK: - Private properties

    private let imageName: ImageName

    // MARK: - Public properties

    var image: UIImage? {
        mavenImage.get(imageName)
    }

    var showBackgroundView: Bool

    var mavenImage: MavenImageProtocol = MavenImage()
}
