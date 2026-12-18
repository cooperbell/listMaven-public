import Foundation
import UIKit

protocol CategoriesViewModelProtocol: CustomUITableViewDiffableDataSourceDelegate {
    var dataSource: [Category] { get }
    var title: String { get }
    var subtitle: String? { get }
    var showDoneButton: Bool { get }
    var showAddButton: Bool { get }
    var emptyStateTitleText: NSAttributedString { get }
    var emptyStateImageName: ImageName { get }
    var viewControllerDelegate: CategoriesViewModelViewControllerDelegate? { get set }

    func heightForRow(at indexPath: IndexPath) -> CGFloat
    func rowSelected(at indexPath: IndexPath)
    func addButtonTapped()
    func removeTrailingSwipeActionTapped(at indexPath: IndexPath, completion: @escaping (Bool) -> Void)
    func getCategoryViewTableViewCellViewModel(at indexPath: IndexPath) -> TitleCheckmarkTableViewCellViewModelProtocol?
}

protocol CategoriesViewModelDelegate: AnyObject {
    func categoriesViewModelGetAllCategories(
        _ categoriesViewModel: CategoriesViewModelProtocol
    ) -> [Category]

    func categoriesViewModelAddCategory(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    )

    func categoriesViewModelUpdateCategory(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        id: String,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Error?) -> Void
    )

    func categoriesViewModel(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        removeCategory category: Category
    ) -> Error?
}

protocol CategoriesViewModelViewControllerDelegate: AnyObject {
    func categoriesViewModelUpdateTableViewDataSource(
        _ categoriesViewModel: CategoriesViewModelProtocol
    )

    func categoriesViewModel(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        scrollToRowAt row: Int
    )

    func categoriesViewModelReloadTableView(
        _ categoriesViewModel: CategoriesViewModelProtocol
    )

    func categoriesViewModelPresentNewCategoryView(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        withViewModel viewModel: AddNewCategoryViewModelProtocol
    )

    func categoriesViewModelPresentConfirmCancelAlert(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool?) -> Void
    )

    func categoriesViewModelPresentOkayAlert(
        _ categoriesViewModel: CategoriesViewModelProtocol,
        title: String,
        message: String?
    )

    func categoriesViewModelPopSelf(
        _ categoriesViewModel: CategoriesViewModelProtocol
    )

    func categoriesViewModelDismissSelf(
        _ categoriesViewModel: CategoriesViewModelProtocol
    )
}

enum CategoriesViewTableViewSection {
    case categories
}

