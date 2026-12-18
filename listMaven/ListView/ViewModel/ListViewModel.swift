import Foundation
import UIKit

protocol ListViewModelDetailsViewModelDelegate: AnyObject {
    func listViewModel(
        _ listViewModel: ListViewModelProtocol,
        listUpdated list: List
    )
}

// swiftlint:disable:next type_body_length
class ListViewModel: ListViewModelProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        list: List,
        dataSourceRef: ListViewModelDataSourceProtocol? = nil,
        delegate: ListViewModelDelegate? = nil
    ) {
        self.list = list
        self.dataSourceRef = dataSourceRef ?? ListViewModelDataSource(list: list)
        self.delegate = delegate
    }

    // MARK: - Private properties

    private var list: List

    private let dataSourceRef: ListViewModelDataSourceProtocol

    private var dataSource: ListViewModelDataSourceProtocol.DataSource {
        dataSourceRef.dataSource
    }

    private var listDetailsViewModel: TableViewActionButtonViewModelProtocol {
        let viewModel = ListDetailsViewModel(list: list, delegate: self)
        listDetailsViewDelegate = viewModel
        return viewModel
    }

    private var categorySortStyleViewModel: CategorySortStyleViewModelProtocol {
        var categories = list.items?.uniqueCategories ?? []
        if categories.count < 2 {
            categories = []
        }

        let viewModel = CategorySortStyleViewModel(
            categories: categories,
            categorySortStyle: list.categorySortStyle,
            categorySortOrder: list.categoryOrder,
            listName: listNameText,
            dismissButtonStyle: .rightBarButton(title: "Close"),
            delegate: self)
        categorySortStyleViewDelegate = viewModel

        return viewModel
    }

    // MARK: - Public Properties

    lazy var dynamicLinkService: DynamicLinkServiceProtocol = DynamicLinkService()

    var notificationCenter: MavenNotificationCenterProtocol = MavenNotificationCenter()

    var listNameText: String {
        list.name ?? "List"
    }

    var optionsButtonMenu: UIMenu {
        let actions = ListViewOption.allCases.map {
            buildUIMenuElement(from: $0)
        }

        return UIMenu(children: actions)
    }

    var emptyStateTitleText: NSAttributedString {
        StringUtils.createCenteredImageTitleAttrText(
            firstString: "Tap ",
            secondString: " to add an item",
            image: mavenImage.get(.plusGray),
            imageSideLength: 15,
            textColor: colors.get(.labelSecondary),
            font: MavenFonts.latoSemiBold.withSize(17))
    }

    var emptyStateImageName: ImageName {
        .groceryBasketHero
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var mavenTheme: MavenThemeProtocol = MavenTheme.shared

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: ListViewModelDelegate?

    weak var viewControllerDelegate: ListViewModelViewControllerDelegate?

    weak var categorySortStyleViewDelegate: ListViewModelCategorySortStyleViewDelegate?

    weak var itemSortStyleViewDelegate: ListViewModelItemSortStyleViewDelegate?

    weak var listDetailsViewDelegate: ListViewModelDetailsViewModelDelegate?

    // MARK: - Public Methods

    func getDataSource() -> ListViewModelDataSourceProtocol.DataSource {
        dataSource
    }

    func getHeightForHeaderInSection(_ section: Int) -> CGFloat {
        let sectionData = dataSource[section].sectionData
        switch sectionData.type {
        case .uncategorized:
            return ListViewHeaderHeight.zero.rawValue
        case .categorized:
            return ListViewHeaderHeight.normal.rawValue
        }
    }

    func getRowHeight(at indexPath: IndexPath) -> CGFloat {
        guard let item = dataSource.getListItem(at: indexPath) else {
            return 0
        }

        switch (item.notes, item.quantity) {
        case (nil, nil):
            return ListViewRowHeight.nameOnly.rawValue
        case (.some, nil):
            return ListViewRowHeight.nameAndNotes.rawValue
        case (nil, .some):
            return ListViewRowHeight.nameAndProperties.rawValue
        default:
            return ListViewRowHeight.nameAndNotesAndProperties.rawValue
        }
    }

    func showHeaderForSection(_ section: Int) -> Bool {
        switch dataSource[section].sectionData.type {
        case .uncategorized:
            return false
        case .categorized:
            return true
        }
    }

    func rowSwipedDestructiveAction(
        at indexPath: IndexPath,
        completion: @escaping (Bool) -> Void
    ) {
        guard let item = dataSource.getListItem(at: indexPath) else {
            return
        }

        removeListItem(item) { error in
            let removed = error == nil
            completion(removed)
        }
    }

    private func removeListItem(
        _ item: ListItem,
        completion: @escaping (Error?) -> Void
    ) {
        delegate?.listViewModel(self, removeListItem: item, fromList: list) { error in
            if let error = error {
                self.log(.error, message: error.toString)
                let message = "We had trouble removing this item. Please try again."
                self.presentErrorAlert(message: message)
                completion(error)
                return
            }

            self.showItemRemovedToast(item)
            self.viewControllerDelegate?.listViewModelShouldRefreshView(self, animate: true)
            completion(nil)
        }
    }

    private func showItemRemovedToast(_ item: ListItem) {
        var msgSuffix = "item"
        if let itemName = item.name {
            msgSuffix = "'\(itemName)'"
        }
        let message = "Removed \(msgSuffix)"
        viewControllerDelegate?.listViewModelShowTitleUndoToast(self, message: message) { didTap in
            if didTap {
                self.delegate?.listViewModel(self, addListItem: item, toList: self.list) { addedItem, error in
                    guard
                        error == nil,
                        let addedItem = addedItem
                    else {
                        self.log(.error, message: error.toStringElseNil, error: error)
                        return
                    }

                    self.handleAddedListItem(addedItem)
                }
            }
        }
    }

    func addButtonTapped() {
        showItemView(forContext: .add)
    }

    func optionsButtonTapped() {
        buildAndShowListOptionsActionSheet()
    }

    func rowSelected(at indexPath: IndexPath) {
        guard let item = dataSource.getListItem(at: indexPath) else {
            return
        }

        showItemView(forContext: .view, item: item)
    }

    private func toggleItemCheckedState(_ listItem: ListItem) {
        var mutableListItem = listItem
        mutableListItem.checked?.toggle()
        _ = updateListItem(mutableListItem)
    }

    // TODO: this is strictly following the reactive approach
    func itemRowMoved(
        from sourceIndexPath: IndexPath,
        to destIndexPath: IndexPath
    ) {
        guard var listItem = dataSource.getListItem(at: sourceIndexPath) else {
            return
        }

        dataSourceRef.move(from: sourceIndexPath, to: destIndexPath)
        viewControllerDelegate?.listViewModelShouldRefreshView(
            self,
            animate: false)

        let newCategory = dataSourceRef.getSectionCategory(at: destIndexPath.section)
        if listItem.categoryV2 != newCategory, let index = list.items?.firstIndex(ofId: listItem.uuid) {
            listItem.categoryV2 = newCategory
            list.items?[index] = listItem
        }

        updateListForCustomSortStyle()
    }

    private func updateListForCustomSortStyle() {
        list.listItemSortStyle = .custom
        list.listItemOrder = dataSource.allListItems.ids

        delegate?.listViewModel(
            self,
            updateList: list) { _ in }
    }

    // MARK: - View Model Getters

    func getListItemViewModel(
        at indexPath: IndexPath
    ) -> ListItemViewModelProtocol? {
        guard let listItem = dataSource.getListItem(at: indexPath) else {
            return nil
        }

        return ListItemViewModel(
            listItem: listItem,
            delegate: self)
    }

    func getListTableViewSectionHeaderViewModel(
        for section: Int
    ) -> ListTableViewSectionHeaderViewModelProtocol {
        let sectionData = dataSource[section].sectionData

        return ListTableViewSectionHeaderViewModel(
            identifier: sectionData.hashValue,
            sectionType: sectionData.type,
            itemCount: sectionData.uncheckedItemCount,
            collapsed: sectionData.collapsed,
            shouldShowUncheckAllOption: sectionData.shouldShowUncheckAllOption,
            showOptionsButton: true,
            delegate: self)
    }

    // MARK: - Private functions

    private func updateDataSource() {
        dataSourceRef.update(list: list)
    }

    private func removeList(
        completion: @escaping (Error?) -> Void
    ) {
        self.delegate?.listViewModel(self, shouldRemoveList: self.list) { error in
            completion(error)
        }
    }

    private func addListItem(
        properties: ListItem.Properties,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        delegate?.listViewModelAddListItem(self, fromProperties: properties, toList: list) { addedListItem, error in
            guard
                error == nil,
                let addedListItem = addedListItem
            else {
                self.log(.error, message: error.toStringElseNil, error: error)
                completion(nil, error)
                return
            }

            self.handleAddedListItem(addedListItem)
            completion(addedListItem, nil)
        }
    }

    private func handleAddedListItem(_ item: ListItem) {
        self.list.items?.append(item)
        self.updateDataSource()
        self.notificationCenter.post(name: .itemAdded, object: nil)

        if self.list.listItemSortStyle == .custom {
            self.list.listItemOrder = self.dataSource.allListItems.ids
            self.delegate?.listViewModel(
                self,
                updateList: self.list) { _ in }
        }
    }

    private func updateListItem(
        _ listItem: ListItem
    ) -> (ListItem?, Error?)? {
        delegate?.listViewModel(self, updateListItem: listItem, onList: list)
    }

    private func updateCategorySortStyle(
        _ sortStyle: List.CategorySortStyle,
        categoryOrder: [String]?
    ) {
        list.categorySortStyle = sortStyle
        if let categoryOrder = categoryOrder {
            list.categoryOrder = categoryOrder
        }

        delegate?.listViewModel(
            self,
            updateList: list) { _ in }
    }

    private func showItemView(
        forContext context: ItemViewContext,
        item: ListItem? = nil,
        category: Category? = nil
    ) {
        let persistCategory = context == .add && category != nil
        let viewModel = ItemViewModel(
            context: context,
            listItem: item,
            category: category,
            persistCategory: persistCategory,
            delegate: self)

        viewControllerDelegate?.listViewModelPresentItemView(
            self,
            withViewModel: viewModel)
    }

    private func moveItemToNewList(
        _ listItem: ListItem,
        listId destListId: String
    ) {
        guard let srcListId = list.uuid else {
            return
        }

        delegate?.listViewModel(
            self,
            shouldMoveListItem: listItem,
            fromListWithId: srcListId,
            toListWithId: destListId) { _ in }
    }

    private func updateListItemProperties(
        _ listItem: ListItem,
        withProperties properties: ListItem.Properties
    ) -> ListItem {
        var listItemCopy = listItem
        listItemCopy.name = properties.name
        listItemCopy.categoryV2 = properties.category
        listItemCopy.notes = properties.notes
        listItemCopy.quantity = properties.quantity

        return listItemCopy
    }

    private func renameListIfNeeded(_ text: String?) {
        guard
            let text = text,
            !text.isEmpty,
            text != listNameText
        else {
            viewControllerDelegate?.listViewModelUpdateListName(self)
            return
        }

        list.name = text
        delegate?.listViewModel(self, updateList: list) { _ in }
        viewControllerDelegate?.listViewModelUpdateListName(self)
    }

    private func buildUIMenuElement(
        from option: ListViewOption
    ) -> UIAction {
        let action = UIAction(title: option.title) { _ in
            self.handleListViewOption(option)
        }

        if let attributes = option.attributes {
            action.attributes = attributes
        }

        if let imageName = option.getImageName(theme: mavenTheme) {
            action.image = mavenImage.get(imageName)
        }

        return action
    }

    private func buildAndShowListOptionsActionSheet() {
        let actions = ListViewOption.allCases.map {
            buildActionSheetAction(fromListViewOption: $0)
        }

        viewControllerDelegate?.listViewModelShowActionSheet(
            self,
            title: nil,
            actions: actions)
    }

    private func buildActionSheetAction(
        fromListViewOption option: ListViewOption
    ) -> UIAlertAction {
        let action = UIAlertAction(
            title: option.title,
            style: option.style) { _ in
                self.handleListViewOption(option)
        }

        if let imageName = option.getImageName(theme: mavenTheme) {
            let actionImage = mavenImage.get(imageName)
            action.addImage(actionImage)
        }

        if let titleTextColor = option.titleTextColor {
            action.setTitleTextColor(colors.get(titleTextColor))
        }

        return action
    }

    private func handleListViewOption(_ option: ListViewOption) {
        switch option {
        case .details:
            viewControllerDelegate?.listViewModelPresentListDetailsView(
                self,
                viewModel: listDetailsViewModel)
        case .sendCopy:
            sendListCopy()
        case .remove:
            startListRemovalProcess()
        }
    }

    private func sendListCopy() {
        startLoadingAnimation()
        getSendListActivityItems { items, error in
            self.stopLoadingAnimation {
                guard
                    error == nil,
                    let items = items
                else {
                    self.handleSendListUrlError(error)
                    return
                }

                self.viewControllerDelegate?.listViewModelPresentActivityView(self, withItems: items)
            }
        }
    }

    private func startLoadingAnimation() {
        viewControllerDelegate?.listViewModelToggleLoadingAnimation(self, show: true, completion: nil)
    }

    private func stopLoadingAnimation(completion: @escaping () -> Void) {
        viewControllerDelegate?.listViewModelToggleLoadingAnimation(self, show: false) {
            completion()
        }
    }

    private func startListRemovalProcess() {
        guard !(list.items?.isEmpty ?? false) else {
            removeList { error in
                if let error = error {
                    self.log(.error, message: error.toString)
                    self.viewControllerDelegate?.listViewModelShowOkAlert(
                        self,
                        title: "Error",
                        message: "Error removing this list. Please try again.")
                    return
                } else {
                    self.viewControllerDelegate?.listViewModelShouldDismissView(self)
                }
            }
            return
        }

        let title = "Remove \(list.name ?? "this list")?"
        let message = "You will lose all data in this list"
        viewControllerDelegate?.listViewModelShowConfirmCancelAlert(
            self,
            title: title,
            message: message) { deleteConfirmed in
            if deleteConfirmed {
                self.removeList { error in
                    if let error = error {
                        self.log(.error, message: error.toString)
                        self.viewControllerDelegate?.listViewModelShowOkAlert(
                            self,
                            title: "Error",
                            message: "Error removing this list. Please try again.")
                        return
                    } else {
                        self.viewControllerDelegate?.listViewModelShouldDismissView(self)
                    }
                }
            }
        }
    }

    private func handleSendListUrlError(_ error: Error?) {
        var title: String = "Error"
        var message = "Unable to send list. Please try again."

        if case .listMaxSizeExceeded = error as? SendListLinkBuilderError {
            title = "List too large to send"
            message = "Please remove some items and try again."
        } else if case .networkNotConnectedError = error as? DynamicLinkServiceError {
            title = "No network connection"
            message = "Please reconnect and try again."
        }

        viewControllerDelegate?.listViewModelShowOkAlert(self, title: title, message: message)
    }

    private func buildAndShowSectionOptionsActionSheet(
        for sectionType: ListViewSectionType
    ) {
        let actions: [UIAlertAction] = SectionOption.allCases.compactMap {
            if $0 == .uncheckAll, !showUncheckAllOption(forSectionType: sectionType) {
                return nil
            }

            let sectionName = sectionType.displayValue ?? "Section"
            return buildActionSheetAction(
                fromSectionOption: $0,
                sectionName: sectionName,
                sectionType: sectionType)
        }

        viewControllerDelegate?.listViewModelShowActionSheet(
            self,
            title: nil,
            actions: actions)
    }

    private func buildActionSheetAction(
        fromSectionOption option: SectionOption,
        sectionName: String,
        sectionType: ListViewSectionType
    ) -> UIAlertAction {
        let action = UIAlertAction(
            title: option.getTitle(sectionName: sectionName),
            style: option.style) { _ in
                self.handleSectionOption(option, sectionType: sectionType, sectionName: sectionName)
        }

        if let imageName = option.getImageName(theme: mavenTheme) {
            let actionImage = mavenImage.get(imageName)
            action.addImage(actionImage)
        }

        if let titleTextColor = option.titleTextColor {
            action.setTitleTextColor(colors.get(titleTextColor))
        }

        return action
    }

    private func showUncheckAllOption(
        forSectionType sectionType: ListViewSectionType
    ) -> Bool {
        guard
            let listViewGroup = dataSource.getListViewGroup(fromSectionType: sectionType)
        else {
            return false
        }

        return listViewGroup.sectionData.shouldShowUncheckAllOption
    }

    private func handleSectionOption(
        _ sectionOption: SectionOption,
        sectionType: ListViewSectionType,
        sectionName: String
    ) {
        switch sectionOption {
        case .uncheckAll:
            uncheckAllItems(for: sectionType)
            updateSectionCollapsed(sectionType: sectionType, collapsed: false)
        case .reorder:
            viewControllerDelegate?.listViewModelPresentCategorySortStyleView(
                self,
                viewModel: categorySortStyleViewModel)
        case .addItem:
            guard case let .categorized(category: category) = sectionType else {
                return
            }

            showItemView(forContext: .add, category: category)
        case .remove:
            viewControllerDelegate?.listViewModelShowConfirmCancelAlert(
                self,
                title: "Delete all items from \(sectionName)?",
                message: nil) { confirm in
                    if confirm {
                        self.removeAllItems(for: sectionType)
                    }
            }
        }
    }

    // TODO: proabably should be delegated out
    private func uncheckAllItems(for sectionType: ListViewSectionType) {
        list.items?.forEach { item in
            if case let .categorized(category: category) = sectionType {
                list.items?.enumerated().forEach { index, item in
                    if item.categoryV2 == category {
                        list.items?[index].checked = false
                    }
                }
            }
        }

        delegate?.listViewModel(self, updateList: list) { _ in }
    }

    private func updateSectionCollapsed(sectionType: ListViewSectionType, collapsed: Bool) {
        list.updateSectionCollapsed(listViewSectionType: sectionType, collapsed: collapsed)
        delegate?.listViewModel(self, updateList: list) { _ in }
    }

    // TODO: proabably should be delegated out
    private func removeAllItems(for sectionType: ListViewSectionType) {
        list.items?.forEach { item in
            if case let .categorized(category: category) = sectionType {
                list.items?.enumerated().forEach { _, item in
                    if item.categoryV2 == category {
                        list.items?.removeAll {
                            $0.uuid == item.uuid
                        }
                    }
                }
            }
        }

        delegate?.listViewModel(self, updateList: list) { _ in }
    }

    private func getSendListActivityItems(
        completion: @escaping ([Any]?, Error?) -> Void
    ) {
        dynamicLinkService.getLinkForContext(.sendList, object: list) { url, error in
            guard
                error == nil,
                let url = url
            else {
                completion(nil, error)
                return
            }

            completion([url], error)
        }
    }

    private func presentErrorAlert(
        title: String = "Error",
        message: String = "We had trouble performing this action. Please try again"
    ) {
        viewControllerDelegate?.listViewModelShowOkAlert(
            self,
            title: title,
            message: message)
    }
}

