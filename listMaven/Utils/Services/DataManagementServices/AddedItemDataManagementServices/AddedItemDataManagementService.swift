import Foundation
import PorterStemmer2

protocol AddedItemDataManagementServiceProtocol {
    var storageContext: StorageContext { get set }
    var realmService: AddedItemDataRealmServiceProtocol? { get set }
    var localStorageService: LocalAddedItemDataStorageServiceProtocol { get set }
    var recentItemDataService: RecentItemDataServiceProtocol { get set }
    var recentItemCount: Int { get }
    var localDataExists: Bool { get }

    func getItemNamesForRootSubstring(_ query: String, completion: @escaping ([String]) -> Void)
    func recordAddedItemData(_ listItem: ListItem) -> Error?
    func removeAddedItemData(name: String) -> Error?
    func removeAllAddedItemData() -> Error?
    func getRecentItems(query: String?) -> [RecentItemData]
    func mergeLocalDataToRealm()
}

enum AddedItemDataManagementServiceError: Error {
    case badId(String?)
    case generalError(String?)
}

class AddedItemDataManagementService: AddedItemDataManagementServiceProtocol, MavenLoggerProtocol {
    // MARK: - Init

    init(
        storageContext: StorageContext,
        localStorageService: LocalAddedItemDataStorageServiceProtocol = LocalAddedItemDataStorageService(),
        realmService: AddedItemDataRealmServiceProtocol? = nil
    ) {
        self.localStorageService = localStorageService
        self.storageContext = storageContext

        if storageContext == .remote {
            self.realmService = realmService ?? AddedItemDataRealmService()
            self.realmService?.delegate = self
        }

        updateAddedItemData()
    }

    // MARK: - Public properties

    var storageContext: StorageContext

    var realmService: AddedItemDataRealmServiceProtocol?

    var localStorageService: LocalAddedItemDataStorageServiceProtocol

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    var stemmer = PorterStemmer(withLanguage: .English)

    var userDefaults: MavenUserDefaultsProtocol = MavenUserDefaults()

    var recentItemDataService: RecentItemDataServiceProtocol = RecentItemDataService()

    var recentItemCount: Int {
        recentItemDataService.getRecentItemCount(addedItemData)
    }

    var localDataExists: Bool {
        !localStorageService.getAddedItemData().isEmpty
    }

    var badIdError: AddedItemDataManagementServiceError {
        .badId("listItem uuid missing or malformed")
    }

    // MARK: - Private properties

    private var addedItemData: [AddedItemData] = []

    private enum Filename: String {
        case addedItemData
        case allItemNamesHistory
    }

    // MARK: - Public Methods

    func getItemNamesForRootSubstring(
        _ query: String,
        completion: @escaping ([String]) -> Void
    ) {
        guard
            let stemmedQuery = stemmer?.stem(query.sanitized)
        else {
            completion([])
            return
        }

        if FeatureFlags.suggestedItemStemMatching {
            let rawMatchCandidates = addedItemData.compactFilter {
                $0.name?.containsRootSubstring(
                    query,
                    ignoreExactMatch: true)
            }

            let stemCandidates = addedItemData.compactFilter {
                $0.stem?.containsRootSubstring(
                    stemmedQuery,
                    ignoreExactMatch: true)
            }

            let extraRawMatches = rawMatchCandidates.asSet.getComplementOf(stemCandidates.asSet) { $0.name }.asArray
            let itemNames = (stemCandidates + extraRawMatches).compactMap { $0.name }

            let trueSubstrings = itemNames.filter { $0.contains(query) }.sortByClosestLengthDescending(query)
            let stemSubstrings = itemNames.filter { !$0.contains(query) }.sortByClosestLengthDescending(query)

            let finalSuggestedItems = trueSubstrings + stemSubstrings
            completion(finalSuggestedItems)
        } else {
            let allNames = addedItemData.names
            let filteredByRootSubStr = allNames.filter { $0.containsRootSubstring(query, ignoreExactMatch: true) }
            let sortedFilteredNames = filteredByRootSubStr.sortedByCountAscending
            completion(sortedFilteredNames)
        }
    }

    func recordAddedItemData(
        _ listItem: ListItem
    ) -> Error? {
        guard let name = listItem.name else {
            let msg = "listItem name is invalid"
            let error = AddedItemDataManagementServiceError.generalError(msg)
            log(.error, message: error.toString, error: error)
            return error
        }

        let currentDate = mavenUtils.getCurrentDate()

        switch storageContext {
        case .remote:
            if let index = addedItemData.firstIndexOfName(name) {
                var existingAddedItemData = addedItemData[index]
                existingAddedItemData.appendDate(currentDate)
                existingAddedItemData.addCategoryData(listItem.categoryV2?.name, currentDate: currentDate)
                existingAddedItemData.addQuantityData(listItem.quantity, currentDate: currentDate)

                return realmService?.updateAddedItemData(existingAddedItemData)
            } else {
                let newAddedItemData = AddedItemData.create(
                    listItem,
                    name: name,
                    currentDate: currentDate)
                return realmService?.saveAddedItemData(newAddedItemData)
            }
        case .local:
            var addedItemDataToSave: [AddedItemData]
            var existingAddedItemData = addedItemData

            if !existingAddedItemData.isEmpty {
                existingAddedItemData.addListItemData(listItem, currentDate: currentDate)
                addedItemDataToSave = existingAddedItemData
            } else {
                let addedItemData = AddedItemData.create(listItem, name: name, currentDate: currentDate)
                addedItemDataToSave = [addedItemData]
            }

            if let error = localStorageService.saveAddedItemData(addedItemDataToSave) {
                return error
            }

            updateAddedItemData()
            return nil
        }
    }

    func removeAddedItemData(
        name: String
    ) -> Error? {
        switch storageContext {
        case .remote:
            if let error = realmService?.removeAddedItemData(name: name) {
                return error
            }

            // shortcut until I figure out how to get the timing issue fixed
            if let index = addedItemData.firstIndexOfName(name) {
                addedItemData.remove(at: index)
            }

            return nil
        case .local:
            if let error = localStorageService.removeAddedItemData(name: name) {
                return error
            }
            updateAddedItemData()
            return nil
        }
    }

    func removeAllAddedItemData() -> Error? {
        switch storageContext {
        case .remote:
            return realmService?.removeAllAddedItemData()
        case .local:
            if let error = localStorageService.removeAllAddedItemData() {
                return error
            }
            updateAddedItemData()
            return nil
        }
    }

    func getRecentItems(query: String?) -> [RecentItemData] {
        recentItemDataService.getRecentItems(query, addedItemData: addedItemData)
    }

    func mergeLocalDataToRealm() {
        let localAddedItemData = localStorageService.getAddedItemData()
        localAddedItemData.forEach {
            _ = realmService?.saveAddedItemData($0)
        }
    }

    // MARK: - Private Methods

    private func updateAddedItemData() {
        switch storageContext {
        case .remote:
            addedItemData = realmService?.getAddedItemData() ?? []
        case .local:
            addedItemData = localStorageService.getAddedItemData()
        }
    }
}

// MARK: - AddedItemDataRealmServiceDelegate

extension AddedItemDataManagementService: AddedItemDataRealmServiceDelegate {
    func addedItemDataRealmService(
        _ addedItemDataRealmService: AddedItemDataRealmServiceProtocol,
        addedItemDataUpdated addedItemData: [AddedItemData]
    ) {
        self.addedItemData = addedItemData
    }
}
