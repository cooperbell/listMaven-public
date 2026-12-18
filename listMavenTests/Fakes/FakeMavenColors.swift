import Foundation
import UIKit

@testable import listMaven

class FakeMavenColors: MavenColorsProtocol {
    var mavenTheme: MavenThemeProtocol = FakeMavenTheme()
    
    var getCapturedColorParam: [MavenColor] = []
    var getStubReturn: UIColor?

    func get(_ color: MavenColor) -> UIColor {
        getCapturedColorParam.append(color)
        return getStubReturn ?? ColorFactory.fakeColor
    }
}
