import Foundation
import UIKit

protocol ItemViewModelProtocol {
    var dataSource: [ItemViewRow] { get set }
    var numberOfSections: Int { get }
    var contentHeight: CGFloat { get }
    var shouldActivateNameTextfield: Bool { get }
    var isAnyDataPresent: Bool { get }
    var delegate: ItemViewModelDelegate? { get set }
    var viewControllerDelegate: ItemViewModelViewControllerDelegate? { get set }
    var nameViewRowDelegate: ItemViewModelNameViewRowViewModelDelegate? { get set }
    var nameEditRowDelegate: ItemViewModelNameRowViewModelDelegate? { get set }
    var notesRowDelegate: ItemViewModelNotesEditRowViewModelDelegate? { get set }
    var itemPropsRowDelegate: ItemViewModelPropsRowViewModelDelegate? { get set }

    func numberOfRowsInSection(_ section: Int) -> Int
    func estimatedHeightForRow(at indexPath: IndexPath) -> CGFloat
    func getIndexPathOfRow(_ itemViewRow: ItemViewRow) -> IndexPath?

    func getItemNameViewTableViewCellViewModel() -> ItemNameViewTableViewCellViewModelProtocol?
    func getItemNameEditTableViewCellViewModel() -> ItemNameEditTableViewCellViewModelProtocol
    func getSuggestedItemsTableViewCellViewModel() -> SuggestedItemsTableViewCellViewModelProtocol
    func getItemNotesViewTableViewCellViewModel() -> ItemNotesViewTableViewCellViewModelProtocol?
    func getItemNotesEditTableViewCellViewModel() -> ItemNotesEditTableViewCellViewModelProtocol
    func getItemPropsViewCellViewModelProtocol() -> ItemPropsTableViewCellViewModelProtocol
    func getItemActionsViewTableViewCellViewModel() -> ItemActionsViewTableViewCellViewModelProtocol
}

protocol ItemViewModelDelegate: AnyObject {
    func itemViewModelAddItem(
        _ itemViewModel: ItemViewModelProtocol,
        withProperties: ListItem.Properties,
        completion: @escaping (ListItem?, Error?) -> Void
    )

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        updateItem item: ListItem
    ) -> (listItem: ListItem?, error: Error?)?

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        removeItem: ListItem,
        completion: @escaping (Error?) -> Void
    )

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        getItemNamesForQuery query: String,
        completion: @escaping ([String]) -> Void
    )

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        removeSuggestedItem item: String,
        completion: @escaping (Error?) -> Void
    )

    func itemViewModelGetApplicableCategories(
        _ itemViewModel: ItemViewModelProtocol
    ) -> [Category]

    func itemViewModelAddCategory(
        _ itemViewModel: ItemViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    )

    func itemViewModelGetQuantityTypes(
        _ itemViewModel: ItemViewModelProtocol
    ) -> [QuantityType]

    func itemViewModelAddQuantityType(
        _ itemViewModel: ItemViewModelProtocol,
        name: String
    ) -> Error?

    func itemViewModelAddRecentItemsButtonTapped(
        _ itemViewModel: ItemViewModelProtocol
    )

    func itemViewModelGetRecentItemCount(
        _ itemViewModel: ItemViewModelProtocol
    ) -> Int

    func itemViewModelGetAllListNamesAndIds(
        _ itemViewModel: ItemViewModelProtocol
    ) -> [(listName: String, listId: String)]?

    func itemViewModelMoveListItem(
        _ itemViewModel: ItemViewModelProtocol,
        listItem: ListItem,
        toListWithId listId: String
    )

    func itemViewModelGetExistingItem(
        _ itemViewModel: ItemViewModelProtocol,
        withName: String
    ) -> ListItem?
}

protocol ItemViewModelViewControllerDelegate: AnyObject {
    func itemViewModelPresentAddCategoryView(
        _ itemViewModel: ItemViewModelProtocol,
        withViewModel viewModel: CategoriesViewModelProtocol
    )

