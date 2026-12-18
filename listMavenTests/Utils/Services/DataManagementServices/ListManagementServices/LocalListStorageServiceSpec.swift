import Quick
import Nimble

@testable import listMaven

class LocalListStorageServiceSpec: QuickSpec {
    override func spec() {
        var subject: LocalListStorageService!
        var fakeFileManagerService: FakeFileManagerService!
        
        beforeEach {
            fakeFileManagerService = FakeFileManagerService()
            subject = LocalListStorageService()
            subject.fileManagerService = fakeFileManagerService
        }
        
        describe("Public Methods") {
            describe("getLists()") {
                context("happy path") {
                    let fakeLists = ListFactory.stubListArray()
                    var response: (lists: [List]?, error: Error?)!
                    beforeEach {
                        fakeFileManagerService.retrieveAllListFilesStubReturnValue = fakeLists
                        response = subject.getLists()
                    }
                    
                    it("returns the right lists") {
                        let actual = response.lists
                        let expected = fakeLists
                        
                        expect(actual) == expected
                    }
                    
                    it("does not return an error") {
                        let actual = response.error
                        
                        expect(actual).to(beNil())
                    }
                }
                context("file manager service throws error") {
                    let fakeError = FakeError.fakeError
                    var response: (lists: [List]?, error: Error?)!
                    beforeEach {
                        fakeFileManagerService.retrieveAllListFilesStubThrowError = fakeError
                        response = subject.getLists()
                    }
                    
                    it("does not return a list") {
                        let actual = response.lists
                        
                        expect(actual).to(beNil())
                    }
                    
                    it("returns the right error") {
                        let actual = response.error
                        let expected = LocalListStorageServiceError.general(fakeError.toString)
                        
                        expect(actual?.toString) == expected.toString
                    }
                }
            }
            
            describe("saveList(_:ignoreItems:") {
                context("happy path") {
                    context("add") {
                        let fakeList = ListFactory.stubList()
                        let fakeLists: [List] = []
                        var response: (list: List?, error: Error?)!
                        beforeEach {
                            fakeFileManagerService.retrieveAllListFilesStubReturnValue = fakeLists
                            response = subject.saveList(fakeList, ignoreItems: false)
                        }
                        
                        it("calls the file manager service's store method with the right data") {
                            let actual = fakeFileManagerService.storeCapturedObjectParam as? List
                            let expected = fakeList
                            
                            expect(actual) == expected
                        }
                        
                        it("calls the file manager service's store method with the right directory") {
                            let actual = fakeFileManagerService.storeCapturedDirParam
                            let expected = "lists"
                            
                            expect(actual) == expected
                        }
                        
                        it("calls the file manager service's store method with the right fileName") {
                            let actual = fakeFileManagerService.storeCapturedWithNameParam
                            let expected = "list_\(fakeList.uuid!)"
                            
                            expect(actual) == expected
                        }
                        
                        it("calls the file manager service's store method with the right ext") {
                            let actual = fakeFileManagerService.storeCapturedWithExtParam
                            let expected = "list"
                            
                            expect(actual) == expected
                        }
                        
                        it("returns the right list") {
                            let actual = response.list
                            let expected = fakeList
                            
                            expect(actual) == expected
                        }
                        
                        it("does not return an error") {
                            let actual = response.error
                            
                            expect(actual).to(beNil())
                        }
                    }
                    context("update") {
                        context("ignore items true") {
                            let fakeList = ListFactory.stubList()
                            let fakeLists: [List] = [fakeList]
                            var fakeUpdatedList = fakeList
                            fakeUpdatedList.name = "newFakeName"
                            fakeUpdatedList.items = ListItemFactory.stubListItemArray()
                            var response: (list: List?, error: Error?)!
                            beforeEach {
                                fakeFileManagerService.retrieveAllListFilesStubReturnValue = fakeLists
                                response = subject.saveList(fakeUpdatedList, ignoreItems: true)
                            }
                            
                            it("stores the correct list") {
                                let actual = (fakeFileManagerService.storeCapturedObjectParam as? List)?.name
                                let expected = fakeUpdatedList.name
                                
                                expect(actual) == expected
                            }
                            
                            it("does not update the list items from the sent in list") {
                                let actual = (fakeFileManagerService.storeCapturedObjectParam as? List)?.items
                                let expected = fakeList.items
                                
                                expect(actual) == expected
                            }
                            
                            it("returns the right list") {
                                fakeUpdatedList.items = []
                                let actual = response.list
                                let expected = fakeUpdatedList
                                
                                expect(actual) == expected
                            }
                            
                            it("returns the right error") {
                                let actual = response.error
                                
                                expect(actual).to(beNil())
                            }
                        }
                        context("ignore items false") {
                            var fakeList = ListFactory.stubList()
                            let fakeLists: [List] = [fakeList]
                            fakeList.name = "newFakeName"
                            fakeList.items = ListItemFactory.stubListItemArray()
                            var response: (list: List?, error: Error?)!
                            beforeEach {
                                fakeFileManagerService.retrieveAllListFilesStubReturnValue = fakeLists
                                response = subject.saveList(fakeList, ignoreItems: false)
                            }
                            
                            it("stores the correct list") {
                                let actual = (fakeFileManagerService.storeCapturedObjectParam as? List)?.name
                                let expected = fakeList.name
                                
                                expect(actual) == expected
                            }
                            
                            it("updates the list items from the sent in list") {
                                let actual = (fakeFileManagerService.storeCapturedObjectParam as? List)?.items
                                let expected = fakeList.items
                                
                                expect(actual) == expected
                            }
                            
                            it("returns the right list") {
                                let actual = response.list
                                let expected = fakeList
                                
                                expect(actual) == expected
                            }
                            
                            it("returns the right error") {
                                let actual = response.error
                                
                                expect(actual).to(beNil())
                            }
                        }
                    }
                }
                context("file manager service throws error") {
                    let fakeError = FakeError.fakeError
                    let fakeList = ListFactory.stubList()
                    var response: (list: List?, error: Error?)!
                    beforeEach {
                        fakeFileManagerService.retrieveAllListFilesStubThrowError = fakeError
                        response = subject.saveList(fakeList, ignoreItems: false)
                    }
                    
                    it("returns nil for a list") {
                        let actual = response.list
                        
                        expect(actual).to(beNil())
                    }
                    
                    it("returns the right error") {
                        let actual = response.error
                        
                        expect(actual?.toString) == LocalListStorageServiceError.general(fakeError.toString).toString
                    }
                }
            }
            
            describe("removeList(id:)") {
                let fakeListId = "fakeListId"
                var actualError: Error?
                beforeEach {
//                    fakeFileManagerService.removeStubThrowError = true
                    actualError = subject.removeList(id: fakeListId)
                }
                
                it("calls the fileManagerService's remove with the right directory") {
                    let actual = fakeFileManagerService.removeCapturedFromDirParam
                    let expected = "lists"
                    
                    expect(actual) == expected
                }
                
                it("calls the fileManagerService's remove with the right file name") {
                    let actual = fakeFileManagerService.removeCapturedFileNameParam
                    let expected = "list_\(fakeListId)"
                    
                    expect(actual) == expected
                }
                
                it("calls the fileManagerService's remove with the right extension") {
                    let actual = fakeFileManagerService.removeCapturedWithExtParam
                    let expected = "list"
                    
                    expect(actual) == expected
                }
                
                it("returns the right error") {
                    let actual = actualError
                    
                    expect(actual).to(beNil())
                }
            }
            
            describe("saveListItem(_:onListWithId:)") {
                context("happy path") {
                    context("add") {
                        let fakeListItem = ListItemFactory.stubListItem()
                        let fakeList = ListFactory.stubList(items: [])
                        var response: Error?
                        beforeEach {
                            fakeFileManagerService.retrieveAllListFilesStubReturnValue = [fakeList]
                            response = subject.saveListItem(fakeListItem, onListWithId: fakeList.uuid!)
                        }
                        
                        it("calls the file manager service's store method with the right object") {
                            let actual = fakeFileManagerService.storeCapturedObjectParam as? List
                            var expectedList = fakeList
                            expectedList.items = [fakeListItem]
                            
                            expect(actual) == expectedList
                        }
                        
                        it("returns the right error") {
                            let actual = response
                            
                            expect(actual).to(beNil())
                        }
                    }
                    
                    context("update") {
                        let fakeListItem = ListItemFactory.stubListItem()
                        var updatedFakeListItem = fakeListItem
                        updatedFakeListItem.name = "newName"
                        let fakeList = ListFactory.stubList(items: [fakeListItem])
                        var response: Error?
                        beforeEach {
                            fakeFileManagerService.retrieveAllListFilesStubReturnValue = [fakeList]
                            response = subject.saveListItem(updatedFakeListItem, onListWithId: fakeList.uuid!)
                        }
                        
                        it("calls the file manager service's store method with the right object") {
                            let actual = fakeFileManagerService.storeCapturedObjectParam as? List
                            var expectedList = fakeList
                            expectedList.items = [updatedFakeListItem]
                            
                            expect(actual) == expectedList
                        }
                        
                        it("returns the right error") {
                            let actual = response
                            
                            expect(actual).to(beNil())
                        }
                    }
                }
                
                context("error") {
                    context("file manager service throws error") {
                        let fakeError = FakeError.fakeError
                        let fakeListItem = ListItemFactory.stubListItem()
                        let fakeList = ListFactory.stubList()
                        var response: Error?
                        beforeEach {
                            fakeFileManagerService.retrieveAllListFilesStubThrowError = fakeError
                            response = subject.saveListItem(fakeListItem, onListWithId: fakeList.uuid!)
                        }
                        
                        it("returns the right error") {
                            let actual = response?.toString
                            let expected = LocalListStorageServiceError.general(fakeError.toString).toString
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("cannot find list locally") {
                        let fakeListItem = ListItemFactory.stubListItem()
                        let fakeList = ListFactory.stubList()
                        var response: Error?
                        beforeEach {
                            fakeFileManagerService.retrieveAllListFilesStubReturnValue = []
                            response = subject.saveListItem(fakeListItem, onListWithId: fakeList.uuid!)
                        }
                        
                        it("returns the right error") {
                            let actual = response?.toString
                            let expected = LocalListStorageServiceError.general(LocalListStorageServiceError.badId.toString).toString
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
            
            describe("removeListItem(id:fromListWithId:)") {
                context("happy path") {
                    let fakeListItem = ListItemFactory.stubListItem()
                    let fakeList = ListFactory.stubList(items: [fakeListItem])
                    var response: Error?
                    beforeEach {
                        fakeFileManagerService.retrieveAllListFilesStubReturnValue = [fakeList]
                        response = subject.removeListItem(id: fakeListItem.uuid!, fromListWithId: fakeList.uuid!)
                    }
                    
                    it("calls the file manager service's store method with the right object") {
                        let actual = fakeFileManagerService.storeCapturedObjectParam as? List
                        var expectedList = fakeList
                        expectedList.items = []
                        
                        expect(actual) == expectedList
                    }
                    
                    it("returns the right error") {
                        let actual = response
                        
                        expect(actual).to(beNil())
                    }
                }
            }
            
            // TODO: this requires turning storeCapturedObjectParam into an array
//            describe("moveListItemToNewList") {
//                context("happy path") {
//                    let fakeListItem = ListItemFactory.stubListItem()
//                    let fakeSrcList = ListFactory.stubList(items: [fakeListItem])
//                    let fakeDestList = ListFactory.stubList(items: [])
//                    var returnedError: Error?
//
//                    beforeEach {
//                        fakeFileManagerService.retrieveAllListFilesStubReturnValue = [fakeSrcList, fakeDestList]
//                        fakeFileManagerService.storeStubThrowError = false
//                        returnedError = subject.moveListItemToNewList(
//                            fakeListItem,
//                            fromListWithId: fakeSrcList.uuid!,
//                            toListWithId: fakeDestList.uuid!)
//                    }
//
//                    it("") {
//
//                    }
//                }
//            }
            
            describe("updateCategoryOnAllItems") {
                let fakeCategory = CategoryFactory.stubCategory()
                var fakeCategoryUpdated = fakeCategory
                fakeCategoryUpdated.name = "updatedName"
                let fakeListItem = ListItemFactory.stubListItem(category: fakeCategory)
                let fakeListItem2 = ListItemFactory.stubListItem(category: nil)
                let fakeList = ListFactory.stubList(items: [fakeListItem])
                let fakeList2 = ListFactory.stubList(items: [fakeListItem2])
                let fakeLists = [fakeList, fakeList2]
                
                beforeEach {
                    fakeFileManagerService.retrieveAllListFilesStubReturnValue = fakeLists
                    subject.updateCategoryOnAllItems(id: fakeCategory.uuid!, to: fakeCategoryUpdated)
                }
                
                it("calls the file manager service's store method with the right object") {
                    let actual = (fakeFileManagerService.storeCapturedObjectParam as? List)?.uuid
                    let expected = fakeList.uuid
                    
                    expect(actual) == expected
                }
                
                it("calls the local storage service's saveListItem with the right list item") {
                    let actual = (fakeFileManagerService.storeCapturedObjectParam as? List)?.items?[0].categoryV2
                    let expected = fakeCategoryUpdated
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