class CategoriesViewModel: CategoriesViewModelProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(delegate: CategoriesViewModelDelegate? = nil) {
        self.delegate = delegate
        self.categories = delegate?.categoriesViewModelGetAllCategories(self) ?? []
    }

    // MARK: - Private properties

    private var categories: [Category] = [] {
        didSet {
            self.updateTableView()
        }
    }

    // MARK: - Public Properties

    var dataSource: [Category] {
        let dedupedCategories = categories.asSet.asArray
        return dedupedCategories.sortedAToZ
    }

    var title: String = "Categories"

    var subtitle: String?

    var showAddButton = true

    var showDoneButton = false

    var emptyStateTitleText: NSAttributedString {
        StringUtils.createCenteredImageTitleAttrText(
            firstString: "Tap ",
            secondString: " to add your first category",
            image: mavenImage.get(.plusGray),
            imageSideLength: 15,
            textColor: colors.get(.labelSecondary),
            font: MavenFonts.latoSemiBold.withSize(17))
    }

    var emptyStateImageName: ImageName {
        .categoriesHero
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: CategoriesViewModelDelegate?

    weak var viewControllerDelegate: CategoriesViewModelViewControllerDelegate?

    // MARK: - Public methods

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        50
    }

    func rowSelected(at indexPath: IndexPath) {
        guard let category = getCategory(at: indexPath) else {
            return
        }

        let viewModel = AddNewCategoryViewModel(currentCategory: category, delegate: self)
        viewControllerDelegate?.categoriesViewModelPresentNewCategoryView(self, withViewModel: viewModel)
    }

    func addButtonTapped() {
        let viewModel = AddNewCategoryViewModel(delegate: self)
        viewControllerDelegate?.categoriesViewModelPresentNewCategoryView(
            self,
            withViewModel: viewModel)
    }

    func removeTrailingSwipeActionTapped(
        at indexPath: IndexPath,
        completion: @escaping (Bool) -> Void
    ) {
        guard let category = getCategory(at: indexPath) else {
            completion(false)
            return
        }

        let title = "Remove \(category.name ?? "this category")?"
        let message = "You cannot undo this action"
        viewControllerDelegate?.categoriesViewModelPresentConfirmCancelAlert(
            self,
            title: title,
            message: message) { deleteConfirmed in
                guard deleteConfirmed ?? false else {
                    completion(false)
                    return
                }

                let removed = self.removeCategory(category)
                completion(removed)
        }
    }

    func getCategoryViewTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> TitleCheckmarkTableViewCellViewModelProtocol? {
        let category = dataSource[indexPath.row]
        let categoryName = category.name?.localizedCapitalized ?? "Unknown"
        let imageName = category.getAssociatedImageName()

        return CategoryViewTableViewCellViewModel(
            categoryName: categoryName,
            categoryImageName: imageName)
    }

    // MARK: - Private functions

    private func addCategory(name: String, commonCategory: CommonCategory) {
        delegate?.categoriesViewModelAddCategory(
            self,
            name: name,
            commonCategory: commonCategory) { newCategory, error in
                guard
                    let newCategory = newCategory,
                    error == nil
                else {
                    return
                }

                self.categories.append(newCategory)
                self.scrollToRowWithCategory(newCategory)
        }
    }

    private func removeCategory(
        _ category: Category
    ) -> Bool {
        let error = delegate?.categoriesViewModel(self, removeCategory: category)
        if let error = error {
            self.log(.error, message: error.toString, error: error)
            let title = "Error"
            let msg = "We had trouble removing this category. Please try again."
            self.viewControllerDelegate?.categoriesViewModelPresentOkayAlert(
                self,
                title: title,
                message: msg)

            return false
        }

        return true
    }

    private func updateCategory(
        _ category: Category,
        name: String,
        commonCategory: CommonCategory?
    ) {
        guard let categoryId = category.uuid else {
            return
        }

        delegate?.categoriesViewModelUpdateCategory(
            self,
            id: categoryId,
            name: name,
            commonCategory: commonCategory) { _ in }
    }

    private func updateTableView() {
        viewControllerDelegate?.categoriesViewModelUpdateTableViewDataSource(self)
    }

    private func scrollToRowWithCategory(_ category: Category) {
        guard
            let categoryIndex = indexOfCategory(category)
        else {
            return
        }

        self.viewControllerDelegate?.categoriesViewModel(
            self,
            scrollToRowAt: categoryIndex)
    }

    private func validateUpdatedName(
        _ updatedName: String,
        forCategory category: Category
    ) -> Bool {
        !updatedName.isEmpty &&
        category.name?.caseInsensitiveCompare(updatedName) != .orderedSame
    }

    private func getCategory(at indexPath: IndexPath) -> Category? {
        guard dataSource.indices.contains(indexPath.row) else {
            return nil
        }

        return dataSource[indexPath.row]
    }

    private func indexOfCategory(_ category: Category) -> Int? {
        dataSource.firstIndex(of: category)
    }
}

// MARK: - CustomUITableViewDiffableDataSourceDelegate

extension CategoriesViewModel: CustomUITableViewDiffableDataSourceDelegate {
    func customUITableViewDiffableDataSource(canEditRowAt indexPath: IndexPath) -> Bool {
        true
    }
}

// MARK: - AddNewCategoryViewModelDelegate

extension CategoriesViewModel: AddNewCategoryViewModelDelegate {
    func addNewCategoryViewModelAddCategory(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        name: String,
        commonCategory: CommonCategory
    ) {
        guard !name.isEmpty else {
            return
        }

        addCategory(name: name, commonCategory: commonCategory)
    }

    func addNewCategoryViewModel(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        updateCategory existingCategory: Category,
        toNewName newName: String,
        commonCategory: CommonCategory
    ) {
        guard !newName.isEmpty else {
            return
        }

        updateCategory(
            existingCategory,
            name: newName,
            commonCategory: commonCategory)
    }
}

// MARK: - SettingsViewModelCategoriesViewModelDelegate

extension CategoriesViewModel: SettingsViewModelCategoriesViewModelDelegate {
    func settingsViewModel(
        _ settingsViewModel: SettingsViewModelProtocol,
        categoriesUpdated categories: [Category]
    ) {
        self.categories = categories
    }
}