    func itemViewModelPresentAddQuantityView(
        _ itemViewModel: ItemViewModelProtocol,
        withViewModel viewModel: ApplyQuantityViewModel
    )

    func itemViewModelPresentMoveListItemView(
        _ itemViewModel: ItemViewModelProtocol,
        withViewModel: MoveListItemViewModelProtocol
    )

    func itemViewModelPresentOkAlert(
        _ itemViewModel: ItemViewModelProtocol,
        title: String,
        message: String?
    )

    func itemViewModelPresentConfirmCancelAlert(
        _ itemViewModel: ItemViewModelProtocol,
        title: String,
        message: String?,
        completion: @escaping (Bool) -> Void
    )

    func itemViewModelPresentMultiOptionAlert(
        title: String,
        message: String?,
        options: [AlertOption]
    )

    func itemViewModelMakeNameRowFirstResponder(
        _ itemViewModel: ItemViewModelProtocol
    )

    func itemViewModelDismissSelf(
        _ itemViewModel: ItemViewModelProtocol,
        completion: (() -> Void)?
    )

    func itemViewModelReloadTableView(
        _ itemViewModel: ItemViewModelProtocol
    )

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        insertRowAt indexPath: IndexPath
    )

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        removeRowAt indexPath: IndexPath
    )

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        reloadRowAt indexPath: IndexPath
    )

    func itemViewModelShowToast(
        _ itemViewModel: ItemViewModelProtocol,
        message: String,
        completion: @escaping (Bool) -> Void
    )
}

protocol ItemViewModelNameViewRowViewModelDelegate: AnyObject {
    func itemViewModelCheckedValueUpdated(
        _ itemViewModel: ItemViewModelProtocol,
        checked: Bool
    )
}

protocol ItemViewModelNameRowViewModelDelegate: AnyObject {
    func itemViewModelUpdateTextField(
        _ itemViewModel: ItemViewModelProtocol,
        text: String?
    )

    func itemViewModelMakeFirstResponder(
        _ itemViewModel: ItemViewModelProtocol
    )
}

protocol ItemViewModelNotesEditRowViewModelDelegate: AnyObject {
    func itemViewModelUpdateTextView(
        _ itemViewModel: ItemViewModelProtocol,
        text: String?
    )
}

protocol ItemViewModelPropsRowViewModelDelegate: AnyObject {
    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        toggleActionButtonEnabled: Bool
    )
}

enum ItemViewContext {
    case add
    case edit
    case view
}

enum ItemViewRow {
    case nameView
    case nameEdit
    case suggestedItems
    case notesView
    case notesEdit
    case props
    case actionsView
}