// MARK: - CustomUITableViewDiffableDataSourceDelegate

extension ListViewModel: CustomUITableViewDiffableDataSourceDelegate {
    func customUITableViewDiffableDataSource(canEditRowAt indexPath: IndexPath) -> Bool {
        true
    }
}

// MARK: - ListItemViewModelDelegate

extension ListViewModel: ListItemViewModelDelegate {
    func checkedCircleButtonTapped(
        _ self: ListItemViewModelProtocol,
        listItem: ListItem
    ) {
        toggleItemCheckedState(listItem)
    }
}

// MARK: - ListTableViewSectionHeaderViewModelDelegate

extension ListViewModel: ListTableViewSectionHeaderViewModelDelegate {
    func listTableViewSectionHeaderViewModelCollapseButtonTapped(
        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol,
        id: Int
    ) {
        guard let listViewSection = dataSource.getListViewSection(fromHash: id) else {
            return
        }

        toggleCollapsedSection(listViewSection)
    }

    private func toggleCollapsedSection(_ listViewSection: ListViewSection) {
        list.addOrRemoveCollapsedSection(listViewSection.type)
        delegate?.listViewModel(self, updateList: list) { _ in }
    }

    func listTableViewSectionHeaderViewModel(
        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol,
        id: Int,
        optionSelected option: SectionOption
    ) {
        guard let listViewSection = dataSource.getListViewSection(fromHash: id) else {
            return
        }

        let sectionType = listViewSection.type
        let title = listViewSection.type.displayValue
        handleSectionOption(option, sectionType: sectionType, sectionName: title ?? "asdf")
    }

