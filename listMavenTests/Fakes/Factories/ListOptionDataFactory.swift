import Foundation
import UIKit

@testable import listMaven

class ListOptionDataFactory {
    static func stubListOptionData(
        option: ListOption = .remove,
        imageNormal: MavenImage.ImageName3? = .testImage,
        imageHighlighted: MavenImage.ImageName3? = .testImageHighlighted,
        subtitle: String = "fakeSubtitle",
        style: UIAlertAction.Style = .default,
        actionButtonImage: MavenImage.ImageName3? = .testImage,
        actionButtonImageHighlighted: MavenImage.ImageName3? = .testImageHighlighted
    ) -> ListOptionData {
        ListOptionData(
            option: option,
            imageNormal: imageNormal,
            imageHighlighted: imageHighlighted,
            subtitle: subtitle,
            style: style,
            actionButtonImage: actionButtonImage,
            actionButtonImageHighlighted: actionButtonImageHighlighted)
    }
}