class ItemViewModel: ItemViewModelProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        context: ItemViewContext,
        listItem: ListItem? = nil,
        category: Category? = nil,
        persistCategory: Bool = false,
        delegate: ItemViewModelDelegate? = nil
    ) {
        self.context = context
        self.listItem = listItem
        self.currentCategory = category
        self.persistCategory = persistCategory
        self.delegate = delegate

        if context == .edit || context == .view {
            populateExistingItemProperties()
        }

        setupDataSource()
    }

    // MARK: - Private properties

    private var context: ItemViewContext

    private var listItem: ListItem?

    private var persistCategory: Bool

    private var currentItemNameText: String? {
        didSet {
            if currentItemNameText?.isEmpty ?? false {
                currentItemNameText = nil
            }
            actionButtonEnabled = !currentItemNameText.isNilOrEmpty
            updateCurrentlySuggestedItems()
        }
    }

    private var currentlySuggestedItems: [String] = [] {
        didSet {
            guard currentlySuggestedItems.isNotEmpty else {
                removeSuggestedItemsRowIfNeeded()
                return
            }

            addOrReloadSuggestedItemsRow()
        }
    }

    private var currentCategory: Category? {
        didSet {
            reloadPropertiesRow()
        }
    }

    private var currentNoteText: String? {
        didSet {
            if currentNoteText?.isEmpty ?? false {
                currentNoteText = nil
            }
        }
    }

    private var currentQuantity: Int? {
        willSet {
            guard newValue != currentQuantity else {
                return
            }
        }

        didSet {
            reloadPropertiesRow()
        }
    }

    private var currentQuantityType: QuantityType? {
        willSet {
            guard newValue != currentQuantityType else {
                return
            }
        }

        didSet {
            reloadPropertiesRow()
        }
    }

    private var actionButtonEnabled = false {
        willSet {
            guard newValue != actionButtonEnabled else {
                return
            }
        }

        didSet {
            itemPropsRowDelegate?.itemViewModel(
                self,
                toggleActionButtonEnabled: actionButtonEnabled)
        }
    }

    private let maxAllowedQuantity = 9999

    private var baseRowHeight: CGFloat = 58

    private var expandedRowHeight: CGFloat = 160

    private var recentlyAddedListItem: ListItem?

    // MARK: - Public properties

    var dataSource: [ItemViewRow] = []

    var numberOfSections: Int {
        1
    }

    var contentHeight: CGFloat {
        dataSource.enumerated()
            .map { index, _ in
                let height = estimatedHeightForRow(at: IndexPath(row: index, section: 0))
                return height
            }
            .reduce(0) { $0 + $1 }
    }

    var shouldActivateNameTextfield: Bool {
        context != .view
    }

    var isAnyDataPresent: Bool {
        currentItemNameText != nil ||
        currentNoteText != nil ||
        currentCategory != nil ||
        currentQuantity != nil ||
        currentQuantityType != nil
    }

    var theme: MavenThemeProtocol = MavenTheme.shared

    weak var delegate: ItemViewModelDelegate?

    weak var viewControllerDelegate: ItemViewModelViewControllerDelegate?

    weak var nameViewRowDelegate: ItemViewModelNameViewRowViewModelDelegate?

    weak var nameEditRowDelegate: ItemViewModelNameRowViewModelDelegate?

    weak var notesRowDelegate: ItemViewModelNotesEditRowViewModelDelegate?

    weak var itemPropsRowDelegate: ItemViewModelPropsRowViewModelDelegate?

    // MARK: - Public methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func estimatedHeightForRow(at indexPath: IndexPath) -> CGFloat {
        switch dataSource[indexPath.row] {
        case .nameView:
            return 37
        case .nameEdit:
            return 47
        case .notesView:
            return 57
        case .notesEdit:
            return 60
        case .suggestedItems:
            return 40
        case .props:
            return 50
        case .actionsView:
            return 65
        }
    }

    func getIndexPathOfRow(_ itemViewRow: ItemViewRow) -> IndexPath? {
        guard let row = dataSource.firstIndex(of: itemViewRow) else {
            return nil
        }

        return IndexPath(row: row, section: 0)
    }

    // MARK: - View Model Getters

    func getItemNameViewTableViewCellViewModel() -> ItemNameViewTableViewCellViewModelProtocol? {
        guard let itemName = currentItemNameText else {
            return nil
        }

        let checked = listItem?.checked ?? false
        let viewModel = ItemNameViewTableViewCellViewModel(
            itemName: itemName,
            checked: checked,
            delegate: self)
        nameViewRowDelegate = viewModel
        return viewModel
    }

    func getItemNameEditTableViewCellViewModel() -> ItemNameEditTableViewCellViewModelProtocol {
        let viewModel = ItemNameEditTableViewCellViewModel(
            itemName: currentItemNameText,
            delegate: self)
        nameEditRowDelegate = viewModel
        return viewModel
    }

    func getSuggestedItemsTableViewCellViewModel() -> SuggestedItemsTableViewCellViewModelProtocol {
        SuggestedItemsTableViewCellViewModel(
            itemNames: currentlySuggestedItems,
            delegate: self
        )
    }

    func getItemNotesViewTableViewCellViewModel() -> ItemNotesViewTableViewCellViewModelProtocol? {
        guard let note = currentNoteText else {
            return nil
        }

        return ItemNotesViewTableViewCellViewModel(note: note)
    }

    func getItemNotesEditTableViewCellViewModel() -> ItemNotesEditTableViewCellViewModelProtocol {
        let editable = context != .view
        let viewModel = ItemNotesEditTableViewCellViewModel(
            notes: currentNoteText,
            editable: editable,
            delegate: self)
        notesRowDelegate = viewModel
        return viewModel
    }

    func getItemPropsViewCellViewModelProtocol() -> ItemPropsTableViewCellViewModelProtocol {
        var properties: [ItemProperty] = []
        if let category = currentCategory, let name = category.displayName {
            let propertyData = ItemPropertyData(
                imageName: category.getAssociatedImageName(),
                title: name,
                active: true)
            let property = ItemProperty.category(propertyData)
            properties.append(property)
        } else if context != .view {
            let propertyData = ItemPropertyData(
                imageName: .categoriesExtraDark,
                title: "No category",
                active: false)
            let property = ItemProperty.category(propertyData)
            properties.append(property)
        }

        if let quantityPropertyData = getQuantityPropertyData() {
            let property = ItemProperty.quantity(quantityPropertyData)
            properties.append(property)
        }

        let userInteractionEnabled = context != .view
        var actionButtonContext: ItemPropsTVCVMActionButtonContext = .add
        var actionButtonState: ItemPropsTVCVMActionButtonState
        if context == .view {
            actionButtonState = .hidden
        } else {
            actionButtonState = actionButtonEnabled ? .enabled : .disabled
            actionButtonContext = context == .add ? .add : .save
        }

        let viewModel = ItemPropsTableViewCellViewModel(
            properties: properties,
            userInteractionEnabled: userInteractionEnabled,
            actionButtonState: actionButtonState,
            actionButtonContext: actionButtonContext,
            delegate: self)

        itemPropsRowDelegate = viewModel

        return viewModel
    }

    private func getQuantityPropertyData() -> ItemPropertyData? {
        if let quantity = currentQuantity {
            var title = quantity.asFormattedString ?? quantity.asString
            if let quantityTypeName = currentQuantityType?.name {
                title += " \(quantityTypeName)"
            }

            return ItemPropertyData(
                imageName: .quantity,
                title: title,
                active: true)
        } else if context != .view {
            return ItemPropertyData(
                imageName: .quantityExtraDark,
                title: "No quantity",
                active: false)
        }

        return nil
    }

    func getItemActionsViewTableViewCellViewModel() -> ItemActionsViewTableViewCellViewModelProtocol {
        ItemActionsViewTableViewCellViewModel(delegate: self)
    }

    // MARK: - Private functions

    private func setupDataSource() {
        if context == .add || context == .edit {
            self.dataSource = [.nameEdit, .notesEdit, .props]
        } else {
            var dataSource: [ItemViewRow] = [.nameView]

            if currentNoteText != nil {
                dataSource.append(.notesView)
            }

            if currentCategory != nil || currentQuantity != nil {
                dataSource.append(.props)
            }

            dataSource.append(.actionsView)

            self.dataSource = dataSource
        }
    }

    private func populateExistingItemProperties() {
        currentItemNameText = listItem?.name
        currentCategory = listItem?.categoryV2
        currentNoteText = listItem?.notes
        currentQuantity = listItem?.quantity
        currentQuantityType = listItem?.quantityType
    }

    private func showApplyCategoryView() {
        let categories = delegate?.itemViewModelGetApplicableCategories(self) ?? []
        let viewModel = ApplyCategoryViewModel(
            categories: categories,
            selectedCategory: currentCategory,
            itemName: currentItemNameText,
            delegate: self)

        viewControllerDelegate?.itemViewModelPresentAddCategoryView(
            self,
            withViewModel: viewModel)
    }

    private func showApplyQuantityView() {
        let viewModel = ApplyQuantityViewModel(
            currentQuantity: currentQuantity,
            currentType: currentQuantityType,
            itemName: currentItemNameText,
            delegate: self)

        viewControllerDelegate?.itemViewModelPresentAddQuantityView(
            self,
            withViewModel: viewModel)
    }

    private func reloadPropertiesRow() {
        guard let row = dataSource.firstIndex(of: .props) else {
            return
        }

        let indexPath = IndexPath(row: row, section: 0)
        viewControllerDelegate?.itemViewModel(self, reloadRowAt: indexPath)
    }

    private func addOrReloadSuggestedItemsRow() {
        guard context != .view else {
            return
        }

        if let row = dataSource.firstIndex(of: .suggestedItems) {
            let indexPath = IndexPath(row: row, section: 0)
            viewControllerDelegate?.itemViewModel(self, reloadRowAt: indexPath)
        } else if dataSource.isNotEmpty {
            let row = 1
            dataSource.insert(.suggestedItems, at: row)
            let indexPath = IndexPath(row: row, section: 0)
            viewControllerDelegate?.itemViewModel(self, insertRowAt: indexPath)
        }
    }

    private func removeSuggestedItemsRowIfNeeded() {
        guard let row = dataSource.firstIndex(of: .suggestedItems) else {
            return
        }

        dataSource.remove(at: row)
        let indexPath = IndexPath(row: row, section: 0)
        viewControllerDelegate?.itemViewModel(self, removeRowAt: indexPath)
    }

    private func addOrUpdateItem() {
        switch context {
        case .add:
            addItem()
            performItemUpsertPostActions()
        case .edit:
            updateItem {
                self.performItemUpsertPostActions()
            }
        case .view:
            return
        }
    }

    private func addItem() {
        guard
            let name = currentItemNameText?.trimmingCharacters(in: .whitespacesAndNewlines),
            !name.isEmpty
        else {
            return
        }

        let notes = currentNoteText.isNilOrEmpty ? nil : currentNoteText
        let properties = ListItem.Properties(
            name,
            currentCategory,
            notes,
            currentQuantity,
            currentQuantityType)

        delegate?.itemViewModelAddItem(self, withProperties: properties) { item, error in
            if let error = error {
                self.log(.error, message: error.toString)
                let message = "We had trouble adding this item. Please try again."
                self.presentErrorAlert(message: message)
                return
            }

            self.recentlyAddedListItem = item
        }
    }

    private func updateItem(completion: @escaping () -> Void) {
        guard
            var listItem = listItem,
            let name = currentItemNameText?.trimmingCharacters(in: .whitespacesAndNewlines),
            !name.isEmpty
        else {
            return
        }

        listItem.name = name
        listItem.notes = currentNoteText.isNilOrEmpty ? nil : currentNoteText
        listItem.categoryV2 = currentCategory
        listItem.quantity = currentQuantity
        listItem.quantityType = currentQuantityType

        if let response = delegate?.itemViewModel(self, updateItem: listItem), let error = response.error {
            self.log(.error, message: error.toString)
            let message = "We had trouble updating this item. Please try again."
            self.presentErrorAlert(message: message)
            return
        }

        completion()
    }

    private func updateItemCheckedValue() {
        guard var listItem = listItem else {
            return
        }

        listItem.checked?.toggle()
        guard let response = delegate?.itemViewModel(self, updateItem: listItem) else {
            return
        }

        if let error = response.error {
            self.log(.error, message: error.toString)
            let message = "We had trouble updating this item. Please try again."
            self.presentErrorAlert(message: message)
        } else if let updatedListItem = response.listItem {
            self.listItem = updatedListItem
            if let checked = updatedListItem.checked {
                self.nameViewRowDelegate?.itemViewModelCheckedValueUpdated(self, checked: checked)
            }
        }
    }

    private func resetView() {
        currentItemNameText = nil
        currentNoteText = nil
        if !persistCategory {
            currentCategory = nil
        }

        currentQuantity = nil
        currentQuantityType = nil

        nameEditRowDelegate?.itemViewModelUpdateTextField(self, text: nil)
        nameEditRowDelegate?.itemViewModelMakeFirstResponder(self)
        notesRowDelegate?.itemViewModelUpdateTextView(self, text: nil)
    }

    private func changeToEditContext() {
        updateContextAndReload(.edit)
        viewControllerDelegate?.itemViewModelMakeNameRowFirstResponder(self)
    }

    private func moveOptionSelected() {
        guard let listNameAndIds = delegate?.itemViewModelGetAllListNamesAndIds(self) else {
            return
        }

        let viewModel = MoveListItemViewModel(
            listItemName: listItem?.name,
            listNamesAndIds: listNameAndIds,
            delegate: self)
        viewControllerDelegate?.itemViewModelPresentMoveListItemView(self, withViewModel: viewModel)
    }

    private func removeOptionSelected() {
        viewControllerDelegate?.itemViewModelPresentConfirmCancelAlert(
            self,
            title: "Remove item?",
            message: "This action cannot be undone") { deleteConfirmed in
            guard
                deleteConfirmed,
                let item = self.listItem
            else {
                return
            }

            self.removeItem(item) { removed in
                if removed {
                    self.viewControllerDelegate?.itemViewModelDismissSelf(self, completion: nil)
                }
            }
        }
    }

    private func removeItem(_ item: ListItem, completion: ((Bool) -> Void)? = nil) {
        delegate?.itemViewModel(self, removeItem: item) { error in
            guard error == nil else {
                self.viewControllerDelegate?.itemViewModelPresentOkAlert(
                    self,
                    title: "Error",
                    message: "We had trouble removing this item. Please try again.")
                completion?(false)
                return
            }
            completion?(true)
        }
    }

    private func updateContextAndReload(_ context: ItemViewContext) {
        self.context = context
        setupDataSource()
        viewControllerDelegate?.itemViewModelReloadTableView(self)
    }

    private func updateCurrentlySuggestedItems() {
        guard
            let currentItemNameText = currentItemNameText,
            !currentItemNameText.isEmpty
        else {
            removeSuggestedItemsRowIfNeeded()
            return
        }

        delegate?.itemViewModel(self, getItemNamesForQuery: currentItemNameText) { suggestedItems in
            self.currentlySuggestedItems = suggestedItems.count < 4 ?
                suggestedItems :
                Array(suggestedItems[0..<3])
        }
    }

    private func performDuplicateItemReconciliation(
        name: String,
        duplicateItem existingItem: ListItem
    ) {
        let title = "'\(name)' Already Exists"
        let message = "What would you like to do?"

        let editOption = AlertOption(title: "Edit Existing Item") {
            self.editExistingItem(existingItem)
        }
        let overwriteOption = AlertOption(title: "Overwrite Existing Item") {
            self.overwriteExistingItem(existingItem)
        }
        var options = [editOption, overwriteOption]

        if existingItem.checked ?? false {
            let uncheckOption = AlertOption(title: "Uncheck Existing Item") {
                self.uncheckExistingItem(existingItem)
            }
            options.prepend(uncheckOption)
        }

        viewControllerDelegate?.itemViewModelPresentMultiOptionAlert(
            title: title,
            message: message,
            options: options)
    }

    private func editExistingItem(_ existingItem: ListItem) {
        listItem = existingItem
        populateExistingItemProperties()
        changeToEditContext()
    }

    private func overwriteExistingItem(_ existingItem: ListItem) {
        listItem = existingItem
        updateItem {
            self.listItem = nil
            self.performItemUpsertPostActions()
        }
    }

    private func uncheckExistingItem(_ existingItem: ListItem) {
        var existingItemCopy = existingItem
        existingItemCopy.checked = false

        guard let response = delegate?.itemViewModel(self, updateItem: existingItemCopy) else {
            return
        }

        if let error = response.error {
            self.log(.error, message: error.toString)
            let message = "We had trouble updating this item. Please try again."
            self.presentErrorAlert(message: message)
            return
        }

        self.performItemUpsertPostActions()
    }

    private func performItemUpsertPostActions() {
        switch context {
        case .add:
            showItemAddToast()
            resetView()
        case .edit:
            viewControllerDelegate?.itemViewModelDismissSelf(self, completion: nil)
        default:
            return
        }
    }

    private func showItemAddToast() {
        var msgSuffix = "item"
        if let itemName = currentItemNameText {
            msgSuffix = "'\(itemName)'"
        }
        let message = "Added \(msgSuffix)"
        viewControllerDelegate?.itemViewModelShowToast(self, message: message) { didTap in
            guard
                didTap,
                let item = self.recentlyAddedListItem
            else {
                return
            }

            self.removeItem(item)
        }
    }

    private func presentErrorAlert(
        title: String = "Error",
        message: String = "We had trouble performing this action. Please try again"
    ) {
        viewControllerDelegate?.itemViewModelPresentOkAlert(
            self,
            title: title,
            message: message)
    }
}

