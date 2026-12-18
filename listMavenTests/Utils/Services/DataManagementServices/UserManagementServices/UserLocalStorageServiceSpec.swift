import Quick
import Nimble

@testable import listMaven

class UserLocalStorageServiceSpec: QuickSpec {
    override func spec() {
        var subject: UserLocalStorageService!
        var fakeDelegate: FakeUserLocalStorageServiceDelegate!
        var fakeFileManagerService: FakeFileManagerService!
        
        beforeEach {
            fakeDelegate = FakeUserLocalStorageServiceDelegate()
            fakeFileManagerService = FakeFileManagerService()
            FakeFileManagerService.shared = fakeFileManagerService
        }
        
        describe("Methods") {
            describe("getListsOrder()") {
                let fakeListsOrder = ["as", "df"]
                var returnedValue: (listOrder: [String]?, error: Error?)?
                
                beforeEach {
                    subject = UserLocalStorageService()
                    subject.fileManagerService = FakeFileManagerService.shared
                    fakeFileManagerService.retrieveStubReturnValue = fakeListsOrder
                    
                    returnedValue = subject.getListsOrder()
                }
                
                it("calls the FileManagerService's retrieve method with the right file name") {
                    let actual = fakeFileManagerService.retrieveCapturedFileNameParam
                    let expected = "listsOrder"
                    
                    expect(actual) == expected
                }
                
                it("calls the FileManagerService's retrieve method with the right type") {
                    let actual = fakeFileManagerService.retrieveCapturedTypeParam
                    let expected = [String].Type.self
                    
                    expect(actual).to(beAKindOf(expected))
                }
                
                it("returns the right value") {
                    let actual = returnedValue?.listOrder
                    let expected = fakeFileManagerService.retrieveStubReturnValue as? [String]
                    
                    expect(actual) == expected
                }
            }
            
            describe("updateListsOrder(_:)") {
                context("no save error") {
                    let fakeListsOrder = ["as", "df"]
                    var returnedValue: Error?
                    
                    beforeEach {
                        subject = UserLocalStorageService()
                        subject.delegate = fakeDelegate
                        subject.fileManagerService = FakeFileManagerService.shared
                        fakeFileManagerService.retrieveStubReturnValue = fakeListsOrder
                        fakeFileManagerService.storeStubThrowError = false
                        
                        returnedValue = subject.updateListsOrder(fakeListsOrder)
                    }
                    
                    it("calls the FileManagerService's store method with the right data") {
                        let actual = fakeFileManagerService.storeCapturedObjectParam as? [String]
                        let expected = fakeListsOrder
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the FileManagerService's store method with the right dir") {
                        let actual = fakeFileManagerService.storeCapturedDirParam
                        
                        expect(actual).to(beNil())
                    }

                    it("calls the FileManagerService's store method with the right file name") {
                        let actual = fakeFileManagerService.storeCapturedWithNameParam
                        let expected = "listsOrder"
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the delegate's listOrderUpdated method with the right listOrder") {
                        let actual = fakeDelegate.listOrderUpdatedCapturedListOrderParam
                        let expected = fakeListsOrder
                        
                        expect(actual) == expected
                    }
                    
                    it("returns nil") {
                        let actual = returnedValue
                        
                        expect(actual).to(beNil())
                    }
                }
                
                context("save error") {
                    let fakeListsOrder = ["as", "df"]
                    var returnedValue: Error?
                    
                    beforeEach {
                        subject = UserLocalStorageService()
                        subject.delegate = fakeDelegate
                        subject.fileManagerService = FakeFileManagerService.shared
                        fakeFileManagerService.retrieveStubReturnValue = fakeListsOrder
                        fakeFileManagerService.storeStubThrowError = true
                        
                        returnedValue = subject.updateListsOrder(fakeListsOrder)
                    }
                    
                    it("calls the FileManagerService's store method with the right data") {
                        let actual = fakeFileManagerService.storeCapturedObjectParam as? [String]
                        let expected = fakeListsOrder
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the FileManagerService's store method with the right dir") {
                        let actual = fakeFileManagerService.storeCapturedDirParam
                        
                        expect(actual).to(beNil())
                    }

                    it("calls the FileManagerService's store method with the right file name") {
                        let actual = fakeFileManagerService.storeCapturedWithNameParam
                        let expected = "listsOrder"
                        
                        expect(actual) == expected
                    }
                    
                    it("does not call the delegate's listOrderUpdated method with the right listOrder") {
                        let actual = fakeDelegate.listOrderUpdatedCapturedListOrderParam
                        
                        expect(actual).to(beNil())
                    }
                    
                    it("returns the right error") {
                        let actual = returnedValue
                        
                        expect(actual?.toString) == FakeError.fakeError.toString
                    }
                }
            }
        }
    }
}

class FakeUserLocalStorageServiceDelegate: UserLocalStorageServiceDelegate {
    var listOrderUpdatedCapturedListOrderParam: [String]?

    func userLocalStorageService(
        _ userLocalStorageService: UserLocalStorageServiceProtocol,
        listOrderUpdated listOrder: [String]
    ) {
        listOrderUpdatedCapturedListOrderParam = listOrder
    }
}