    func listTableViewSectionHeaderViewModelOptionsButtonTapped(
        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol,
        id: Int
    ) {
        guard let listViewSection = dataSource.getListViewSection(fromHash: id) else {
            return
        }

        buildAndShowSectionOptionsActionSheet(for: listViewSection.type)
    }

    func listTableViewSectionHeaderViewModelLongPressed(
        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol
    ) {
        viewControllerDelegate?.listViewModelPresentCategorySortStyleView(
            self,
            viewModel: categorySortStyleViewModel)
    }
}

// MARK: - ItemViewModelDelegate

extension ListViewModel: ItemViewModelDelegate {
    func itemViewModelAddItem(
        _ itemViewModel: ItemViewModelProtocol,
        withProperties properties: ListItem.Properties,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        addListItem(properties: properties) { listItem, error in
            self.viewControllerDelegate?.listViewModelShouldRefreshView(
                self,
                animate: true)
            guard let listItem = listItem else {
                return
            }

            if let indexPath = self.dataSourceRef.getIndexPathOfListItem(listItem) {
                self.viewControllerDelegate?.listViewModel(self, scrollToRowAt: indexPath)
            }

            completion(listItem, error)
        }
    }

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        updateItem item: ListItem
    ) -> (listItem: ListItem?, error: Error?)? {
        updateListItem(item)
    }

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        removeItem item: ListItem,
        completion: @escaping (Error?) -> Void
    ) {
        removeListItem(item) { completion($0) }
    }

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        getItemNamesForQuery query: String,
        completion: @escaping ([String]) -> Void
    ) {
        delegate?.listViewModel(self, getItemNamesForQuery: query) { completion($0) }
    }

    func itemViewModel(
        _ itemViewModel: ItemViewModelProtocol,
        removeSuggestedItem item: String,
        completion: @escaping (Error?) -> Void
    ) {
        delegate?.listViewModelRemoveHistoryItem(self, byName: item) { completion($0) }
    }

    func itemViewModelGetApplicableCategories(
        _ itemViewModel: ItemViewModelProtocol
    ) -> [Category] {
        let categories = delegate?.listViewModelGetApplicableCategories(self) ?? []
        let listCategories = self.list.items?.uniqueCategories ?? []
        let extraListCategories = listCategories.asSet.getComplementFrom(categories.asSet).asArray

        return categories + extraListCategories
    }

    func itemViewModelAddCategory(
        _ itemViewModel: ItemViewModelProtocol,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        delegate?.listViewModelAddCategory(self, name: name, commonCategory: commonCategory) {
            completion($0, $1)
        }
    }

    func itemViewModelGetQuantityTypes(
        _ itemViewModel: ItemViewModelProtocol
    ) -> [QuantityType] {
        delegate?.listViewModelGetQuantityTypes(self) ?? []
    }

    func itemViewModelAddQuantityType(
        _ itemViewModel: ItemViewModelProtocol,
        name: String
    ) -> Error? {
        delegate?.listViewModelAddQuantityType(self, name: name)
    }

    func itemViewModelAddRecentItemsButtonTapped(
        _ itemViewModel: ItemViewModelProtocol
    ) {
        let recentItems = delegate?.listViewModelGetRecentItems(self, query: nil) ?? []
        let viewModel = AddFromRecentItemsViewModel(items: recentItems, delegate: self)
        viewControllerDelegate?.listViewModelShowAddRecentItemsView(
            self,
            viewModel: viewModel)
    }

    func itemViewModelGetRecentItemCount(
        _ itemViewModel: ItemViewModelProtocol
    ) -> Int {
        delegate?.listViewModelGetRecentItemCount(self) ?? 0
    }

    func itemViewModelGetAllListNamesAndIds(
        _ itemViewModel: ItemViewModelProtocol
    ) -> [(listName: String, listId: String)]? {
        var listNamesAndIds = delegate?.listViewModelGetAllListNamesAndIds(self)
        listNamesAndIds?.removeAll { $0.listId == list.uuid }

        return listNamesAndIds
    }

    func itemViewModelMoveListItem(
        _ itemViewModel: ItemViewModelProtocol,
        listItem: ListItem,
        toListWithId listId: String
    ) {
        moveItemToNewList(listItem, listId: listId)
    }

    func itemViewModelGetExistingItem(
        _ itemViewModel: ItemViewModelProtocol,
        withName name: String
    ) -> ListItem? {
        list.items?.first(name: name)
    }
}

