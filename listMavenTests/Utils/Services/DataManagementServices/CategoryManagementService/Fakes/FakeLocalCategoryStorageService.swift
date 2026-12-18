@testable import listMaven

class FakeLocalCategoryStorageService: LocalCategoryStorageServiceProtocol {
    var delegate: LocalCategoryStorageServiceDelegate?
    

    
    var fileManagerService: FileManagerServiceProtocol = FakeFileManagerService.shared
    
    var getCategoriesCalled = false
    var getCategoriesStubReturn: [Category]?
    
    func getCategories() -> [Category] {
        getCategoriesCalled = true
        return getCategoriesStubReturn ?? []
    }
    
    func getUserDefinedCategories() -> [String] {
        []
    }
    
    var addCategoryCapturedCategoryParam: Category?
    var addCategoryStubReturn: Error?

    func addCategory(_ category: Category) -> Error? {
        addCategoryCapturedCategoryParam = category
        return addCategoryStubReturn
    }
    
    var updateCategoryCapturedCategoryParam: Category?
    var updateCategoryStubReturn: Error?
    
    func updateCategory(_ category: Category) -> Error? {
        updateCategoryCapturedCategoryParam = category
        return updateCategoryStubReturn
    }
    
    var removeCategoryCapturedUUID: String?
    var removeCategoryStubReturn: Error?

    func removeCategory(byId uuid: String) -> Error? {
        removeCategoryCapturedUUID = uuid
        return removeCategoryStubReturn
    }
}
