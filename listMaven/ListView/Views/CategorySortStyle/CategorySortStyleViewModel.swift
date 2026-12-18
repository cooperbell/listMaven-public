import Foundation
import UIKit

protocol CategorySortStyleViewModelProtocol {
    var title: String { get set }
    var subtitle: String? { get set }
    var dismissButtonStyle: NavBarDismissButtonStyle { get }
    var dataSource: [CategorySortStyleRowType] { get }
    var delegate: CategorySortStyleViewModelDelegate? { get set }
    var viewControllerDelegate: CategorySortStyleViewModelViewControllerDelegate? { get set }

    func itemCanBeMoved(at indexPath: IndexPath) -> Bool
    func itemCanBeDropped(at indexPath: IndexPath) -> Bool
    func itemRowMoved(from sourceIndexPath: IndexPath, to destIndexPath: IndexPath)
    func getHeightForRow(at indexPath: IndexPath) -> CGFloat
    func rowSelected(at indexPath: IndexPath)
}

protocol CategorySortStyleViewModelDelegate: AnyObject {
    func categorySortStyleViewModel(
        _ categorySortStyleViewModel: CategorySortStyleViewModelProtocol,
        sortStyleUpdated sortStyle: List.CategorySortStyle,
        categoryOrder: [String]?
    )
}

protocol CategorySortStyleViewModelViewControllerDelegate: AnyObject {
    func categorySortStyleViewModelUpdateTableView(
        _ categorySortStyleViewModel: CategorySortStyleViewModelProtocol
    )
}

enum CategorySortStyleRowType {
    case sortStyle(any TitleButtonTableViewCellViewModelProtocol)
    case inlineHeader(any InlineTableViewHeaderCellViewModelProtocol)
    case category(any DraggableCategoryTableViewCellViewModelProtocol)
    case centeredTitle(any CenterTitleTableViewCellViewModelProtocol)
}

enum CategorySortStyleSection {
    case lone
}

enum NavBarDismissButtonStyle {
    case backArrow
    case rightBarButton(title: String)
}

class CategorySortStyleViewModel: CategorySortStyleViewModelProtocol {
    // MARK: - Init

    init(
        title: String = "Category Sorting",
        hideCustomOption: Bool = false,
        categories: [Category]? = nil,
        categorySortStyle: List.CategorySortStyle?,
        categorySortOrder: [String]? = nil,
        listName: String? = nil,
        dismissButtonStyle: NavBarDismissButtonStyle,
        delegate: CategorySortStyleViewModelDelegate? = nil
    ) {
        self.title = title
        self.hideCustomOption = hideCustomOption
        self.categories = categories
        self.currentSortStyle = categorySortStyle ?? .aToz
        self.categorySortOrder = categorySortOrder
        self.delegate = delegate
        self.subtitle = listName
        self.dismissButtonStyle = dismissButtonStyle

        if let categorySortOrder = categorySortOrder {
            self.categories = categories?.sortAgainstOrder(categorySortOrder)
        }
    }

    // MARK: - Private properties

    private let hideCustomOption: Bool

    private var categories: [Category]?

    private var currentSortStyle: List.CategorySortStyle

    private var sortStyles: [List.CategorySortStyle] {
        var sortStyles = List.CategorySortStyle.allCases
        if hideCustomOption {
            sortStyles.removeAll { $0 == .custom }
        }

        return sortStyles
    }

    private var categorySortOrder: [String]?

    // MARK: - Public properties

    var title: String

    var subtitle: String?

    var dismissButtonStyle: NavBarDismissButtonStyle

    var dataSource: [CategorySortStyleRowType] {
        var dataSource = buildSortStyleRows()

        if !hideCustomOption {
            if let categories = categories, categories.isNotEmpty {
                if currentSortStyle == .custom {
                    if categorySortOrder == nil {
                        categorySortOrder = categories.names
                        delegate?.categorySortStyleViewModel(
                            self,
                            sortStyleUpdated: .custom,
                            categoryOrder: categorySortOrder)
                    }

                    if let order = categorySortOrder {
                        let inlineHeaderVM = InlineTableViewHeaderCellViewModel(title: "Custom Order")
                        dataSource.append(.inlineHeader(inlineHeaderVM))

                        let sortedCategories = categories.sortAgainstOrder(order)
                        let categoryRows = sortedCategories.compactMap {
                            let viewModel = DraggableCategoryTableViewCellViewModel(category: $0)
                            return CategorySortStyleRowType.category(viewModel)
                        }

                        dataSource.append(categoryRows)
                    }
                }
            } else {
                let viewModel = CenterTitleTableViewCellViewModel(
                    title: "Assign categories to your items to use custom sort",
                    font: MavenFonts.latoMedium.withSize(14),
                    titleTextColor: .labelSecondary)
                dataSource.append(.centeredTitle(viewModel))
            }
        }

        return dataSource
    }

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: CategorySortStyleViewModelDelegate?