// MARK: - ItemNameViewTableViewCellViewModelDelegate

extension ItemViewModel: ItemNameViewTableViewCellViewModelDelegate {
    func itemNameViewTableViewCellViewModelCheckmarkButtonTapped(
        _ itemNameViewTableViewCellViewModel: ItemNameViewTableViewCellViewModelProtocol
    ) {
        updateItemCheckedValue()
    }

    func itemNameViewTableViewCellViewModelCloseButtonTapped(
        _ itemNameViewTableViewCellViewModel: ItemNameViewTableViewCellViewModelProtocol
    ) {
        viewControllerDelegate?.itemViewModelDismissSelf(self, completion: nil)
    }
}

// MARK: - ItemNameEditTableViewCellViewModelDelegate

extension ItemViewModel: ItemNameEditTableViewCellViewModelDelegate {
    func itemNameEditTableViewCellViewModel(
        _ itemNameTableViewCellViewModel: ItemNameEditTableViewCellViewModelProtocol,
        textfieldTextUpdated text: String
    ) {
        currentItemNameText = text
    }

    func itemNameEditTableViewCellViewModelClosedButtonTapped(
        _ itemNameTableViewCellViewModel: ItemNameEditTableViewCellViewModelProtocol
    ) {
        viewControllerDelegate?.itemViewModelDismissSelf(self, completion: nil)
    }
}

