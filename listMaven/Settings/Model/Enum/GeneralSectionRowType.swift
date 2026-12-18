import Foundation

enum GeneralSectionRowType: CaseIterable {
    case categories
    case quantityTypes
    case listSettings
    case theme
    case dataManagement

    var displayValue: String {
        switch self {
        case .categories:
            return "Categories"
        case .quantityTypes:
            return "Quantity Types"
        case .listSettings:
            return "List settings"
        case .theme:
            return "Theme"
        case .dataManagement:
            return "Data management"
        }
    }
}
