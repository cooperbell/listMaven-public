import Foundation
import UIKit

@testable import listMaven

class FakeMavenUtils: MavenUtilsProtocol {
    var stubCurrentDate: Date?
    
    func getCurrentDate() -> Date {
        stubCurrentDate ?? Date()
    }
    
    var generateUUIDStringCalled = false
    var generateUUIDStringStubReturn: String?

    func generateUUIDString() -> String {
        generateUUIDStringCalled = true
        return generateUUIDStringStubReturn ?? ""
    }
    
    var getUserInterfaceStyleCalled = false
    var getUserInterfaceStyleStubReturn: UIUserInterfaceStyle?

    func getUserInterfaceStyle() -> UIUserInterfaceStyle {
        getUserInterfaceStyleCalled = true
        return getUserInterfaceStyleStubReturn ?? .light
    }
    
    var getSafeAreaBottomHeightCalled = false
    var getSafeAreaBottomHeightStubReturn: CGFloat?

    func getSafeAreaBottomHeight() -> CGFloat {
        getSafeAreaBottomHeightCalled = true
        return getSafeAreaBottomHeightStubReturn ?? 0
    }
}
