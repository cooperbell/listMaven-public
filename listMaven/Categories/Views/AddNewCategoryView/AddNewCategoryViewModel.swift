import Foundation
import UIKit

protocol AddNewCategoryViewModelProtocol {
    var titleText: String { get }
    var numberOfSections: Int { get }
    var cardHeight: CGFloat { get }
    var delegate: AddNewCategoryViewModelDelegate? { get set }
    var viewControllerDelegate: AddNewCategoryViewModelViewControllerDelegate? { get set }
    var categoriesCollectionViewDelegate: CategoriesCollectionViewDelegate? { get set }

    func numberOfRowsInSection(_ section: Int) -> Int
    func getHeader(forSection section: Int, tableView: UITableView) -> UITableViewHeaderFooterView?
    func getCell(at indexPath: IndexPath, tableView: UITableView) -> UITableViewCell
    func heightForHeader(inSection section: Int) -> CGFloat
    func heightForRow(at indexPath: IndexPath) -> CGFloat
}

protocol AddNewCategoryViewModelDelegate: AnyObject {
    func addNewCategoryViewModelAddCategory(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        name: String,
        commonCategory: CommonCategory
    )

    func addNewCategoryViewModel(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        updateCategory existingCategory: Category,
        toNewName newName: String,
        commonCategory: CommonCategory
    )
}

protocol CategoriesCollectionViewDelegate: AnyObject {
    func addNewCategoryViewModel(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        updateSelectedCategory category: CommonCategory
    )
}

protocol AddNewCategoryViewModelViewControllerDelegate: AnyObject {
    func addNewCategoryViewModelDismissView(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol
    )

    func addNewCategoryViewModel(
        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
        updateActionButtonEnabledState enabled: Bool
    )
}

class AddNewCategoryViewModel: AddNewCategoryViewModelProtocol {
    // MARK: - Init

    init(
        currentCategory: Category? = nil,
        delegate: AddNewCategoryViewModelDelegate? = nil
    ) {
        self.delegate = delegate
        if let currentCategory = currentCategory {
            initalCategory = currentCategory
            context = .edit
            currentName = currentCategory.name
            if let existingCommonCategory = currentCategory.commonCategory {
                currentCommonCategory = existingCommonCategory
                commonCategoryOverride = true
            } else {
                currentCommonCategory = CommonCategory.getFrom(currentCategory.name)
            }
        }
    }

    // MARK: - Private methods

    private var dataSource: [RowType] = [.categoryPicker, .actionButton]

    private var initalCategory: Category?

    private var context: Context = .add

    private var currentName: String? {
        didSet {
            toggleActionButtonEnabledState()
            guard !commonCategoryOverride else {
                return
            }

            let matchedCommonCategory = CommonCategory.getFrom(currentName)
            guard matchedCommonCategory != .general else {
                return
            }

            categoriesCollectionViewDelegate?.addNewCategoryViewModel(
                self,
                updateSelectedCategory: matchedCommonCategory)
        }
    }

    private var currentCommonCategory: CommonCategory = .general

    private var commonCategoryOverride = false

    // MARK: - Private Enum

    private enum RowType {
        case categoryPicker
        case actionButton
    }

    private enum Context {
        case add
        case edit
    }

    // MARK: - Public properties

    var titleText: String {
        let prefix = context == .add ? "New" : "Edit"
        return "\(prefix) Category"
    }

    var numberOfSections: Int = 1

    var cardHeight: CGFloat {
        let titleHeight: CGFloat = 53.5
        let headerHeight = heightForHeader(inSection: 0)
        let rowsHeight = dataSource.enumerated()
            .map { index, _ in heightForRow(at: IndexPath(row: index, section: 0)) }
            .reduce(0) { $0 + $1 }

        return titleHeight + headerHeight + rowsHeight
    }

    var colors: MavenColorsProtocol = MavenColors()

    var device: MavenUIDeviceProtocol = MavenUIDevice()

    weak var delegate: AddNewCategoryViewModelDelegate?

    weak var viewControllerDelegate: AddNewCategoryViewModelViewControllerDelegate?

    weak var categoriesCollectionViewDelegate: CategoriesCollectionViewDelegate?

