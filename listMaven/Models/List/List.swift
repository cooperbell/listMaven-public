import Foundation

struct List: Equatable, Codable, Hashable {
    var uuid: String?
    var name: String?
    var createdDate: Date?
    var items: [ListItem]?

    // TODO: move to new struct `Preferences`
    var listItemSortStyle: ItemSortStyle?
    var listItemOrder: [String]?
    var categorySortStyle: CategorySortStyle?
    var categoryOrder: [String]?
    var collapsedSections: [ListViewSectionType]?
    var collapsedDoneSections: [ListViewSectionType]?
    var hideDoneItems: Bool?

    // MARK: - Init

    init(
        uuid: String?,
        name: String?,
        createdDate: Date?,
        items: [ListItem] = [],
        listItemSortStyle: ItemSortStyle? = .dateCreated,
        listItemOrder: [String]? = nil,
        categorySortStyle: CategorySortStyle? = .aToz,
        categoryOrder: [String]? = nil,
        collapsedSections: [ListViewSectionType]? = nil,
        collapsedDoneSections: [ListViewSectionType]? = nil,
        hideDoneItems: Bool?
    ) {
        self.uuid = uuid
        self.name = name
        self.createdDate = createdDate
        self.items = items
        self.listItemSortStyle = listItemSortStyle
        self.listItemOrder = listItemOrder
        self.categorySortStyle = categorySortStyle
        self.categoryOrder = categoryOrder
        self.collapsedSections = collapsedSections
        self.collapsedDoneSections = collapsedDoneSections
        self.hideDoneItems = hideDoneItems
    }

    init(_ rlmObj: ListRLM) {
        uuid = rlmObj._id
        name = rlmObj.name
        createdDate = rlmObj.createdDate
        items = rlmObj.items.map { ListItem($0) }
        listItemSortStyle = rlmObj.listItemSortStyleEnum
        listItemOrder = Array(rlmObj.listItemOrder)
        categorySortStyle = rlmObj.categorySortStyleEnum
        categoryOrder = Array(rlmObj.categoryOrder)
        collapsedSections = Array(rlmObj.collapsedSections).decodeAll()
        hideDoneItems = rlmObj.hideDoneItems
    }

    init(_ rlmObj: ListRLM, items: [ListItem]?) {
        uuid = rlmObj._id
        name = rlmObj.name
        createdDate = rlmObj.createdDate
        self.items = items
        listItemSortStyle = rlmObj.listItemSortStyleEnum
        listItemOrder = Array(rlmObj.listItemOrder)
        categorySortStyle = rlmObj.categorySortStyleEnum
        categoryOrder = Array(rlmObj.categoryOrder)
        collapsedSections = Array(rlmObj.collapsedSections).decodeAll()
        collapsedDoneSections = Array(rlmObj.collapsedDoneSections).decodeAll()
        hideDoneItems = rlmObj.hideDoneItems
    }

    // MARK: - Enum

    enum Key: String, CaseIterable {
        case owner
        case uuid
        case name
        case createdDate
        case items
        case listItemSortStyle
        case listItemOrder
        case categorySortStyle
        case categoryOrder
        case collapsedSections
        case collapsedDoneSections
        case hideDoneItems
    }

    enum ItemSortStyle: String, CaseIterable, Codable {
        case alphabetical
        case dateCreated
        case custom

        var toString: String {
            switch self {
            case .alphabetical:
                return "Alphabetical"
            case .dateCreated:
                return "Date Created"
            case .custom:
                return "Custom"
            }
        }

        var id: Int {
            switch self {
            case .alphabetical:
                return 0
            case .dateCreated:
                return 1
            case .custom:
                return 2
            }
        }

        static var nonCustomSortStyles: [ItemSortStyle] {
            [.alphabetical, .dateCreated]
        }
    }

    enum CategorySortStyle: String, CaseIterable, Codable {
        case aToz
        case zToA
        case custom

        var toString: String {
            switch self {
            case .aToz:
                return "A - Z"
            case .zToA:
                return "Z - A"
            case .custom:
                return "Custom"
            }
        }

        var id: Int {
            switch self {
            case .aToz:
                return 0
            case .zToA:
                return 1
            case .custom:
                return 2
            }
        }

        static var nonCustomSortStyles: [CategorySortStyle] {
            [.aToz, .zToA]
        }
    }
}

extension List: Reorderable {
    typealias OrderElement = String?
    var orderElement: OrderElement { uuid }
}
