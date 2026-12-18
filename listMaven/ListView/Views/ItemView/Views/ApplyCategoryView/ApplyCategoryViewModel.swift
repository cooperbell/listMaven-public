import Foundation
import UIKit

protocol ApplyCategoryViewModelDelegate: AnyObject {
    func applyCategoryViewModel(
        _ applyCategoryViewModel: CategoriesViewModelProtocol,
        selectCategoryUpdated: Category?
    )

    func applyCategoryViewModelAddCategory(
        _ applyCategoryViewModel: CategoriesViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    )
}

class ApplyCategoryViewModel: CategoriesViewModelProtocol {
    // MARK: - Init

    init(
        categories: [Category],
        selectedCategory: Category?,
        itemName: String?,
        delegate: ApplyCategoryViewModelDelegate? = nil
    ) {
        self.selectedCategory = selectedCategory
        self.itemName = itemName
        self.delegate = delegate
        setupDataSource(categories: categories)
    }

    // MARK: - Private Properties

    private var selectedCategory: Category? {
        didSet {
            delegate?.applyCategoryViewModel(self, selectCategoryUpdated: selectedCategory)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { // bc I'm an idiot who does idiot things
                self.viewControllerDelegate?.categoriesViewModelDismissSelf(self)
            }
        }
    }

    private var itemName: String?

    // MARK: - Public Properties

    var dataSource: [Category] = []

    var title = "Add Category"

    var subtitle: String? {
        itemName
    }

    var showAddButton = true

    var showDoneButton = true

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

    var viewControllerDelegate: CategoriesViewModelViewControllerDelegate?

    var mavenImage: MavenImageProtocol = MavenImage()

    var theme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: ApplyCategoryViewModelDelegate?

    // MARK: - Public Methods

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        50
    }

    func rowSelected(at indexPath: IndexPath) {
        let category = dataSource[indexPath.row]
        selectedCategory = selectedCategory == category ? nil : category
    }

    func addButtonTapped() {
        let viewModel = AddNewCategoryViewModel(delegate: self)
        viewControllerDelegate?.categoriesViewModelPresentNewCategoryView(self, withViewModel: viewModel)
    }

    func removeTrailingSwipeActionTapped(
        at indexPath: IndexPath,
        completion: @escaping (Bool) -> Void
    ) { }

    func getCategoryViewTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> TitleCheckmarkTableViewCellViewModelProtocol? {
        let category = dataSource[indexPath.row]
        let categoryName = category.name?.localizedCapitalized ?? "Unknown"
        let imageName = category.getAssociatedImageName()
        let showCheckmark = category == selectedCategory

        return ApplyCategoryViewTableViewCellViewModel(
            categoryName: categoryName,
            categoryImageName: imageName,
            showCheckmark: showCheckmark)
    }

    func customUITableViewDiffableDataSource(
        canEditRowAt indexPath: IndexPath
    ) -> Bool {
        false
    }

    // MARK: - Private Methods

    private func setupDataSource(categories: [Category]) {
        dataSource = categories.sortedAToZ
        if let selectedCategory = self.selectedCategory {
            self.dataSource.moveElement(selectedCategory, to: 0)
        }
    }

    private func showAddCategoryError() {
        let title = "Error"
        let msg = "We had trouble adding this category. Please try again."

        viewControllerDelegate?.categoriesViewModelPresentOkayAlert(
            self,
            title: title,
            message: msg)
    }
}

// MARK: - AddNewCategoryViewModelDelegate

extension ApplyCategoryViewModel: AddNewCategoryViewModelDelegate {
    func addNewCategoryViewModelAddCategory(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        name: String,
        commonCategory: CommonCategory
    ) {
        delegate?.applyCategoryViewModelAddCategory(self, name: name, commonCategory: commonCategory) { category, error in
            guard
                let category = category,
                error == nil
            else {
                self.showAddCategoryError()
                return
            }

            self.delegate?.applyCategoryViewModel(self, selectCategoryUpdated: category)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                self.viewControllerDelegate?.categoriesViewModelDismissSelf(self)
            }
        }
    }
    
    func addNewCategoryViewModel(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        updateCategory existingCategory: Category,
        toNewName newName: String,
        commonCategory: CommonCategory
    ) { }
}
