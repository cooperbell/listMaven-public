import Foundation
import UIKit

enum ListViewOption: CaseIterable {
    case details
    case sendCopy
    case remove

    var style: UIAlertAction.Style {
        switch self {
        case .remove:
            return .destructive
        default:
            return .default
        }
    }

    var attributes: UIAction.Attributes? {
        switch self {
        case .remove:
            return .destructive
        default:
            return nil
        }
    }

    var titleTextColor: MavenColor? {
        switch self {
        case .remove:
            return nil
        default:
            return .labelPrimary
        }
    }

    var title: String {
        switch self {
        case .details:
            return "List Details"
        case .sendCopy:
            return "Send a copy"
        case .remove:
            return "Remove"
        }
    }

    func getImageName(
        theme: MavenThemeProtocol
    ) -> ImageName? {
        switch self {
        case .details:
            return .info
        case .sendCopy:
            return .send
        case .remove:
            return .trash
        }
    }
}
