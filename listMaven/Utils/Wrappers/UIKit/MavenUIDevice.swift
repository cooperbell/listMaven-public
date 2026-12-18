import UIKit

protocol MavenUIDeviceProtocol {
    var clientID: String? { get }
    var isSmallerThan55Inch: Bool { get }
    var isSmallerThan47Inch: Bool { get }
}

class MavenUIDevice: MavenUIDeviceProtocol {
    var clientID: String? {
        guard
            let deviceUUID = UIDevice.current.identifierForVendor
        else {
            return nil
        }

        return deviceUUID.compressedUUIDString
    }

    var isSmallerThan55Inch: Bool {
        UIDevice.isSmallerThan55Inch
    }

    var isSmallerThan47Inch: Bool {
        UIDevice.isSmallerThan47Inch
    }
}