    weak var viewControllerDelegate: CategorySortStyleViewModelViewControllerDelegate?

    // MARK: - Public methods

    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
        let rowType = dataSource[indexPath.row]
        switch rowType {
        case .sortStyle:
            let maskedCorners = MaskedCorners.getFromIndex(indexPath.row, arrCount: sortStyles.count)
            return StandardRowHeight.getForMaskedCorners(maskedCorners).rawValue
        case .inlineHeader, .category:
            return 44
        case .centeredTitle:
            return 25
        }
    }

    func itemCanBeMoved(at indexPath: IndexPath) -> Bool {
        let rowType = dataSource[indexPath.row]
        switch rowType {
        case .category:
            return true
        default:
            return false
        }
    }

    func itemCanBeDropped(at indexPath: IndexPath) -> Bool {
        indexPath.row > 3
    }

    func itemRowMoved(
        from sourceIndexPath: IndexPath,
        to destIndexPath: IndexPath
    ) {
        let offset = 4
        let sourceIndex = sourceIndexPath.row - offset
        let destIndex = destIndexPath.row - offset
        categories?.move(from: sourceIndex, to: destIndex) // vet

        categorySortOrder = categories?.names
        delegate?.categorySortStyleViewModel(
            self,
            sortStyleUpdated: .custom,
            categoryOrder: categorySortOrder)
    }

    func rowSelected(at indexPath: IndexPath) {
        guard indexPath.row < 3 else {
            return
        }

        let sortStyle = sortStyles[indexPath.row]
        guard sortStyle != currentSortStyle else {
            return
        }

        currentSortStyle = sortStyle
        delegate?.categorySortStyleViewModel(
            self,
            sortStyleUpdated: currentSortStyle,
            categoryOrder: categorySortOrder)
        viewControllerDelegate?.categorySortStyleViewModelUpdateTableView(self)
    }

    // MARK: - Private functions

    private func updateCategorySortStyle(
        _ sortStyle: List.CategorySortStyle,
        categoryOrder: [String]?
    ) {
        if sortStyle == .custom {
            self.categorySortOrder = categoryOrder
        }

        currentSortStyle = sortStyle
        viewControllerDelegate?.categorySortStyleViewModelUpdateTableView(self)
    }

    private func buildSortStyleRows() -> [CategorySortStyleRowType] {
        sortStyles.enumerated().map { index, sortStyle in
            let title = sortStyle.toString
            let maskedCorners = MaskedCorners.getFromIndex(index, arrCount: sortStyles.count)
            let buttonType: TitleButtonTableViewCellViewModel.ButtonType? = sortStyle == currentSortStyle ?
                .checkmark : nil
            var interactionStyle: TitleButtonTableViewCellViewModel.InteractionStyle = .normal
            if sortStyle == .custom, categories.isNilOrEmpty {
                interactionStyle = .disabled
            }

            let viewModel = TitleButtonTableViewCellViewModel(
                title: title,
                buttonType: buttonType,
                interactionStyle: interactionStyle,
                maskedCorners: maskedCorners)
            return CategorySortStyleRowType.sortStyle(viewModel)
        }
    }
}

// MARK: - ListViewModelCategorySortStyleViewDelegate

extension CategorySortStyleViewModel: ListViewModelCategorySortStyleViewDelegate {
    func listViewModel(
        _ listViewModel: ListViewModelProtocol,
        sortStyleUpdated sortStyle: List.CategorySortStyle,
        categoryOrder: [String]?
    ) {
        updateCategorySortStyle(sortStyle, categoryOrder: categoryOrder)
    }
}
