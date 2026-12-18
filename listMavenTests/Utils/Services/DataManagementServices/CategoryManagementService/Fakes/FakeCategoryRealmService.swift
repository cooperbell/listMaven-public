import Foundation
@testable import listMaven

class FakeCategoryRealmService: CategoryRealmServiceProtocol {
    var realmService: RealmServiceProtocol?
    
    var delegate: CategoryRealmServiceDelegate?
    
    var getCategoriesCalled = false
    var getCategoriesStubReturn: [listMaven.Category]?

    func getCategories() -> [listMaven.Category] {
        getCategoriesCalled = true
        return getCategoriesStubReturn ?? []
    }
    
    var addCategoryCapturedCategoryParam: listMaven.Category?
    var addCategoryStubReturn: Error?

    func addCategory(_ category: listMaven.Category) -> Error? {
        addCategoryCapturedCategoryParam = category
        return addCategoryStubReturn
    }
    
    var updateCategoryCapturedCategoryParam: listMaven.Category?
    var updateCategoryStubReturn: Error?
    
    func updateCategory(_ category: listMaven.Category) -> Error? {
        updateCategoryCapturedCategoryParam = category
        return updateCategoryStubReturn
    }
    
    var removeCategoryCapturedUUIDParam: String?
    var removeCategoryStubReturn: Error?
    
    func removeCategory(byId uuid: String) -> Error? {
        removeCategoryCapturedUUIDParam = uuid
        return removeCategoryStubReturn
    }
}