// MARK: - SuggestedItemsTableViewCellViewModelDelegate

extension ItemViewModel: SuggestedItemsTableViewCellViewModelDelegate {
    func suggestedItemsTableViewCellViewModel(
        _ suggestedItemsTableViewCellViewModel: SuggestedItemsTableViewCellViewModelProtocol,
        suggestedItemChosen itemName: String
    ) {
        currentItemNameText = itemName
        nameEditRowDelegate?.itemViewModelUpdateTextField(self, text: currentItemNameText)
    }

    func suggestedItemsTableViewCellViewModel(
        _ suggestedItemsTableViewCellViewModel: SuggestedItemsTableViewCellViewModelProtocol,
        suggestedItemLongPressed itemName: String
    ) {
        let title = "Remove \(itemName)?"
        let message = "This shows because you have added this item before"
        viewControllerDelegate?.itemViewModelPresentConfirmCancelAlert(
            self,
            title: title,
            message: message) { removeConfirmed in
                if removeConfirmed {
                    self.delegate?.itemViewModel(self, removeSuggestedItem: itemName) { error in
                        guard error == nil else {
                            self.presentErrorAlert()
                            return
                        }

                        self.updateCurrentlySuggestedItems()
                    }
                }
            }
    }
}

// MARK: - ItemNotesEditTableViewCellViewModelDelegate

