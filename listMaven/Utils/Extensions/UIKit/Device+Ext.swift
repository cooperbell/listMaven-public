import UIKit

extension UIDevice {
    static var type: DeviceModel {
        var systemInfo = utsname()
        uname(&systemInfo)
        let modelCode = withUnsafePointer(to: &systemInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) {ptr in
                String.init(validatingUTF8: ptr)
            }
        }

        let modelMap: [String: DeviceModel] = [
            // Simulator
            "i386": .simulator,
            "x86_64": .simulator,

            // iPods
            "iPod1,1": .iPod1,
            "iPod2,1": .iPod2,
            "iPod3,1": .iPod3,
            "iPod4,1": .iPod4,
            "iPod5,1": .iPod5,
            "iPod7,1": .iPod6,
            "iPod9,1": .iPod7,

            // iPhones
            "iPhone3,1": .iPhone4,
            "iPhone3,2": .iPhone4,
            "iPhone3,3": .iPhone4,
            "iPhone4,1": .iPhone4S,
            "iPhone5,1": .iPhone5,
            "iPhone5,2": .iPhone5,
            "iPhone5,3": .iPhone5C,
            "iPhone5,4": .iPhone5C,
            "iPhone6,1": .iPhone5S,
            "iPhone6,2": .iPhone5S,
            "iPhone7,1": .iPhone6Plus,
            "iPhone7,2": .iPhone6,
            "iPhone8,1": .iPhone6S,
            "iPhone8,2": .iPhone6SPlus,
            "iPhone8,4": .iPhoneSE,
            "iPhone9,1": .iPhone7,
            "iPhone9,3": .iPhone7,
            "iPhone9,2": .iPhone7Plus,
            "iPhone9,4": .iPhone7Plus,
            "iPhone10,1": .iPhone8,
            "iPhone10,4": .iPhone8,
            "iPhone10,2": .iPhone8Plus,
            "iPhone10,5": .iPhone8Plus,
            "iPhone10,3": .iPhoneX,
            "iPhone10,6": .iPhoneX,
            "iPhone11,2": .iPhoneXS,
            "iPhone11,4": .iPhoneXSMax,
            "iPhone11,6": .iPhoneXSMax,
            "iPhone11,8": .iPhoneXR,
            "iPhone12,1": .iPhone11,
            "iPhone12,3": .iPhone11Pro,
            "iPhone12,5": .iPhone11ProMax,
            "iPhone12,8": .iPhoneSE2,
            "iPhone13,1": .iPhone12Mini,
            "iPhone13,2": .iPhone12,
            "iPhone13,3": .iPhone12Pro,
            "iPhone13,4": .iPhone12ProMax
        ]

        guard
            let mcode = modelCode,
            let map = String(validatingUTF8: mcode),
            let model = modelMap[map]
        else {
            return DeviceModel.unrecognized
        }

        if model == .simulator {
            if let simModelCode = ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] {
                if let simMap = String(validatingUTF8: simModelCode), let simModel = modelMap[simMap] {
                    return simModel
                }
            }
        }

        return model
    }

    static var isSmallerThan55Inch: Bool {
        devicesSmallerThan55Inch.contains(type)
    }

    static var isSmallerThan47Inch: Bool {
        devicesSmallerThan47Inch.contains(type)
    }

    private static var devicesSmallerThan55Inch: [DeviceModel] {
        [
            .iPhone4,
            .iPhone4S,
            .iPhone5,
            .iPhone5S,
            .iPhone5C,
            .iPhone6,
            .iPhone6S,
            .iPhone7,
            .iPhone8,
            .iPhoneSE,
            .iPhoneSE2,
            .iPod1,
            .iPod2,
            .iPod3,
            .iPod4,
            .iPod5,
            .iPod6,
            .iPod7
        ]
    }

    private static var devicesSmallerThan47Inch: [DeviceModel] {
        [
            .iPhone4,
            .iPhone4S,
            .iPhone5,
            .iPhone5S,
            .iPhone5C,
            .iPod1,
            .iPod2,
            .iPod3,
            .iPod4,
            .iPod5,
            .iPod6,
            .iPod7
        ]
    }
}
