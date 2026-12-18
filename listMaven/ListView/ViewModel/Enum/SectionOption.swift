import Foundation
import UIKit

enum SectionOption: CaseIterable {
    case uncheckAll
    case reorder
    case addItem
    case remove

    // MARK: - Properties

    var title: String {
        switch self {
        case .uncheckAll:
            return "Uncheck all"
        case .reorder:
            return "Reorder"
        case .addItem:
            return "Add items"
        case .remove:
            return "Remove"
        }
    }

    var style: UIAlertAction.Style {
        switch self {
        case .uncheckAll, .reorder, .addItem:
            return .default
        case .remove:
            return .destructive
        }
    }

    var titleTextColor: MavenColor? {
        switch self {
        case .uncheckAll, .reorder, .addItem:
            return .labelPrimary
        case .remove:
            return nil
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

    // MARK: - Methods

    func getTitle(sectionName: String?) -> String {
        let sectionName = sectionName ?? "section"
        switch self {
        case .uncheckAll:
            return "Uncheck all \(sectionName) items"
        case .reorder:
            return "Reorder \(sectionName)"
        case .addItem:
            return "Add items to \(sectionName)"
        case .remove:
            return "Remove \(sectionName)"
        }
    }

    func getImageName(theme: MavenThemeProtocol) -> ImageName? {
        switch self {
        case .uncheckAll:
            return .squircleUnfilled
        case .reorder:
            return .itemReorder
        case .addItem:
            return.plus
        case .remove:
            return .trash
        }
    }
}
