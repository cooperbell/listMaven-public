import Quick
import Nimble

@testable import listMaven

class CategoryManagementServiceSpec: QuickSpec {
    override func spec() {
        var subject: CategoryManagementService!
        var fakeCategoryRealmService: FakeCategoryRealmService!
        var fakeLocalCategoryStorageService: FakeLocalCategoryStorageService!
        var fakeMavenUtils: FakeMavenUtils!
        var fakeDelegate: FakeCategoryManagementServiceDelegate!
        
        beforeEach {
            fakeCategoryRealmService = FakeCategoryRealmService()
            fakeLocalCategoryStorageService = FakeLocalCategoryStorageService()
            fakeMavenUtils = FakeMavenUtils()
            fakeDelegate = FakeCategoryManagementServiceDelegate()
        }
        
        describe("Init") {
            context("storage context local") {
                beforeEach {
                    subject = CategoryManagementService(storageContext: .local)
                }
                
                it("assigns the right context to the storageContext property") {
                    let actual = subject.storageContext
                    let expected = StorageContext.local
                    
                    expect(actual) == expected
                }
                
                it("assigns the LocalStorageService's delegate to the subject") {
                    let actual = subject.localStorageService.delegate
                    let expected = subject
                    
                    expect(actual) === expected
                }
                
                it("does not assign the categoryRealmService property") {
                    let actual = subject.categoryRealmService
                    
                    expect(actual).to(beNil())
                }
                
                it("does not assign the subject to the categoryRealmService's delegate") {
                    let actual = fakeCategoryRealmService.delegate
                    
                    expect(actual).to(beNil())
                }
            }
            
            context("storage context remote") {
                beforeEach {
                    subject = CategoryManagementService(
                        storageContext: .remote,
                        categoryRealmService: fakeCategoryRealmService)
                }
                
                it("assigns the right context to the storageContext property") {
                    let actual = subject.storageContext
                    let expected = StorageContext.remote
                    
                    expect(actual) == expected
                }
                
                it("assigns the categoryRealmService property") {
                    let actual = subject.categoryRealmService
                    let expected = fakeCategoryRealmService
                    
                    expect(actual) === expected
                }
                
                it("assigns the subject to the categoryRealmService's delegate") {
                    let actual = fakeCategoryRealmService.delegate
                    let expected = subject
                    
                    expect(actual) === expected
                }
            }
        }
        
        describe("Public methods") {
            describe("getCategories(completion:") {
                context("storage context local") {
                    context("no error returned from local storage") {
                        var returnedCategories: [listMaven.Category]?

                        beforeEach {
                            subject = CategoryManagementService(storageContext: .local)
                            subject.localStorageService = fakeLocalCategoryStorageService
                            fakeLocalCategoryStorageService.getCategoriesStubReturn = CategoryFactory.stubCategoryArray()
                            returnedCategories = subject.getCategories()
                        }
                        
                        it("calls the LocalCategoryStorageService's getCategories() method") {
                            let actual = fakeLocalCategoryStorageService.getCategoriesCalled
                            
                            expect(actual).to(beTrue())
                        }
                        
                        it("returns the right array") {
                            let actual = returnedCategories
                            let expectedCategories = fakeLocalCategoryStorageService.getCategoriesStubReturn
                            
                            expect(actual) == expectedCategories
                        }
                    }
                    
                    context("error returned from local storage") {
                        var returnedCategories: [listMaven.Category]?
                        
                        beforeEach {
                            subject = CategoryManagementService(storageContext: .local)
                            subject.localStorageService = fakeLocalCategoryStorageService
                            fakeLocalCategoryStorageService.getCategoriesStubReturn = []
                            returnedCategories = subject.getCategories()
                        }
                        
                        it("calls the LocalCategoryStorageService's getCategories() method") {
                            let actual = fakeLocalCategoryStorageService.getCategoriesCalled
                            
                            expect(actual).to(beTrue())
                        }
                        
                        it("returns an empty array") {
                            let actual = returnedCategories
                            
                            expect(actual).to(beEmpty())
                        }
                    }
                }
                
                context("storage context remote") {
                    var returnedCategories: [listMaven.Category]?
                    
                    beforeEach {
                        subject = CategoryManagementService(
                            storageContext: .remote,
                            categoryRealmService: fakeCategoryRealmService)
                        fakeCategoryRealmService.getCategoriesStubReturn = CategoryFactory.stubCategoryArray()
                        returnedCategories = subject.getCategories()
                    }
                    
                    it("calls the CategoryRealmService's getCategories() method") {
                        let actual = fakeCategoryRealmService.getCategoriesCalled
                        
                        expect(actual).to(beTrue())
                    }
                    
                    it("returns the right array") {
                        let actual = returnedCategories
                        let expectedCategories = fakeCategoryRealmService.getCategoriesStubReturn
                        
                        expect(actual) == expectedCategories
                    }
                }
            }
            
            describe("addCategory(name:completion:") {
                context("storage context local") {
                    let fakeCategoryName = "fakeCategoryName"
                    let fakeCommonCategory = CommonCategory.snacks
                    context("local storage does not throw error") {
                        beforeEach {
                            subject = CategoryManagementService(storageContext: .local)
                            subject.localStorageService = fakeLocalCategoryStorageService
                            subject.mavenUtils = fakeMavenUtils
                            fakeMavenUtils.stubCurrentDate = DateFactory.stubCurrentDate()
                            fakeMavenUtils.generateUUIDStringStubReturn = "fakeUUID"
                            fakeLocalCategoryStorageService.getCategoriesStubReturn = []
                            fakeLocalCategoryStorageService.addCategoryStubReturn = nil
                        }
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.addCategory(name: fakeCategoryName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                    let expectedCategory = CategoryFactory.stubCategory(
                                        uuid: fakeMavenUtils.generateUUIDStringStubReturn,
                                        name: fakeCategoryName.sanitized,
                                        commonCategory: fakeCommonCategory)
                                    
                                    // it calls LocalCategoryStorageService's addCategory method with the right category
                                    expect(fakeLocalCategoryStorageService.addCategoryCapturedCategoryParam) == expectedCategory
                                    
                                    // it propagates the right category through
                                    expect(actualCategory) == expectedCategory
                                    
                                    // it does not propagate an error through
                                    expect(actualError?.toString).to(beNil())
                                    
                                    done()
                                }
                            }
                        }
                    }
                    context("local storage throws error") {
                        beforeEach {
                            subject = CategoryManagementService(storageContext: .local)
                            subject.localStorageService = fakeLocalCategoryStorageService
                            subject.mavenUtils = fakeMavenUtils
                            fakeMavenUtils.stubCurrentDate = DateFactory.stubCurrentDate()
                            fakeMavenUtils.generateUUIDStringStubReturn = "fakeUUID"
                            fakeLocalCategoryStorageService.getCategoriesStubReturn = []
                            fakeLocalCategoryStorageService.addCategoryStubReturn = FakeError.fakeError
                        }
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.addCategory(name: fakeCategoryName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                    let expectedCategory = CategoryFactory.stubCategory(
                                        uuid: fakeMavenUtils.generateUUIDStringStubReturn,
                                        name: fakeCategoryName.sanitized,
                                        commonCategory: fakeCommonCategory)
                                    
                                    // it calls LocalCategoryStorageService's addCategory method with the right category
                                    expect(fakeLocalCategoryStorageService.addCategoryCapturedCategoryParam) == expectedCategory
                                    
                                    // it does not propagate a category through
                                    expect(actualCategory).to(beNil())

                                    // it propagates the right error through
                                    expect(actualError?.toString) == fakeLocalCategoryStorageService.addCategoryStubReturn?.toString
                                    
                                    done()
                                }
                            }
                        }
                    }
                }
                
                context("storage context remote") {
                    let fakeCategoryName = "fakeCategoryName"
                    let fakeCommonCategory = CommonCategory.snacks
                    context("no error") {
                        beforeEach {
                            subject = CategoryManagementService(
                                storageContext: .remote,
                                categoryRealmService: fakeCategoryRealmService)
                            subject.mavenUtils = fakeMavenUtils
                            
                            fakeMavenUtils.generateUUIDStringStubReturn = "fakeUUID"
                            fakeCategoryRealmService.addCategoryStubReturn = nil
                        }
                        
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.addCategory(name: fakeCategoryName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                    let expectedCategory = CategoryFactory.stubCategory(
                                        uuid: fakeMavenUtils.generateUUIDStringStubReturn,
                                        name: fakeCategoryName.sanitized,
                                        commonCategory: fakeCommonCategory)
                                    
                                    // it calls the CategoryRealmService's addCategory
                                    expect(fakeCategoryRealmService.addCategoryCapturedCategoryParam) == expectedCategory
                                    
                                    // it propagates through the correct category
                                    expect(actualCategory) == expectedCategory
                                    
                                    // it propagates through no error
                                    expect(actualError?.toString).to(beNil())
                                    
                                    done()
                                }
                            }
                        }
                    }
                    
                    context("error") {
                        beforeEach {
                            subject = CategoryManagementService(
                                storageContext: .remote,
                                categoryRealmService: fakeCategoryRealmService)
                            subject.mavenUtils = fakeMavenUtils
                            
                            fakeMavenUtils.generateUUIDStringStubReturn = "fakeUUID"
                            fakeCategoryRealmService.addCategoryStubReturn = FakeError.fakeError
                        }
                        
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.addCategory(name: fakeCategoryName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                    let expectedCategory = CategoryFactory.stubCategory(
                                        uuid: fakeMavenUtils.generateUUIDStringStubReturn,
                                        name: fakeCategoryName.sanitized,
                                        commonCategory: fakeCommonCategory)
                                    
                                    // it calls the CategoryRealmService's addCategory
                                    expect(fakeCategoryRealmService.addCategoryCapturedCategoryParam) == expectedCategory
                                    
                                    // it propagates through the correct category
                                    expect(actualCategory).to(beNil())
                                    
                                    // it propagates through the correct error
                                    expect(actualError?.toString) == fakeCategoryRealmService.addCategoryStubReturn?.toString
                                    done()
                                }
                            }
                        }
                    }
                }
            }
            
            describe("addCategory(_:completion:)") {
                context("storage context local") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    beforeEach {
                        subject = CategoryManagementService(storageContext: .local)
                        subject.localStorageService = fakeLocalCategoryStorageService
                        subject.mavenUtils = fakeMavenUtils
                        fakeLocalCategoryStorageService.getCategoriesStubReturn = []
                        fakeLocalCategoryStorageService.addCategoryStubReturn = FakeError.fakeError
                    }

                    it("does the right stuff") {
                        waitUntil { done in
                            subject.addCategory(fakeCategory) { actualError in
                                // it calls LocalCategoryStorageService's addCategory method with the right category
                                expect(fakeLocalCategoryStorageService.addCategoryCapturedCategoryParam) == fakeCategory
                                
                                // propagates the right error through
                                expect(actualError?.toString) == fakeLocalCategoryStorageService.addCategoryStubReturn?.toString
                                
                                done()
                            }
                        }
                    }
                }
                
                context("storage context remote") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    
                    beforeEach {
                        subject = CategoryManagementService(
                            storageContext: .remote,
                            categoryRealmService: fakeCategoryRealmService)
                        subject.mavenUtils = fakeMavenUtils
                        
                        fakeMavenUtils.generateUUIDStringStubReturn = "fakeUUID"
                        fakeCategoryRealmService.addCategoryStubReturn = FakeError.fakeError
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.addCategory(fakeCategory) { actualError in
                                
                                // it calls the CategoryRealmService's addCategory
                                expect(fakeCategoryRealmService.addCategoryCapturedCategoryParam) == fakeCategory
                                
                                // it propagates through the correct error
                                expect(actualError?.toString) == fakeCategoryRealmService.addCategoryStubReturn?.toString

                                done()
                            }
                        }
                    }
                }
            }
            
            describe("updateCategory(_:to:completion:") {
                context("storage context local") {
                    context("no existing category with same name") {
                        context("happy path") {
                            let fakeNewName = "fakeNewName"
                            let fakeCommonCategory = CommonCategory.snacks
                            let fakeCategory = CategoryFactory.stubCategory()
                            beforeEach {
                                subject = CategoryManagementService(storageContext: .local)
                                subject.localStorageService = fakeLocalCategoryStorageService
                                subject.mavenUtils = fakeMavenUtils
                                fakeMavenUtils.stubCurrentDate = DateFactory.stubCurrentDate()
                                fakeLocalCategoryStorageService.getCategoriesStubReturn = [fakeCategory]
                            }
                            
                            it("does the right stuff") {
                                waitUntil { done in
                                    subject.updateCategory(id: fakeCategory.uuid!, name: fakeNewName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                        // it calls LocalCategoryStorageService's saveCategory method with the right category
                                        var expectedCategory = fakeCategory
                                        expectedCategory.name = fakeNewName.sanitized
                                        expectedCategory.commonCategory = fakeCommonCategory
                                        
                                        expect(fakeLocalCategoryStorageService.updateCategoryCapturedCategoryParam) == expectedCategory
                                        
                                        // it propagates the right category through
                                        expect(actualCategory) == expectedCategory
                                        
                                        // it propagates no error through
                                        expect(actualError).to(beNil())
                                        
                                        done()
                                    }
                                }
                            }
                        }
                        
                        context("category doesn't exist") {
                            let fakeNewName = "fakeNewName"
                            let fakeCommonCategory = CommonCategory.snacks
                            let fakeCategory = CategoryFactory.stubCategory()
                            beforeEach {
                                subject = CategoryManagementService(storageContext: .local)
                                subject.localStorageService = fakeLocalCategoryStorageService
                                subject.mavenUtils = fakeMavenUtils
                                fakeMavenUtils.stubCurrentDate = DateFactory.stubCurrentDate()
                                fakeLocalCategoryStorageService.getCategoriesStubReturn = []
                            }
                            
                            it("does the right stuff") {
                                waitUntil { done in
                                    subject.updateCategory(id: fakeCategory.uuid!, name: fakeNewName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                        // it does not call the LocalCategoryStorageService's saveCategory method
                                        expect(fakeLocalCategoryStorageService.updateCategoryCapturedCategoryParam).to(beNil())
                                        
                                        // it propagates no category through
                                        expect(actualCategory).to(beNil())
                                        
                                        // it propagates the right error through
                                        expect(actualError?.toString) == CategoryManagementServiceError.notFoundError(fakeCategory.uuid!).toString
                                        
                                        done()
                                    }
                                }
                            }
                        }
                    }
                    
                    context("category exists with the same name") {
                        let fakeNewName = "fakeNewName"
                        let fakeCommonCategory = CommonCategory.snacks
                        let fakeCategory = CategoryFactory.stubCategory()
                        let fakeCategory2 = CategoryFactory.stubCategory(name: fakeNewName)
                        
                        beforeEach {
                            subject = CategoryManagementService(storageContext: .local)
                            subject.localStorageService = fakeLocalCategoryStorageService
                            subject.mavenUtils = fakeMavenUtils
                            fakeMavenUtils.stubCurrentDate = DateFactory.stubCurrentDate()
                            fakeLocalCategoryStorageService.getCategoriesStubReturn = [fakeCategory, fakeCategory2]
                        }
                        
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.updateCategory(id: fakeCategory.uuid!, name: fakeNewName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                    
                                    // it calls LocalCategoryStorageService's removeCategory method with the right category id
                                    expect(fakeLocalCategoryStorageService.removeCategoryCapturedUUID) == fakeCategory.uuid
                                    
                                    // it propagates the right category through
                                    expect(actualCategory) == fakeCategory2
                                    
                                    // it propagates no error through
                                    expect(actualError).to(beNil())
                                    
                                    done()
                                }
                            }
                        }
                    }
                }
                
                context("storage context remote") {
                    context("no existing category with same name") {
                        context("happy path") {
                            let fakeNewName = "fakeNewName"
                            let fakeCommonCategory = CommonCategory.snacks
                            let fakeCategory = CategoryFactory.stubCategory()
                            
                            beforeEach {
                                subject = CategoryManagementService(
                                    storageContext: .remote,
                                    categoryRealmService: fakeCategoryRealmService)
                                
                                fakeCategoryRealmService.getCategoriesStubReturn = [fakeCategory]
                            }
                            
                            it("does the right stuff") {
                                waitUntil { done in
                                    subject.updateCategory(id: fakeCategory.uuid!, name: fakeNewName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                        var expectedCategory = fakeCategory
                                        expectedCategory.name = fakeNewName.sanitized
                                        expectedCategory.commonCategory = fakeCommonCategory
                                        
                                        // it calls the CategoryRealmService's updateCategory method with the right category
                                        expect(fakeCategoryRealmService.updateCategoryCapturedCategoryParam) == expectedCategory
                                        
                                        // it propagates the right category through
                                        expect(actualCategory) == expectedCategory
                                        
                                        // it propagates no error through
                                        expect(actualError).to(beNil())
                                        
                                        done()
                                    }
                                }
                            }
                        }
                        
                        context("category doesn't exist") {
                            let fakeNewName = "fakeNewName"
                            let fakeCommonCategory = CommonCategory.snacks
                            let fakeCategory = CategoryFactory.stubCategory()
                            
                            beforeEach {
                                subject = CategoryManagementService(
                                    storageContext: .remote,
                                    categoryRealmService: fakeCategoryRealmService)
                                
                                fakeCategoryRealmService.getCategoriesStubReturn = []
                            }
                            
                            it("does the right stuff") {
                                waitUntil { done in
                                    subject.updateCategory(id: fakeCategory.uuid!, name: fakeNewName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                        var expectedCategory = fakeCategory
                                        expectedCategory.name = fakeNewName.sanitized
                                        
                                        // it does not call the CategoryRealmService's updateCategory
                                        expect(fakeCategoryRealmService.updateCategoryCapturedCategoryParam).to(beNil())
                                        
                                        // it propagates no category through
                                        expect(actualCategory).to(beNil())
                                        
                                        // it propagates the right error through
                                        expect(actualError?.toString) == CategoryManagementServiceError.notFoundError(fakeCategory.uuid!).toString
                                        
                                        done()
                                    }
                                }
                            }
                        }
                    }
                    
                    context("existing category has same new name") {
                        let fakeNewName = "fakeNewName"
                        let fakeCommonCategory = CommonCategory.snacks
                        let fakeCategory = CategoryFactory.stubCategory()
                        
                        beforeEach {
                            subject = CategoryManagementService(
                                storageContext: .remote,
                                categoryRealmService: fakeCategoryRealmService)
                            
                            let fakeCategory2 = CategoryFactory.stubCategory(name: fakeNewName)
                            fakeCategoryRealmService.getCategoriesStubReturn = [fakeCategory, fakeCategory2]
                        }
                        
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.updateCategory(id: fakeCategory.uuid!, name: fakeNewName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                                    
                                    // it calls the CategoryRealmService's removeCategory method with the right id
                                    expect(fakeCategoryRealmService.removeCategoryCapturedUUIDParam) == fakeCategory.uuid
                                    
                                    done()
                                }
                            }
                        }
                    }
                }
            }
            
            describe("removeCategory(name:completion:") {
                context("storage context local") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    var returnedError: Error?

                    beforeEach {
                        subject = CategoryManagementService(storageContext: .local)
                        subject.localStorageService = fakeLocalCategoryStorageService
                        subject.mavenUtils = fakeMavenUtils
                        subject.delegate = fakeDelegate
                        fakeMavenUtils.stubCurrentDate = DateFactory.stubCurrentDate()
                        fakeLocalCategoryStorageService.removeCategoryStubReturn = FakeError.fakeError
                        
                        returnedError = subject.removeCategory(id: fakeCategory.uuid!)
                    }
                    
                    it("calls LocalCategoryStorageService's removeCategory method with the right category") {
                        let actual = fakeLocalCategoryStorageService.removeCategoryCapturedUUID
                        let expected = fakeCategory.uuid
                        
                        expect(actual) == expected
                    }
                    
                    it("returns the right error") {
                        let actual = returnedError?.toString
                        let expected = fakeLocalCategoryStorageService.removeCategoryStubReturn?.toString
                        
                        expect(actual) == expected
                    }
                }
                
                context("storage context remote") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    var returnedError: Error?
                    
                    beforeEach {
                        subject = CategoryManagementService(
                            storageContext: .remote,
                            categoryRealmService: fakeCategoryRealmService)
                        
                        fakeCategoryRealmService.getCategoriesStubReturn = [fakeCategory]
                        
                        returnedError = subject.removeCategory(id: fakeCategory.uuid!)
                    }
                    
                    it("calls CategoryRealmService's removeCategory method with the right category") {
                        let actual = fakeCategoryRealmService.removeCategoryCapturedUUIDParam
                        let expected = fakeCategory.uuid
                        
                        expect(actual) == expected
                    }
                    
                    it("does not return an error") {
                        let actual = returnedError?.toString
                        
                        expect(actual).to(beNil())
                    }
                }
            }
        }
        
        // MARK: - LocalCategoryStorageServiceDelegate
        
        describe("LocalCategoryStorageServiceDelegate") {
            describe("localCategoryStorageService(_:categoriesUpdated:)") {
                let fakeCategories = CategoryFactory.stubCategoryArray()
                beforeEach {
                    subject = CategoryManagementService(
                        storageContext: .local,
                        categoryRealmService: fakeCategoryRealmService)
                    subject.delegate = fakeDelegate
                    
                    subject.localCategoryStorageService(FakeLocalCategoryStorageService(), categoriesUpdated: fakeCategories)
                }
                
                it("calls the delegate's categoriesUpdated method with the right categories") {
                    let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                    let expected = fakeCategories
                    
                    expect(actual) == expected
                }
            }
        }
        
        // MARK: - CategoryRealmServiceDelegate
        
        describe("CategoryRealmServiceDelegate") {
            describe("categoryRealmService(_:categoriesUpdated:)") {
                let fakeCategories = CategoryFactory.stubCategoryArray()
                beforeEach {
                    subject = CategoryManagementService(
                        storageContext: .remote,
                        categoryRealmService: fakeCategoryRealmService)
                    subject.delegate = fakeDelegate
                    
                    subject.categoryRealmService(fakeCategoryRealmService, categoriesUpdated: fakeCategories)
                }
                
                it("calls the delegate's categoriesUpdated method with the right categories") {
                    let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                    let expected = fakeCategories
                    
                    expect(actual) == expected
                }
            }
        }
    }
}

class FakeCategoryManagementServiceDelegate: CategoryManagementServiceDelegate {
    var categoriesUpdatedCapturedCategoriesParam: [listMaven.Category]?
    
    func categoryManagementService(
        _ categoryManagementService: CategoryManagementServiceProtocol,
        categoriesUpdated categories: [listMaven.Category]
    ) {
        categoriesUpdatedCapturedCategoriesParam = categories
    }
}