// MARK: - CategorySortStyleViewModelDelegate

extension ListViewModel: CategorySortStyleViewModelDelegate {
    func categorySortStyleViewModel(
        _ categorySortStyleViewModel: CategorySortStyleViewModelProtocol,
        sortStyleUpdated sortStyle: List.CategorySortStyle,
        categoryOrder: [String]?
    ) {
        updateCategorySortStyle(sortStyle, categoryOrder: categoryOrder)
    }
}

// MARK: - AllListsViewModelListViewModelDelegate

extension ListViewModel: AllListsViewModelListViewModelDelegate {
    func allListsViewModelGetListId(
        _ allListsViewModel: AllListsViewModelProtocol
    ) -> String? {
        list.uuid
    }

    func allListsViewModel(
        _ allListsViewModel: AllListsViewModelProtocol,
        listUpdated list: List
    ) {
        self.list = list
        updateDataSource()
        viewControllerDelegate?.listViewModelShouldRefreshView(
            self,
            animate: true)

        propagateSortStylesIfNeeded()
    }

    private func propagateSortStylesIfNeeded() {
        propagateSortStyleToItemSortStyleViewModelIfNeeded()
        propagateSortStyleToCategorySortStyleViewModelIfNeeded()
    }

    private func propagateSortStyleToItemSortStyleViewModelIfNeeded() {
        guard
            itemSortStyleViewDelegate != nil,
            let itemSortStyle = list.listItemSortStyle
        else {
            return
        }

        itemSortStyleViewDelegate?.listViewModel(
            self,
            sortStyleUpdated: itemSortStyle)
    }

