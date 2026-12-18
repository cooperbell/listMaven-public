import Foundation
import UIKit

protocol CategoriesCollectionViewTableViewCellViewModelProtocol {
    var selectedIndexPath: IndexPath? { get }
    var delegate: CategoriesCollectionViewTableViewCellViewModelDelegate? { get set }
    var viewControllerDelegate: CategoriesCollectionViewControllerDelegate? { get set }

    func numberOfItemsInSection(_ section: Int) -> Int
    func cellForItemAt(_ indexPath: IndexPath, collectionView: UICollectionView) -> UICollectionViewCell
    func itemSelected(at indexPath: IndexPath)
}

protocol CategoriesCollectionViewTableViewCellViewModelDelegate: AnyObject {
    func categoriesCollectionView(
        _ categoriesCollectionView: CategoriesCollectionViewTableViewCellViewModelProtocol,
        categorySelected category: CommonCategory
    )
}

protocol CategoriesCollectionViewControllerDelegate: AnyObject {
    func reloadCollectionView()
    func scrollToRowAt(_ indexPath: IndexPath)
}

// swiftlint:disable:next type_name
class CategoriesCollectionViewTableViewCellViewModel: CategoriesCollectionViewTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        delegate: CategoriesCollectionViewTableViewCellViewModelDelegate? = nil,
        initialCategory: CommonCategory? = nil
    ) {
        self.delegate = delegate
        self.selectedCategory = initialCategory ?? .general
    }

    // MARK: - Private properties

    private let dataSource: [CommonCategory] = CommonCategory.allCases

    private var selectedCategory: CommonCategory = .general {
        didSet {
            if oldValue != selectedCategory {
                delegate?.categoriesCollectionView(self, categorySelected: selectedCategory)
                viewControllerDelegate?.reloadCollectionView()
                if let selectedIndexPath = selectedIndexPath {
                    viewControllerDelegate?.scrollToRowAt(selectedIndexPath)
                }
            }
        }
    }

    // MARK: - Public properties

    var selectedIndexPath: IndexPath? {
        guard let row = dataSource.firstIndex(where: { $0 == selectedCategory }) else {
            return nil
        }

        return IndexPath(row: row, section: 0)
    }

    weak var delegate: CategoriesCollectionViewTableViewCellViewModelDelegate?

    weak var viewControllerDelegate: CategoriesCollectionViewControllerDelegate?

    // MARK: - Public methods

    func numberOfItemsInSection(
        _ section: Int
    ) -> Int {
        dataSource.count
    }

    func cellForItemAt(
        _ indexPath: IndexPath,
        collectionView: UICollectionView
    ) -> UICollectionViewCell {
        let cell: CategoryCollectionViewCell = collectionView.dequeueTypedCell(at: indexPath)
        cell.viewModel = getCategoryCollectionViewCellViewModel(at: indexPath)

        return cell
    }

    func itemSelected(at indexPath: IndexPath) {
        let commonCategory = dataSource[indexPath.row]
        selectedCategory = commonCategory
    }

    // MARK: - Private methods

    private func getCategoryCollectionViewCellViewModel(
        at indexPath: IndexPath
    ) -> CategoryCollectionViewCellViewModelProtocol? {
        let commonCategory = dataSource[indexPath.row]
        let selected = commonCategory == selectedCategory

        guard let imageName = commonCategory.mavenImageName else {
            return nil
        }

        return CategoryCollectionViewCellViewModel(imageName: imageName, selected: selected)
    }
}

// MARK: - CategoriesCollectionViewDelegate

extension CategoriesCollectionViewTableViewCellViewModel: CategoriesCollectionViewDelegate {
    func addNewCategoryViewModel(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        updateSelectedCategory category: CommonCategory
    ) {
        selectedCategory = category
    }
}