extension ItemViewModel: ItemNotesEditTableViewCellViewModelDelegate {
    func itemNotesEditTableViewCellViewModel(
        _ itemNotesTableViewCellViewModel: ItemNotesEditTableViewCellViewModelProtocol,
        noteTextUpdated text: String?
    ) {
        currentNoteText = text
    }
}

// MARK: - ItemPropertiesTableViewCellViewModelDelegate

extension ItemViewModel: ItemPropsTableViewCellViewModelDelegate {
    func itemPropsTableViewCellViewModel(
        _ itemPropertiesTableViewCellViewModel: ItemPropsTableViewCellViewModelProtocol,
        propertyButtonTapped property: ItemProperty
    ) {
        switch property {
        case .category:
            showApplyCategoryView()
        case .quantity:
            showApplyQuantityView()
        }
    }

    func itemPropsTableViewCellViewModelAddButtonTapped(
        _ itemPropertiesTableViewCellViewModel: ItemPropsTableViewCellViewModelProtocol
    ) {
        guard let currentItemName = currentItemNameText else {
            return
        }

        guard
            let existingItem = delegate?.itemViewModelGetExistingItem(
                self,
                withName: currentItemName),
            existingItem.uuid != listItem?.uuid
        else {
            addOrUpdateItem()
            return
        }

        performDuplicateItemReconciliation(name: currentItemName, duplicateItem: existingItem)
    }
}

