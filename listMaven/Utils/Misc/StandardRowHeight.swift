import UIKit

enum StandardRowHeight: CGFloat {
    case tall = 62
    case medium = 56
    case short = 50

    static func getForMaskedCorners(
        _ maskedCorners: MaskedCorners?
    ) -> Self {
        switch maskedCorners {
        case .top, .bottom:
            return .medium
        case .all, .left, .right:
            return .tall
        case .none:
            return .short
        }
    }
}
