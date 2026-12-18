import Foundation

// swiftlint:disable line_length
protocol DataManagementServiceProtocol: UserManagementServiceDelegate, ListManagementServiceDelegate, CategoryManagementServiceDelegate {
    // MARK: - Properties

    var storageContext: StorageContext { get set }
    var userManagementService: UserManagementServiceProtocol { get set }
    var listManagementService: ListManagementServiceProtocol { get set }
    var categoryManagementService: CategoryManagementServiceProtocol { get set }
    var addedItemDataManagementService: AddedItemDataManagementServiceProtocol { get set }
    var delegate: DataManagementServiceDelegate? { get set }

    // MARK: - User Operations

    var userCanUploadLocalData: Bool { get }

    func getUserProfileData() -> (userName: String?, email: String?)

    func updateUserName(_ userName: String) -> Error?

    func getDefaultListItemSortStyle() -> List.ItemSortStyle

    func updateDefaultListItemSortStyle(_ sortStyle: List.ItemSortStyle) -> Error?

    func getDefaultCategorySortStyle() -> List.CategorySortStyle

    func updateDefaultCategorySortStyle(_ sortStyle: List.CategorySortStyle) -> Error?

    // MARK: - List Operations

    func getLists(
        completion: @escaping ([List]) -> Void
    )

    func addNewList(
        name: String,
        completion: @escaping (List?, Error?) -> Void
    )

    func addNewList(
        _ list: List,
        completion: @escaping (List?, Error?) -> Void
    )

    func updateList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    )

    func removeList(
        _ list: List,
        completion: @escaping (Error?) -> Void
    )

    func removeAllLists(
        completion: @escaping (Error?) -> Void
    )

    func generateNewList(name: String) -> List

    func getListOrder(completion: @escaping ([String]) -> Void)

    func updateListOrder(
        order: [String],
        completion: @escaping (Error?) -> Void
    )

    // MARK: - List Item Operations

    func addListItem(
        _ listItem: ListItem,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    )

    func addListItem(
        fromProperties props: ListItem.Properties,
        toList list: List,
        completion: @escaping (ListItem?, Error?) -> Void
    )

    func updateListItem(
        _ listItem: ListItem,
        onList list: List
    ) -> (ListItem?, Error?)

    func removeListItem(
        _ listItem: ListItem,
        fromList list: List,
        completion: @escaping (Error?) -> Void
    )

    func moveListItemToNewList(
        _ listItem: ListItem,
        fromListWithId srcListId: String,
        toListWithId destListId: String,
        completion: @escaping (Error?) -> Void
    )

    // MARK: - Category Opertions

    func getCategories() -> [Category]

    func addCategory(
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    )

    func addCategory(
        _ category: Category,
        completion: @escaping (Error?) -> Void
    )

    func updateCategory(
        id: String,
        name: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Error?) -> Void
    )

    func removeCategory(
        _ category: Category
    ) -> Error?

    // MARK: - Quantity Type Operations

    func getQuantityTypes() -> [QuantityType]

    func addQuantityType(name: String) -> (newType: QuantityType?, error: Error?)

    func updateQuantityTypeName(uuid: String, newName: String) -> Error?

    func removeQuantityType(uuid: String) -> Error?

    // MARK: - Added Item Data Operations

    func getItemNamesForRootSubstring(
        _ query: String,
        completion: @escaping ([String]) -> Void
    )

    func removeSuggestedItem(
        name: String,
        completion: @escaping (Error?) -> Void
    )

    func removeAllAddedItemData(
        completion: @escaping (Error?) -> Void
    )

    func getRecentItemCount() -> Int

    func getRecentItems(
        query: String?
    ) -> [RecentItemData]

    func addRecentItems(
        _ recentItemData: [RecentItemData],
        toList list: List
    )

    // MARK: - Misc

    func mergeLocalDataToRealm()
}