// MARK: - ItemActionsViewTableViewCellViewModelDelegate

extension ItemViewModel: ItemActionsViewTableViewCellViewModelDelegate {
    func itemActionsViewTableViewCellViewModel(
        _ itemViewOptionsTableViewCellViewModel: ItemActionsViewTableViewCellViewModel,
        optionSelected option: ItemActionsViewOption
    ) {
        switch option {
        case .edit:
            changeToEditContext()
        case .move:
            moveOptionSelected()
        case .remove:
            removeOptionSelected()
        }
    }

    func itemActionsViewTableViewCellViewModelGetOtherListsCount(
        _ itemActionsViewTableViewCellViewModel: ItemActionsViewTableViewCellViewModel
    ) -> Int {
        delegate?.itemViewModelGetAllListNamesAndIds(self)?.count ?? 0
    }
}

// MARK: - ApplyCategoryViewModelDelegate

extension ItemViewModel: ApplyCategoryViewModelDelegate {
    func applyCategoryViewModel(
        _ applyCategoryViewModel: CategoriesViewModelProtocol,
        selectCategoryUpdated category: Category?
    ) {
        currentCategory = category
        persistCategory = false
    }

    func applyCategoryViewModelAddCategory(
        _ applyCategoryViewModel: CategoriesViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        delegate?.itemViewModelAddCategory(self, name: name, commonCategory: commonCategory) {
            completion($0, $1)
        }
    }
}

