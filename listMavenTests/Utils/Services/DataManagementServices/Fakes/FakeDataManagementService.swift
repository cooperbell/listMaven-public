@testable import listMaven

class FakeDataManagementService: DataManagementServiceProtocol {
    func getQuantityTypes() -> [listMaven.QuantityType] {
        []
    }
    
    var addQuantityTypeStubReturnNewType: QuantityType?
    var addQuantityTypeStubReturnError: Error?

    func addQuantityType(name: String) -> (newType: listMaven.QuantityType?, error: Error?) {
        (newType: addQuantityTypeStubReturnNewType, error: addQuantityTypeStubReturnError)
    }
    
    var updateQuantityTypeNameStubError: Error?

    func updateQuantityTypeName(uuid: String, newName: String) -> Error? {
        updateQuantityTypeNameStubError
    }
    
    var removeQuantityTypeStubError: Error?

    func removeQuantityType(uuid: String) -> Error? {
        removeQuantityTypeStubError
    }
    
    var userCanUploadLocalData: Bool {
        false
    }
    
    func mergeLocalDataToRealm() { }
    
    var storageContext: StorageContext = .local
    var userManagementService: UserManagementServiceProtocol = FakeUserManagementService()
    var listManagementService: ListManagementServiceProtocol = FakeListManagementService()
    var categoryManagementService: CategoryManagementServiceProtocol = FakeCategoryManagementService()
    var addedItemDataManagementService: AddedItemDataManagementServiceProtocol = FakeAddedItemDataManagementService()
    var mavenCrypto: MavenCryptoProtocol = FakeMavenCrypto()
    var mavenUtils: MavenUtilsProtocol = FakeMavenUtils()
    var delegate: DataManagementServiceDelegate?
    var dbEnv: String = ""

    
    var getUserProfileDataCalled = false
    var getUserProfileDataStubReturn: (userName: String?, email: String?)?

    func getUserProfileData() -> (userName: String?, email: String?) {
        getUserProfileDataCalled = true
        return getUserProfileDataStubReturn ?? (userName: nil, email: nil)
    }
    
    var updateUserNameCapturedUserNameParam: String?
    var updateUserNameStubReturn: Error?
    
    func updateUserName(_ userName: String) -> Error? {
        updateUserNameCapturedUserNameParam = userName
        return updateUserNameStubReturn
    }

    var getListsCalled = false
    var getListsStubCompletion: [List]?
    
    func getLists(
        completion: @escaping ([List]) -> Void
    ) {
        getListsCalled = true
        completion(getListsStubCompletion ?? [])
    }

    var addNewListNameCapturedNameParam: String?
    var addNewListNameStubCompletion: (List?, Error?)?
    
    func addNewList(
        name: String,
        completion: @escaping (List?, Error?) -> Void
    ) {
        addNewListNameCapturedNameParam = name
        completion(
            addNewListNameStubCompletion?.0,
            addNewListNameStubCompletion?.1)
    }

    var addNewListCapturedListParam: List?
    var addNewListStubCompletion: (List?, Error?)?
    
    func addNewList(
        _ list: List,
        completion: @escaping (List?, Error?) -> Void
    ) {
        addNewListCapturedListParam = list
        completion(
            addNewListStubCompletion?.0,
            addNewListStubCompletion?.1)
    }
    
    var updateListCapturedListParam: List?
    var updateListStubCompletion: Error?
    
