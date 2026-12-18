import Foundation

enum ListViewSectionType: Hashable, Codable {
    case uncategorized
    case categorized(category: Category)
}

struct ListViewSection: Hashable {
    let type: ListViewSectionType
    var shouldShowUncheckAllOption: Bool
    var collapsed: Bool
    var uncheckedItemCount: Int
}

extension ListViewSectionType {
    // MARK: - Properties

    var displayValue: String? {
        switch self {
        case .uncategorized:
            return "Other"
        case let .categorized(category):
            return category.displayName ?? "Category"
        }
    }

    var associatedImageName: ImageName {
        switch self {
        case let .categorized(category):
            return category.getAssociatedImageName()
        case .uncategorized:
            return .categoryOther
        }
    }

    var encoded: Data? {
        let encoder = JSONEncoder()
        return try? encoder.encode(self)
    }
}

extension Array where Element == ListViewSectionType {
    var encoded: [Data] {
        compactMap { $0.encoded }
    }
}