// MARK: - ApplyQuantityViewModelDelegate

extension ItemViewModel: ApplyQuantityViewModelDelegate {
    func applyQuantityViewModelGetQuantityTypes(
        _ applyQuantityViewModel: ApplyQuantityViewModel
    ) -> [QuantityType]? {
        delegate?.itemViewModelGetQuantityTypes(self)
    }

    func applyQuantityViewModelAddQuantityType(
        _ applyQuantityViewModel: ApplyQuantityViewModel,
        name: String
    ) -> Error? {
        delegate?.itemViewModelAddQuantityType(self, name: name)
    }

    func applyQuantityViewModel(
        _ applyQuantityViewModel: ApplyQuantityViewModel,
        valueUpdated newValue: Int?
    ) {
        currentQuantity = newValue
    }

    func applyQuantityViewModel(
        _ applyQuantityViewModel: ApplyQuantityViewModel,
        typeUpdated type: QuantityType?
    ) {
        currentQuantityType = type
    }
}

// MARK: - MoveListItemViewModelDelegate

extension ItemViewModel: MoveListItemViewModelDelegate {
    func moveListItemViewModel(
        _ moveListItemViewModel: MoveListItemViewModelProtocol,
        moveItemToNewListWithId listId: String
    ) {
        guard let listItem = listItem else {
            let msg = "We had trouble moving this item. Please try again."
            presentErrorAlert(message: msg)
            return
        }

        delegate?.itemViewModelMoveListItem(self, listItem: listItem, toListWithId: listId)
        viewControllerDelegate?.itemViewModelDismissSelf(self, completion: nil)
    }
}