    func updateList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    ) {
        updateListCapturedListParam = list
        completion(updateListStubCompletion)
    }

    var removeListCapturedListParam: List?
    var removeListStubCompletion: Error?
    
    func removeList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    ) {
        removeListCapturedListParam = list
        completion(removeListStubCompletion)
    }
    
    var removeAllListsCalled = false
    var removeAllListsStubCompletion: Error?

    func removeAllLists(
        completion: @escaping (Error?) -> Void
    ) {
        removeAllListsCalled = true
        completion(removeAllListsStubCompletion)
    }

    var generateNewListCapturedNameParam: String?
    var generateNewListStubReturn: List?

    func generateNewList(
        name: String
    ) -> List {
        generateNewListCapturedNameParam = name
        return generateNewListStubReturn ?? ListFactory.stubList()
    }
    
    var getListOrderCalled = false
    var getListOrderStubCompletion: [String]?
    
    func getListOrder(completion: @escaping ([String]) -> Void) {
        getListOrderCalled = true
        completion(getListOrderStubCompletion ?? [])
    }

    var updateListOrderCapturedOrderParam: [String]?
    var updateListOrderStubCompletion: Error?

    func updateListOrder(
        order: [String],
        completion: @escaping (Error?) -> Void
    ) {
        updateListOrderCapturedOrderParam = order
        completion(updateListOrderStubCompletion)
    }
    
    var getDefaultListItemSortStyleCalled = false
    var getDefaultListItemSortStyleStubReturn: List.ItemSortStyle?

    func getDefaultListItemSortStyle() -> List.ItemSortStyle {
        getDefaultListItemSortStyleCalled = true
        return getDefaultListItemSortStyleStubReturn ?? .dateCreated
    }
    
    var updateDefaultListItemSortStyleCapturedSortStyle: List.ItemSortStyle?
    var updateDefaultListItemSortStyleStubReturn: Error?

    func updateDefaultListItemSortStyle(_ sortStyle: List.ItemSortStyle) -> Error? {
        updateDefaultListItemSortStyleCapturedSortStyle = sortStyle
        return updateDefaultListItemSortStyleStubReturn
    }
    
    var getDefaultCategorySortStyleCalled = false
    var getDefaultCategorySortStyleStubReturn: List.CategorySortStyle?

    func getDefaultCategorySortStyle() -> List.CategorySortStyle {
        getDefaultCategorySortStyleCalled = true
        return getDefaultCategorySortStyleStubReturn ?? .aToz
    }
    
    var updateDefaultCategorySortStyleCapturedSortStyle: List.CategorySortStyle?
    var updateDefaultCategorySortStyleStubReturn: Error?

    func updateDefaultCategorySortStyle(_ sortStyle: List.CategorySortStyle) -> Error? {
        updateDefaultCategorySortStyleCapturedSortStyle = sortStyle
        return updateDefaultCategorySortStyleStubReturn
    }

    func addListItem(
        _ listItem: listMaven.ListItem,
        toList list: listMaven.List,
        completion: @escaping (listMaven.ListItem?, Error?) -> Void
    ) {}

    var addListItemCapturedPropsParam: ListItem.Properties?
    var addListItemCapturedListParam: List?
    var addListItemStubCompletion: (ListItem?, Error?)?

    func addListItem(
        fromProperties props: ListItem.Properties,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        addListItemCapturedPropsParam = props
        addListItemCapturedListParam = list
        completion(
            addListItemStubCompletion?.0,
            addListItemStubCompletion?.1)
    }
    
    var updateListItemCapturedListItemParam: ListItem?
    var updateListItemCapturedOnListParam: List?
    var updateListItemStubCompletion: (ListItem?, Error?)?
    
    func updateListItem(
        _ listItem: ListItem,
        onList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    ) {
        updateListItemCapturedListItemParam = listItem
        updateListItemCapturedOnListParam = list
        completion(
            updateListItemStubCompletion?.0,
            updateListItemStubCompletion?.1)
    }

    var removeListItemCapturedListItem: ListItem?
    var removeListItemCapturedFromListParam: List?
    var removeListItemStubCompletion: Error?
    
    func removeListItem(
        _ listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    ) {
        removeListItemCapturedListItem = listItem
        removeListItemCapturedFromListParam = list
        completion(removeListItemStubCompletion)
    }

    var moveListItemToNewListCapturedListItemParam: ListItem?
    var moveListItemToNewListCapturedFromListWithIdParam: String?
    var moveListItemToNewListCapturedToListWithDataParam: String?
    var moveListItemToNewListStubCompletion: Error?
    
    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String,
        completion: @escaping (Error?) -> Void
    ) {
        moveListItemToNewListCapturedListItemParam = listItem
        moveListItemToNewListCapturedFromListWithIdParam = srcListId
        moveListItemToNewListCapturedToListWithDataParam = destListId
        completion(moveListItemToNewListStubCompletion)
    }

    var getItemNamesForRootSubstringCapturedQueryParam: String?
    var getItemNamesForRootSubstringStubCompletion: [String]?
    
    func getItemNamesForRootSubstring(
        _ query: String,
        completion: @escaping ([String]) -> Void
    ) {
        getItemNamesForRootSubstringCapturedQueryParam = query
        completion(getItemNamesForRootSubstringStubCompletion ?? [])
    }
    
    var removeSuggestedItemCapturedName: String?
    var removeSuggestedItemStubCompletion: Error?
    
    func removeSuggestedItem(
        name: String,
        completion: @escaping (Error?) -> Void
    ) {
        removeSuggestedItemCapturedName = name
        completion(removeSuggestedItemStubCompletion)
    }
    
    var removeAllAddedItemDataCalled = false
    var removeAllAddedItemDataStubCompletion: Error?
    
    func removeAllAddedItemData(
        completion: @escaping (Error?) -> Void
    ) {
        removeAllAddedItemDataCalled = true
        completion(removeAllAddedItemDataStubCompletion)
    }

    var getRecentItemCountCalled = false
    var getRecentItemCountStubReturn: Int?

    func getRecentItemCount() -> Int {
        getRecentItemCountCalled = true
        return getRecentItemCountStubReturn ?? 0
    }
    
    var getRecentItemsCapturedQueryParam: String?
    var getRecentItemsStubReturn: [RecentItemData]?

    func getRecentItems(query: String?) -> [RecentItemData] {
        getRecentItemsCapturedQueryParam = query
        return getRecentItemsStubReturn ?? []
    }
    
    var addRecentItemsCapturedRecentItemData: [RecentItemData]?
    var addRecentItemsCapturedToList: List?

    func addRecentItems(_ recentItemData: [RecentItemData], toList list: List) {
        addRecentItemsCapturedRecentItemData = recentItemData
        addRecentItemsCapturedToList = list
    }

    var getCategoriesCalled = false
    var getCategoriesStubReturn: [Category]?
    
    func getCategories() -> [Category] {
        getCategoriesCalled = true
        return getCategoriesStubReturn ?? []
    }

    var addCategoryByNameCapturedNameParam: String?
    var addCategoryByNameCapturedCommonCategoryParam: CommonCategory?
    var addCategoryByNameStubCompletion: (listMaven.Category?, Error?)?

    func addCategory(
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        addCategoryByNameCapturedNameParam = name
        addCategoryByNameCapturedCommonCategoryParam = commonCategory
        completion(
            addCategoryByNameStubCompletion?.0,
            addCategoryByNameStubCompletion?.1)
    }
    
    var addCategoryCapturedCategoryParam: listMaven.Category?
    var addCategoryStubCompletion: Error?
    
    func addCategory(
        _ category: listMaven.Category,
        completion: @escaping (Error?) -> Void
    ) {
        addCategoryCapturedCategoryParam = category
        completion(addCategoryStubCompletion)
    }

    var removeCategoryCapturedCategory: listMaven.Category?
    var removeCategoryStubReturn: Error?
    
    func removeCategory(_ category: Category) -> Error? {
        removeCategoryCapturedCategory = category
       return removeCategoryStubReturn
    }
    
    var updateCategoryCapturedIdParam: String?
    var updateCategoryCapturedNameParam: String?
    var updateCategoryCapturedCommonCategoryParam: CommonCategory?
    var updateCategoryStubCompletion: Error?
    
    func updateCategory(
        id: String,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Error?) -> Void
    ) {
        updateCategoryCapturedIdParam = id
        updateCategoryCapturedNameParam = name
        updateCategoryCapturedCommonCategoryParam = commonCategory
        completion(updateCategoryStubCompletion)
    }

    func userManagementService(_ userManagementService: UserManagementServiceProtocol, listOrderUpdated listOrder: [String]) {}
    
    func userManagementService(_ userManagementService: UserManagementServiceProtocol, firstNameUpdated firstName: String?) {}
    
    func listManagementService(_ listManagementService: ListManagementServiceProtocol, listsUpdated lists: [List]) {}
    
    func listManagementService(_ listManagementService: ListManagementServiceProtocol, listsUpdated lists: [ListRLM]) {}
    
    func listManagementService(_ listManagementService: ListManagementServiceProtocol, listUpdated list: List) {}
    
    func listManagementService(_ listManagementService: ListManagementServiceProtocol, listRemovedWithId id: String) {}
    
    func listManagementService(_ listManagementService: ListManagementServiceProtocol, listOrderUpdated listOrder: [String]) {}
    
    func categoryManagementService(_ categoryManagementService: CategoryManagementServiceProtocol, categoriesUpdated categories: [Category]) {}
}
