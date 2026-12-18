import Foundation
import UIKit
@testable import listMaven

class FakeMavenImage: MavenImageProtocol {
    var getCapturedImageNameParam: ImageName?
    var getStubReturn: UIImage?

    func get(_ imageName: listMaven.ImageName) -> UIImage? {
        getCapturedImageNameParam = imageName
        return getStubReturn
    }
}
