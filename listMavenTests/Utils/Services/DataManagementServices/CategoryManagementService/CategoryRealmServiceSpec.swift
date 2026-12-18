import Quick
import Nimble

@testable import listMaven
@testable import RealmSwift

class CategoryRealmServiceSpec: QuickSpec {
    override func spec() {
        var subject: CategoryRealmService!
        var fakeRealmAppManager: FakeAppRealmManager!
        var fakeRealmService: FakeRealmService!
        var fakeDelegate: FakeCategoryRealmServiceDelegate!

        beforeEach {
            fakeRealmAppManager = FakeAppRealmManager()
            fakeRealmService = FakeRealmService()
            fakeDelegate = FakeCategoryRealmServiceDelegate()
        }

        describe("Init") {
            beforeEach {
                let fakeRealmCategory = CategoryRLM(category: CategoryFactory.stubCategory(), partition: "fakePartition")
                fakeRealmService.addObjects([fakeRealmCategory!])
                subject = CategoryRealmService(realmService: fakeRealmService)
            }

            it("calls the RealmService's observe method") {
                let actual = fakeRealmService.observeCalled

                expect(actual).to(beTrue())
            }

            it("calls observe from the right object type") {
                let actual = fakeRealmService.observeCapturedElement
                let expected = CategoryRLM.Type.self

                expect(actual).to(beAnInstanceOf(expected))
            }
        }

        describe("Methods") {
            describe("getCategories()") {

            }

            describe("addCategory(_:)") {
                context("happy path") {
                    let fakeCategory2 = CategoryFactory.stubCategory()
                    var returnedError: Error?
                    
                    beforeEach {
                        fakeRealmAppManager.userRealmPartition = "fakePartition"
                        let fakeCategory = CategoryFactory.stubCategory()
                        let fakeRealmCategory = CategoryRLM(category: fakeCategory, partition: "fakePartition")
                        fakeRealmService.addObjects([fakeRealmCategory!])
                        fakeRealmService.addStubReturn = nil
                        subject = CategoryRealmService(realmService: fakeRealmService)
                        subject.realmAppManager = fakeRealmAppManager
                        
                        returnedError = subject.addCategory(fakeCategory2)
                    }
                    
                    it("calls the RealmService's add method with the right CategoryRLM object") {
                        let actual = fakeRealmService.addCapturedObjParam as? CategoryRLM
                        let expected = CategoryRLMFactory.stubCategoryRLM(category: fakeCategory2, partition: fakeRealmAppManager.userRealmPartition!)
                        
                        expect(actual?._id) == expected._id
                        expect(actual?.name) == expected.name
                        expect(actual?._partition) == expected._partition
                    }
                    
                    it("does not return an error") {
                        let actual = returnedError
                        
                        expect(actual).to(beNil())
                    }
                }
                
                context("unable to get usreRealmPartition") {
                    let fakeCategory2 = CategoryFactory.stubCategory()
                    var returnedError: Error?
                    
                    beforeEach {
                        fakeRealmAppManager.userRealmPartition = nil
                        let fakeCategory = CategoryFactory.stubCategory()
                        let fakeRealmCategory = CategoryRLM(category: fakeCategory, partition: "fakePartition")
                        fakeRealmService.addObjects([fakeRealmCategory!])
                        fakeRealmService.addStubReturn = nil
                        subject = CategoryRealmService(realmService: fakeRealmService)
                        subject.realmAppManager = fakeRealmAppManager
                        
                        returnedError = subject.addCategory(fakeCategory2)
                    }
                    
                    it("does not call the RealmService's add method") {
                        let actual = fakeRealmService.addCapturedObjParam
                        
                        expect(actual).to(beNil())
                    }
                    
                    it("returns the right error") {
                        let actual = returnedError?.toString
                        let expected = CategoryRealmServiceError.generalError("Unable to get partition or realm object for category \(fakeCategory2)").toString
                        
                        expect(actual) == expected
                    }
                }
            
                context("category already exists") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    var returnedError: Error?

                    beforeEach {
                        let fakeRealmCategory = CategoryRLM(category: fakeCategory, partition: "fakePartition")
                        fakeRealmService.addObjects([fakeRealmCategory!])
                        subject = CategoryRealmService(realmService: fakeRealmService)
                        
                        returnedError = subject.addCategory(fakeCategory)
                    }
                    
                    it("returns the right error") {
                        let actual = returnedError?.toString
                        let expected = CategoryRealmServiceError.duplicateAdd("Category \(fakeCategory) already exists by uuid or name. Not adding.").toString
                        
                        expect(actual) == expected
                    }
                }
                
                context("RealmService's add method returns error") {
                    let fakeCategory2 = CategoryFactory.stubCategory()
                    var returnedError: Error?
                    
                    beforeEach {
                        fakeRealmAppManager.userRealmPartition = "fakePartition"
                        let fakeCategory = CategoryFactory.stubCategory()
                        let fakeRealmCategory = CategoryRLM(category: fakeCategory, partition: "fakePartition")
                        fakeRealmService.addObjects([fakeRealmCategory!])
                        fakeRealmService.addStubReturn = FakeError.fakeError
                        subject = CategoryRealmService(realmService: fakeRealmService)
                        subject.realmAppManager = fakeRealmAppManager
                        
                        returnedError = subject.addCategory(fakeCategory2)
                    }
                    
                    it("does not call the RealmService's add method") {
                        let actual = fakeRealmService.addCapturedObjParam as? CategoryRLM
                        let expected = CategoryRLMFactory.stubCategoryRLM(category: fakeCategory2, partition: fakeRealmAppManager.userRealmPartition!)
                        
                        expect(actual?._id) == expected._id
                        expect(actual?.name) == expected.name
                        expect(actual?._partition) == expected._partition
                    }
                    
                    it("returns the right error") {
                        let actual = returnedError?.toString
                        let expected = fakeRealmService.addStubReturn?.toString
                        
                        expect(actual) == expected
                    }
                }
            }

            describe("updateCategory(_:)") {

            }

            describe("removeCategory(byId:)") {

            }
        }
    }
}

class FakeCategoryRealmServiceDelegate: CategoryRealmServiceDelegate {
    var categoriesUpdatedCapturedCategoriesParam: [listMaven.Category]?

    func categoryRealmService(
        _ categoryRealmService: CategoryRealmServiceProtocol,
        categoriesUpdated categories: [listMaven.Category]
    ) {
        categoriesUpdatedCapturedCategoriesParam = categories
    }
}
