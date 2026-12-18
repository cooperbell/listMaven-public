import Quick
import Nimble

@testable import listMaven

class LocalCategoryStorageServiceSpec: QuickSpec {
    override func spec() {
        var subject: LocalCategoryStorageService!
        var fakeDelegate: FakeLocalCategoryStorageServiceDelegate!
        var fakeFileManagerService: FakeFileManagerService!
        
        beforeEach {
            fakeFileManagerService = FakeFileManagerService()
            FakeFileManagerService.shared = fakeFileManagerService

            fakeDelegate = FakeLocalCategoryStorageServiceDelegate()

            subject = LocalCategoryStorageService()
            subject.fileManagerService = FakeFileManagerService.shared
            subject.delegate = fakeDelegate
        }
        
        describe("Public Methods") {
            describe("getCategories()") {
                context("happy path") {
                    let fakeCategories = CategoryFactory.stubCategoryArray()
                    beforeEach {
                        fakeFileManagerService.retrieveStubReturnValue = fakeCategories
                    }
                    it("returns the right categories") {
                        let actual = subject.getCategories()
                        let expected = fakeFileManagerService.retrieveStubReturnValue as? [listMaven.Category]
                        
                        expect(actual) == expected
                    }
                }
                
                context("file manager service throws error") {
                    beforeEach {
                        fakeFileManagerService.retrieveStubThrowError = true
                    }
                    it("returns an empty array") {
                        let actual = subject.getCategories()
                        
                        expect(actual).to(beEmpty())
                    }

                }
            }
            
            describe("addCategory(_:)") {
                context("category does not exist") {
                    context("file manager store method does not throw error") {
                        let fakeCategory = CategoryFactory.stubCategory()
                        let fakeCategory2 = CategoryFactory.stubCategory()
                        var returnedValue: Error?
    
                        beforeEach {
                            fakeFileManagerService.retrieveStubReturnValue = [fakeCategory2]
                            fakeFileManagerService.storeStubThrowError = false
                            returnedValue = subject.addCategory(fakeCategory)
                        }
                        
                        it("calls the FileManagerService's storage method with the right array") {
                            let actual = (fakeFileManagerService.storeCapturedObjectParam as? [listMaven.Category])?.sortedAToZ
                            let expected = [fakeCategory, fakeCategory2].sortedAToZ
                            
                            expect(actual) == expected
                        }
                        
                        it("calls the delegate's categoriesUpdated method with the right categories") {
                            let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                            let expected = fakeFileManagerService.retrieveStubReturnValue as? [listMaven.Category]
                            
                            expect(actual) == expected
                        }
                        
                        it("returns no error") {
                            let actual = returnedValue
                            
                            expect(actual).to(beNil())
                        }
                    }
                    
                    context("file manager store method throws error") {
                        let fakeCategory = CategoryFactory.stubCategory()
                        let fakeCategory2 = CategoryFactory.stubCategory()
                        var returnedValue: Error?
                        
                        beforeEach {
                            fakeFileManagerService.retrieveStubReturnValue = [fakeCategory2]
                            fakeFileManagerService.storeStubThrowError = true
                            returnedValue = subject.addCategory(fakeCategory)
                        }
                        
                        it("calls the FileManagerService's storage method with the right array") {
                            let actual = (fakeFileManagerService.storeCapturedObjectParam as? [listMaven.Category])?.sortedAToZ
                            let expected = [fakeCategory, fakeCategory2].sortedAToZ
                            
                            expect(actual) == expected
                        }
                        
                        it("does not call the delegate's categoriesUpdated method with the right categories") {
                            let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                            
                            expect(actual).to(beNil())
                        }
                        
                        it("returns the right error") {
                            let actual = returnedValue
                            
                            expect(actual?.toString) == FakeError.fakeError.toString
                        }
                    }
                }
                
                context("category exists") {
                    context("same name") {
                        let fakeName = "fakeName"
                        let fakeCategory = CategoryFactory.stubCategory(name: fakeName)
                        let fakeCategory2 = CategoryFactory.stubCategory(name: fakeName)
                        var returnedValue: Error?
                        
                        beforeEach {
                            fakeFileManagerService.retrieveStubReturnValue = [fakeCategory2]
                            returnedValue = subject.addCategory(fakeCategory)
                        }
                        
                        it("does not call the FileManagerService's storage method") {
                            let actual = fakeFileManagerService.storeCapturedObjectParam
                            
                            expect(actual).to(beNil())
                        }
                        
                        it("does not call the delegate's categoriesUpdated method") {
                            let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                            
                            expect(actual).to(beNil())
                        }
                        
                        it("returns an error") {
                            let actual = returnedValue
                            
                            expect(actual?.toString) == LocalCategoryStorageServiceError.duplicateAdd("Category \(fakeCategory) already exists by uuid or name. Not adding.").toString
                        }
                    }
                    
                    context("same id") {
                        let fakeId = "fakeId"
                        let fakeCategory = CategoryFactory.stubCategory(uuid: fakeId)
                        let fakeCategory2 = CategoryFactory.stubCategory(uuid: fakeId)
                        var returnedValue: Error?
                        
                        beforeEach {
                            fakeFileManagerService.retrieveStubReturnValue = [fakeCategory2]
                            returnedValue = subject.addCategory(fakeCategory)
                        }
                        
                        it("does not call the FileManagerService's storage method") {
                            let actual = fakeFileManagerService.storeCapturedObjectParam
                            
                            expect(actual).to(beNil())
                        }
                        
                        it("does not call the delegate's categoriesUpdated method") {
                            let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                            
                            expect(actual).to(beNil())
                        }
                        
                        it("returns no error") {
                            let actual = returnedValue
                            
                            expect(actual?.toString) == LocalCategoryStorageServiceError.duplicateAdd("Category \(fakeCategory) already exists by uuid or name. Not adding.").toString
                        }
                    }
                }
            }
            
            describe("updateCategory(_:)") {
                context("category exists") {
                    context("file manager store method does not throw error") {
                        let fakeCategory = CategoryFactory.stubCategory(name: "fakeName")
                        let fakeCategory2 = CategoryFactory.stubCategory()
                        var fakeCategory3 = fakeCategory
                        var returnedValue: Error?
                        
                        beforeEach {
                            fakeFileManagerService.retrieveStubReturnValue = [fakeCategory, fakeCategory2]
                            fakeFileManagerService.storeStubThrowError = false
                            fakeCategory3.name = "newName"
                            returnedValue = subject.updateCategory(fakeCategory3)
                        }
                        
                        it("calls the FileManagerService's storage method with the right array") {
                            let actual = fakeFileManagerService.storeCapturedObjectParam as? [listMaven.Category]
                            let expected = [fakeCategory3, fakeCategory2]
                            
                            expect(actual) == expected
                        }
                        
                        it("calls the delegate's categoriesUpdated method with the right categories") {
                            let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                            let expected = fakeFileManagerService.retrieveStubReturnValue as? [listMaven.Category]
                            
                            expect(actual) == expected
                        }
                        
                        it("returns no error") {
                            let actual = returnedValue
                            
                            expect(actual).to(beNil())
                        }
                    }
                    
                    context("file manager store method throws error") {
                        let fakeCategory = CategoryFactory.stubCategory(name: "fakeName")
                        let fakeCategory2 = CategoryFactory.stubCategory()
                        var fakeCategory3 = fakeCategory
                        var returnedValue: Error?
                        
                        beforeEach {
                            fakeFileManagerService.retrieveStubReturnValue = [fakeCategory, fakeCategory2]
                            fakeFileManagerService.storeStubThrowError = true
                            fakeCategory3.name = "newName"
                            returnedValue = subject.updateCategory(fakeCategory3)
                        }
                        
                        it("calls the FileManagerService's storage method with the right array") {
                            let actual = fakeFileManagerService.storeCapturedObjectParam as? [listMaven.Category]
                            let expected = [fakeCategory3, fakeCategory2]
                            
                            expect(actual) == expected
                        }
                        
                        it("does not call the delegate's categoriesUpdated method") {
                            let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                            
                            expect(actual).to(beNil())
                        }
                        
                        it("returns the right error") {
                            let actual = returnedValue
                            
                            expect(actual?.toString) == FakeError.fakeError.toString
                        }
                    }
                }

                context("category does not exist") {
                    let fakeCategory = CategoryFactory.stubCategory(name: "fakeName")
                    let fakeCategory2 = CategoryFactory.stubCategory()
                    var returnedValue: Error?
                    
                    beforeEach {
                        fakeFileManagerService.retrieveStubReturnValue = [fakeCategory]
                        fakeFileManagerService.storeStubThrowError = false
                        returnedValue = subject.updateCategory(fakeCategory2)
                    }
                    
                    it("does not call the FileManagerService's storage method") {
                        let actual = fakeFileManagerService.storeCapturedObjectParam
                        
                        expect(actual).to(beNil())
                    }
                    
                    it("does not call the delegate's categoriesUpdated method") {
                        let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                        
                        expect(actual).to(beNil())
                    }
                    
                    it("returns the right error") {
                        let actual = returnedValue
                        
                        expect(actual?.toString) == LocalCategoryStorageServiceError.notFoundError(fakeCategory2.uuid).toString
                    }
                }
            }

            describe("removeCategory(byId:)") {
                context("category exists") {
                    context("file manager service's store method does not throw error") {
                        let fakeCategory = CategoryFactory.stubCategory()
                        var returnedValue: Error?
                        
                        beforeEach {
                            fakeFileManagerService.retrieveStubReturnValue = [fakeCategory]
                            fakeFileManagerService.storeStubThrowError = false
                            returnedValue = subject.removeCategory(byId: fakeCategory.uuid!)
                        }
                        
                        it("calls the FileManagerService's storage method with the right array") {
                            let actual = fakeFileManagerService.storeCapturedObjectParam as? [listMaven.Category]
                            
                            expect(actual).to(beEmpty())
                        }
                        
                        it("calls the delegate's categoriesUpdated method with the right categories") {
                            let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                            let expected = fakeFileManagerService.retrieveStubReturnValue as? [listMaven.Category]
                            
                            expect(actual) == expected
                        }
                        
                        it("returns no error") {
                            let actual = returnedValue
                            
                            expect(actual).to(beNil())
                        }
                    }
                    
                    context("file manager service's store method throws error") {
                        let fakeCategory = CategoryFactory.stubCategory()
                        var returnedValue: Error?
                        
                        beforeEach {
                            fakeFileManagerService.retrieveStubReturnValue = [fakeCategory]
                            fakeFileManagerService.storeStubThrowError = true
                            returnedValue = subject.removeCategory(byId: fakeCategory.uuid!)
                        }
                        
                        it("calls the FileManagerService's storage method with the right array") {
                            let actual = fakeFileManagerService.storeCapturedObjectParam as? [listMaven.Category]
                            
                            expect(actual).to(beEmpty())
                        }
                        
                        it("does not call the delegate's categoriesUpdated method") {
                            let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                            
                            expect(actual).to(beNil())
                        }
                        
                        it("returns the right error") {
                            let actual = returnedValue
                            
                            expect(actual?.toString) == FakeError.fakeError.toString
                        }
                    }
                }
                
                context("category does not exist") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    let fakeNonExistentId = "fakeNonExistentId"
                    var returnedValue: Error?
                    
                    beforeEach {
                        fakeFileManagerService.retrieveStubReturnValue = [fakeCategory]
                        fakeFileManagerService.storeStubThrowError = false
                        returnedValue = subject.removeCategory(byId: fakeNonExistentId)
                    }
                    
                    it("does not call the FileManagerService's storage method") {
                        let actual = fakeFileManagerService.storeCapturedObjectParam
                        
                        expect(actual).to(beNil())
                    }
                    
                    it("does not call the delegate's categoriesUpdated method") {
                        let actual = fakeDelegate.categoriesUpdatedCapturedCategoriesParam
                        
                        expect(actual).to(beNil())
                    }
                    
                    it("returns no error") {
                        let actual = returnedValue
                        
                        expect(actual?.toString) == LocalCategoryStorageServiceError.notFoundError(fakeNonExistentId).toString
                    }
                }
            }
        }
    }
}

class FakeLocalCategoryStorageServiceDelegate: LocalCategoryStorageServiceDelegate {
    var categoriesUpdatedCapturedCategoriesParam: [listMaven.Category]?

    func localCategoryStorageService(
        _ localCategoryStorageService: LocalCategoryStorageServiceProtocol,
        categoriesUpdated categories: [listMaven.Category]
    ) {
        categoriesUpdatedCapturedCategoriesParam = categories
    }
}