    private func propagateSortStyleToCategorySortStyleViewModelIfNeeded() {
        guard
            categorySortStyleViewDelegate != nil,
            let categorySortStyle = list.categorySortStyle
        else {
            return
        }

        categorySortStyleViewDelegate?.listViewModel(
            self,
            sortStyleUpdated: categorySortStyle,
            categoryOrder: list.categoryOrder)
    }
}

// MARK: - AddFromRecentItemViewModelDelegate

extension ListViewModel: AddFromRecentItemViewModelDelegate {
    func addFromRecentItemsViewModelGetRecentItems(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol,
        query: String?
    ) -> [RecentItemData] {
        delegate?.listViewModelGetRecentItems(self, query: query) ?? []
    }

    func addFromRecentItemsViewModel(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol,
        removeRecentItem itemName: String,
        completion: @escaping (Error?) -> Void
    ) {
        delegate?.listViewModelRemoveHistoryItem(self, byName: itemName) { completion($0) }
    }

    func addFromRecentItemsViewModel(
        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol,
        addRecentItems recentItemData: [RecentItemData]
    ) {
        delegate?.listViewModel(self, addRecentItems: recentItemData, toList: list)
    }
}

// MARK: - ListDetailsViewModelDelegate

extension ListViewModel: ListDetailsViewModelDelegate {
    func listDetailsViewModel(
        _ listDetailsViewModel: ListDetailsViewModel,
        listNameUpdated newName: String
    ) {
        renameListIfNeeded(newName)
    }