    // MARK: - Public methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getHeader(
        forSection section: Int,
        tableView: UITableView
    ) -> UITableViewHeaderFooterView? {
        let header: SearchBarTableViewHeader? = tableView.dequeueTypedHeaderFooterView()
        header?.viewModel = getSearchBarTableViewHeaderViewModel()

        return header
    }

    func getCell(
        at indexPath: IndexPath,
        tableView: UITableView
    ) -> UITableViewCell {
        switch dataSource[indexPath.row] {
        case .categoryPicker:
            let cell: CategoriesCollectionViewTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = getCategoriesCollectionViewTableViewCellViewModel()
            return cell
        case .actionButton:
            let cell: ActionButtonTableViewCell = tableView.dequeueTypedCell()
            cell.viewModel = getActionButtonViewModel()
            return cell
        }
    }

    func heightForHeader(
        inSection section: Int
    ) -> CGFloat {
        70
    }

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        switch dataSource[indexPath.row] {
        case .categoryPicker:
            return device.isSmallerThan47Inch ? 70 : 100
        case .actionButton:
            return 80
        }
    }

    // MARK: - Private methods

    private func getSearchBarTableViewHeaderViewModel() -> SearchBarTableViewHeaderViewModelProtocol {
        SearchBarTableViewHeaderViewModel(
            delegate: self,
            initialText: currentName?.localizedCapitalized,
            placeholderText: "Name",
            horizontalConstraint: 15,
            showSupportingImage: false)
    }

    private func getCategoriesCollectionViewTableViewCellViewModel() -> CategoriesCollectionViewTableViewCellViewModelProtocol {
        let viewModel = CategoriesCollectionViewTableViewCellViewModel(
            delegate: self,
            initialCategory: currentCommonCategory)
        categoriesCollectionViewDelegate = viewModel

        return viewModel
    }

    private func getActionButtonViewModel() -> ActionButtonTableViewCellViewModelProtocol {
        let title = context == .add ? "Add" : "Save"
        let initialEnabled = context == .edit
        let viewModel = ActionButtonTableViewCellViewModel(
            title: title,
            titleColor: colors.get(.labelPrimaryReversed),
            horizontalConstraintConstant: 15,
            initialEnabled: initialEnabled)
        viewModel.delegate = self

        return viewModel
    }

    private func addCategory(_ name: String) {
        delegate?.addNewCategoryViewModelAddCategory(
            self,
            name: name,
            commonCategory: currentCommonCategory)
    }

    private func updateCategory(_ name: String) {
        guard let initalCategory = initalCategory else {
            addCategory(name)
            return
        }

        delegate?.addNewCategoryViewModel(
            self,
            updateCategory: initalCategory,
            toNewName: name,
            commonCategory: currentCommonCategory)
    }

    private func toggleActionButtonEnabledState() {
        let enabled = !currentName.isNilOrEmpty
        viewControllerDelegate?.addNewCategoryViewModel(
            self,
            updateActionButtonEnabledState: enabled)
    }
}

// MARK: - SearchBarTableViewHeaderViewModelDelegate

extension AddNewCategoryViewModel: SearchBarTableViewHeaderViewModelDelegate {
    func searchBarTableViewHeaderViewModel(
        _ searchBarTableViewHeaderViewModel: SearchBarTableViewHeaderViewModelProtocol,
        textfieldUpdatedText text: String
    ) {
        currentName = text
    }
}

// MARK: - CategoriesCollectionViewTableViewCellViewModelDelegate

extension AddNewCategoryViewModel: CategoriesCollectionViewTableViewCellViewModelDelegate {
    func categoriesCollectionView(
        _ categoriesCollectionView: CategoriesCollectionViewTableViewCellViewModelProtocol,
        categorySelected category: CommonCategory
    ) {
        currentCommonCategory = category
        commonCategoryOverride = true
    }
}

// MARK: - ActionButtonTableViewCellViewModelDelegate

extension AddNewCategoryViewModel: ActionButtonTableViewCellViewModelDelegate {
    func actionButtonTableViewCellViewModelActionButtonTapped(
        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
        withTag tag: Int?
    ) {
        guard
            let name = currentName,
            !name.isEmpty
        else {
            return
        }

        viewControllerDelegate?.addNewCategoryViewModelDismissView(self)
        switch context {
        case .add:
            addCategory(name)
        case .edit:
            updateCategory(name)
        }
    }
}
