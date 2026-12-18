import Quick
import Nimble

@testable import listMaven

class LocalAddedItemDataStorageServiceSpec: QuickSpec {
    override func spec() {
        var subject: LocalAddedItemDataStorageService!
        var fakeFileManagerService: FakeFileManagerService!
        
        beforeEach {
            fakeFileManagerService = FakeFileManagerService()
            FakeFileManagerService.shared = fakeFileManagerService
            
            subject = LocalAddedItemDataStorageService()
            subject.fileManagerService = FakeFileManagerService.shared
        }
        
        describe("Public Methods") {
            describe("getAddedItemData()") {
//                context("happy path") {
//                    context("file already exists") {
//                        var response: [AddedItemData]!
//                        beforeEach {
//                            fakeFileManagerService.fileExistsStubReturnValue = true
//                            fakeFileManagerService.retrieveStubReturnValue = AddedItemDataFactory.stubCategoryDataArray()
//                            response = subject.getAddedItemData()
//                        }
//                        it("calls the file manager service's retrieve method with the right file name") {
//                            let actual = fakeFileManagerService.retrieveCapturedFileNameParam
//                            let expected = "addedItemData"
//
//                            expect(actual) == expected
//                        }
//
//                        it("calls the file manager service's retrieve method with the right object type") {
//                            let actual = fakeFileManagerService.retrieveCapturedTypeParam as? [AddedItemData]
//                            let expected = [AddedItemData].self
//
//                            expect(actual).to(beAKindOf(expected))
//                        }
//
//                        it("returns the right data") {
//                            let actual = response
//                            let expected = fakeFileManagerService.retrieveStubReturnValue as? [AddedItemData]
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("file does not already exist") {
//                        it("calls the file manager service's save method with the right file name") {
//
//                        }
//
//                        it("calls the file manager service's save method with the right object") {
//
//                        }
//                    }
//                }
                
                context("file manager service throws error") {
                    
                }
            }
            
            describe("saveAddedItemData(_:)") {
                
            }
            
            describe("removeAddedItemData(name:)") {
                
            }
            
            describe("removeAllAddedItemData()") {
                
            }
        }
    }
}
