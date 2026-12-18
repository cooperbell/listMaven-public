@testable import listMaven

class FakeCategoryManagementService: CategoryManagementServiceProtocol {
    var localDataExists: Bool = false
    
    func mergeLocalDataToRealm() { }
    
    var storageContext: StorageContext = .local
    
    var categoryRealmService: CategoryRealmServiceProtocol? = FakeCategoryRealmService()
    
    var localStorageService: LocalCategoryStorageServiceProtocol = FakeLocalCategoryStorageService()
        
    var delegate: CategoryManagementServiceDelegate?
    
    var getCategoriesCalled = false
    var getCategoriesStubReturn: [Category]?

    func getCategories() -> [listMaven.Category] {
        getCategoriesCalled = true
        return getCategoriesStubReturn ?? []
    }
    
    func getUserDefinedCategories() -> [String] {
        return []
    }
    
    var addCategoryByNameCapturedNameParam: String?
    var addCategoryByNameCapturedCommonCategoryParam: CommonCategory?
    var addCategoryByNameStubCompletion: (Category?, Error?)?
    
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
        _ category: Category,
        completion: @escaping (Error?) -> Void
    ) {
        addCategoryCapturedCategoryParam = category
        completion(addCategoryStubCompletion)
    }
    
    var updateCategoryNameCapturedIdParam: String?
    var updateCategoryNameCapturedNewName: String?
    var updateCategoryNameCapturedCommonCategoryParam: CommonCategory?
    var updateCategoryNameStubCompletion: (Category?, Error?)?

    func updateCategory(
        id: String,
        name newName: String,
        commonCategory: CommonCategory?,
        completion: @escaping (Category?, Error?) -> Void
    ) {
        updateCategoryNameCapturedIdParam = id
        updateCategoryNameCapturedNewName = newName
        updateCategoryNameCapturedCommonCategoryParam = commonCategory
        completion(
            updateCategoryNameStubCompletion?.0,
            updateCategoryNameStubCompletion?.1)
    }
    
    var removeCategoryCapturedIdParam: String?
    var removeCategoryStubReturn: Error?
    
    func removeCategory(id: String) -> Error? {
        removeCategoryCapturedIdParam = id
        return removeCategoryStubReturn
    }
}
