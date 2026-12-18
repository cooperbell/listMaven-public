import UIKit

enum MaskedCorners {
    case top
    case bottom
    case left
    case right
    case all

    var rawValue: CACornerMask {
        switch self {
        case .bottom:
            return [
                .layerMinXMaxYCorner,
                .layerMaxXMaxYCorner
            ]
        case .top:
            return [
                .layerMinXMinYCorner,
                .layerMaxXMinYCorner
            ]
        case .left:
            return [
                .layerMinXMinYCorner,
                .layerMinXMaxYCorner
            ]
        case .right:
            return [
                .layerMaxXMinYCorner,
                .layerMaxXMaxYCorner
            ]
        case .all:
            return [
                .layerMinXMinYCorner,
                .layerMinXMaxYCorner,
                .layerMaxXMinYCorner,
                .layerMaxXMaxYCorner
            ]
        }
    }

    static func getFromIndex(
        _ index: Int,
        arrCount: Int
    ) -> MaskedCorners? {
        if arrCount == 0 {
            return nil
        } else if arrCount == 1 {
            return .all
        } else {
            return index == 0 ? .top : index == arrCount - 1 ? .bottom : nil
        }
    }
}