    func listDetailsViewModel(
        _ listDetailsViewModel: ListDetailsViewModel,
        itemSortStyleUpdated sortStyle: List.ItemSortStyle
    ) {
        list.listItemSortStyle = sortStyle
        delegate?.listViewModel(
            self,
            updateList: list) { _ in }
    }

    func listDetailsViewModel(
        _ listDetailsViewModel: ListDetailsViewModel,
        sortStyleUpdated sortStyle: List.CategorySortStyle,
        categoryOrder: [String]?
    ) {
        updateCategorySortStyle(sortStyle, categoryOrder: categoryOrder)
    }

    func listDetailsViewModelShouldRemoveList(
        _ listDetailsViewModel: ListDetailsViewModel,
        completion: @escaping (Error?) -> Void
    ) {
        removeList { error in
            if let error = error {
                self.log(.error, message: error.toString)
                completion(error)
                return
            }

            self.viewControllerDelegate?.listViewModelShouldDismissView(self)
        }
    }

    func listDetailsViewModel(
        _ listDetailsViewModel: ListDetailsViewModel,
        hideDoneItemsToggled hide: Bool
    ) {
        list.hideDoneItems = hide
        self.delegate?.listViewModel(
            self,
            updateList: self.list) { error in
                guard error == nil else {
                    return
                }

                self.listDetailsViewDelegate?.listViewModel(
                    self,
                    listUpdated: self.list)
        }
    }
}
