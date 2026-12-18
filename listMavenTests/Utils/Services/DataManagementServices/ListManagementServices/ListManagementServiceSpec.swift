import Quick
import Nimble

@testable import listMaven

class ListManagementServiceSpec: QuickSpec {
    override func spec() {
        var subject: ListManagementService!
        var fakeListRealmService: FakeListRealmService!
        var fakeLocalStorageService: FakeLocalListStorageService!
        
        beforeEach {
            fakeListRealmService = FakeListRealmService()
            fakeLocalStorageService = FakeLocalListStorageService()
        }
        
        describe("init") {
            context("storage context local") {
                beforeEach {
                    subject = ListManagementService(
                        storageContext: .local,
                        listRealmService: fakeListRealmService)
                }
    
                it("assigns the right context to the storageContext property") {
                    let actual = subject.storageContext
                    let expected = StorageContext.local
                    
                    expect(actual) == expected
                }
            }
            
            context("storage context remote") {
                beforeEach {
                    subject = ListManagementService(
                        storageContext: .remote,
                        listRealmService: fakeListRealmService)
                }
                
                it("assigns the right context to the storageContext property") {
                    let actual = subject.storageContext
                    let expected = StorageContext.remote
                    
                    expect(actual) == expected
                }
                
                it("assigns the listRealmService property") {
                    let actual = subject.listRealmService
                    let expected = fakeListRealmService
                    
                    expect(actual) === expected
                }
                
                it("assigns the subject to the listRealmService's delegate") {
                    let actual = fakeListRealmService.delegate
                    let expected = subject
                    
                    expect(actual) === expected
                }
            }
        }
        
        describe("Public methods") {
            // MARK: - List Operations
            
            describe("getLists") {
                let fakeLists = ListFactory.stubListArray()
                context("storage context local") {
                    context("localStorageService happy path") {
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.getListsStubReturn = (fakeLists, nil)
                        }
                        
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.getLists { actualLists in
                                    // it calls the local storage service's getLists method
                                    expect(fakeLocalStorageService.getListsCalled).to(beTrue())
                                    
                                    // propagates the right lists through
                                    expect(actualLists) == fakeLists
                                    
                                    done()
                                }
                            }
                        }
                    }
                    context("localStorageService returns error") {
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.getListsStubReturn = (nil, FakeError.fakeError)
                        }
                        
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.getLists { actualLists in
                                    // it calls the local storage service's getLists method
                                    expect(fakeLocalStorageService.getListsCalled).to(beTrue())
                                    
                                    // propagates an empty list
                                    expect(actualLists).to(beEmpty())
                                    
                                    done()
                                }
                            }
                        }
                    }
                }
                context("storage context remote") {
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        fakeListRealmService.getListsStubReturn = fakeLists
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.getLists { actualLists in
                                // it calls the ListRealmService's getLists method
                                expect(fakeListRealmService.getListsCalled).to(beTrue())
                                
                                // propagates the right lists
                                expect(actualLists) == fakeLists
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("addNewList(name:completion:)") {
                let fakeName = "fakeName "
                let fakeItemSortStyle = List.ItemSortStyle.dateCreated
                let fakeCategorySortStyle = List.CategorySortStyle.aToz
                let fakeList = ListFactory.stubList(name: fakeName)
                context("name non-empty") {
                    context("storage context local") {
                        context("localStorageService does not throw error") {
                            beforeEach {
                                subject = ListManagementService(
                                    storageContext: .local,
                                    listRealmService: fakeListRealmService)
                                subject.localStorageService = fakeLocalStorageService
                                fakeLocalStorageService.saveListStubReturn = (fakeList, nil)
                            }
                            it("returns the new list, error is nil") {
                                waitUntil { done in
                                    subject.addNewList(name: fakeName, itemSortStyle: fakeItemSortStyle, categorySortStyle: fakeCategorySortStyle) { actualList, actualError in
                                        
                                        // it calls localStorageService's saveList with a list that has the right name
                                        let actualName = fakeLocalStorageService.saveListCapturedListParam?.name
                                        let expectedName = fakeName.trimmingCharacters(in: .whitespacesAndNewlines)
                                        expect(actualName) == expectedName
                                        
                                        // it calls localStorageService's saveList with a list that has the right listItemSortStyle
                                        expect(fakeLocalStorageService.saveListCapturedListParam?.listItemSortStyle) == fakeItemSortStyle
                                        
                                        // it calls localStorageService's saveList with a list that has the right categorySortStyle
                                        expect(fakeLocalStorageService.saveListCapturedListParam?.categorySortStyle) == fakeCategorySortStyle

                                        expect(actualError).to(beNil())
                                        expect(actualList?.name) == fakeName
                                        
                                        done()
                                    }
                                }
                            }
                        }
                        
                        context("localStorageService throws error") {
                            beforeEach {
                                subject = ListManagementService(
                                    storageContext: .local,
                                    listRealmService: fakeListRealmService)
                                subject.localStorageService = fakeLocalStorageService
                                fakeLocalStorageService.saveListStubReturn = (nil, FakeError.fakeError)
                            }
                            
                            it("returns an error, list is nil") {
                                waitUntil { done in
                                    subject.addNewList(name: fakeName, itemSortStyle: fakeItemSortStyle, categorySortStyle: fakeCategorySortStyle) { actualList, actualError in
                                        expect(actualList).to(beNil())
                                        expect(actualError).toNot(beNil())

                                        done()
                                    }
                                }
                            }
                        }
                    }
                    
                    context("storage context remote") {
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .remote,
                                listRealmService: fakeListRealmService)
                            fakeListRealmService.addListStubReturn = fakeList
                        }
                        
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.addNewList(name: fakeName, itemSortStyle: fakeItemSortStyle, categorySortStyle: fakeCategorySortStyle) { actualList, actualError in
                                    // it calls ListRealmService's saveList with a list that has the right name
                                    let actualName = fakeListRealmService.addListCapturedListParam?.name
                                    let expectedName = fakeName.trimmingCharacters(in: .whitespacesAndNewlines)
                                    expect(actualName) == expectedName
                                    
                                    expect(actualError).to(beNil())
                                    expect(actualList) == fakeListRealmService.addListStubReturn

                                    done()
                                }
                            }
                        }
                    }
                }
                
                context("name is empty") {
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                    }
                    
                    it("returns an error, list is nil") {
                        waitUntil { done in
                            subject.addNewList(name: "", itemSortStyle: fakeItemSortStyle, categorySortStyle: fakeCategorySortStyle) { actualList, actualError in
                                expect(actualList).to(beNil())
                                expect(actualError?.toString) == ListManagementServiceError.emptyNameError("name cannot be empty").toString

                                done()
                            }
                        }
                    }
                }
            }
            
            describe("addNewList(_:completion:)") {
                context("storage context local") {
                    context("localStoreService does not throw error") {
                        let fakeList = ListFactory.stubList()
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.saveListStubReturn = (fakeList, nil)
                        }
                        it("returns the new list, error is nil") {
                            waitUntil { done in
                                subject.addNewList(fakeList) { actualList, actualError in
                                    // it calls localStorageService's saveList with the right list
                                    expect(fakeLocalStorageService.saveListCapturedListParam) == fakeList
                                    
                                    expect(actualError).to(beNil())
                                    expect(actualList) == fakeList
                                    
                                    done()
                                }
                            }
                        }
                    }
                    
                    context("localStoreService throws error") {
                        let fakeList = ListFactory.stubList()
                        let fakeError = FakeError.fakeError
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.saveListStubReturn = (nil, fakeError)
                        }
                        it("does not return list, returns error") {
                            waitUntil { done in
                                subject.addNewList(fakeList) { actualList, actualError in
                                    // it calls localStorageService's saveList with the right list
                                    expect(fakeLocalStorageService.saveListCapturedListParam) == fakeList
                                    
                                    expect(actualError?.toString) == fakeError.toString
                                    expect(actualList).to(beNil())
                                    
                                    done()
                                }
                            }
                        }
                    }
                }
                
                context("storage context remote") {
                    let fakeList = ListFactory.stubList()
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        fakeListRealmService.addListStubReturn = fakeList
                    }
                    it("returns the new list, error is nil") {
                        waitUntil { done in
                            subject.addNewList(fakeList) { actualList, actualError in
                                // it calls ListRealmService's addList with the right list
                                expect(fakeListRealmService.addListCapturedListParam) == fakeList
                                
                                expect(actualError).to(beNil())
                                expect(actualList) == fakeListRealmService.addListStubReturn
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("generateNewList") {
                context("name is non-empty") {
                    let fakeName = "fakeName"
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .local,
                            listRealmService: fakeListRealmService)
                    }
                    
                    it("returns a list with the right name") {
                        let actual = subject.generateNewList(name: fakeName).name
                        let expected = fakeName
                        
                        expect(actual) == expected
                    }
                }
                
                context("name is empty") {
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .local,
                            listRealmService: fakeListRealmService)
                    }
                    it("returns a list with the right name") {
                        let actual = subject.generateNewList(name: "").name
                        let expected = "New List"
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("updateList") {
                context("storage context local") {
                    context("localStorageService does not throw error") {
                        let fakeList = ListFactory.stubList()
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.saveListStubReturn = (fakeList, nil)
                        }
                        it("returns the same list, error is nil") {
                            waitUntil { done in
                                subject.updateList(fakeList) { actualError in
                                    // it calls the localStorageService's saveList with the right list
                                    expect(fakeLocalStorageService.saveListCapturedListParam) == fakeList
                                    
                                    // it calls the localStorageService's saveList with the right ignoreItems boolean
                                    expect(fakeLocalStorageService.saveListCapturedIgnoreItemsParam).to(beFalse())
                                    
                                    // it propagates the right error
                                    expect(actualError).to(beNil())
                                    
                                    done()
                                }
                            }
                        }
                    }
                    
                    context("localStorageService throws error") {
                        let fakeList = ListFactory.stubList()
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.saveListStubReturn = (nil, FakeError.fakeError)
                        }
                        
                        it("returns an error, list is nil") {
                            waitUntil { done in
                                subject.updateList(fakeList) { actualError in
                                    // it propagates the right error
                                    expect(actualError?.toString) == fakeLocalStorageService.saveListStubReturn?.1?.toString

                                    done()
                                }
                            }
                        }
                    }
                }
                
                context("storage context remote") {
                    let fakeList = ListFactory.stubList()
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        fakeListRealmService.updateListStubReturn = FakeError.fakeError
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.updateList(fakeList) { actualError in
                                // it calls the ListRealmService's updateList with the right list
                                expect(fakeListRealmService.updateListCapturedListParam) == fakeList
                                
                                // it propagates the right error
                                expect(actualError?.toString) == fakeListRealmService.updateListStubReturn?.toString
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("removeList") {
                context("storage context local") {
                    context("localStorageService does not throw error") {
                        let fakeList = ListFactory.stubList()
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.removeListStubReturn = nil
                        }
                        it("returns the deleted list, no error") {
                            waitUntil { done in
                                subject.removeList(fakeList) { actualError in
                                    // it calls localStorageService's removeList() with the list id
                                    expect(fakeLocalStorageService.removeListCapturedIdParam) == fakeList.uuid

                                    // it propagates the right error
                                    expect(actualError).to(beNil())
                                    
                                    done()
                                }
                            }
                        }
                    }
                    
                    context("localStorageService throws error") {
                        let fakeList = ListFactory.stubList()
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.removeListStubReturn = FakeError.fakeError
                        }
                        
                        it("returns an error, list is nil") {
                            waitUntil { done in
                                subject.removeList(fakeList) { actualError in
                                    
                                    // it propagates the right error
                                    expect(actualError?.toString) == fakeLocalStorageService.removeListStubReturn?.toString

                                    done()
                                }
                            }
                        }
                    }
                }
                
                context("storage context remote") {
                    let fakeList = ListFactory.stubList()
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        fakeListRealmService.removeListStubReturn = FakeError.fakeError
                    }
                    
                    it("returns the deleted list, no error") {
                        waitUntil { done in
                            subject.removeList(fakeList) {actualError in
                                // it calls ListRealmService's removeList() with the right list
                                expect(fakeListRealmService.removeListCapturedListParam) == fakeList
                                
                                // it propagates the right error
                                expect(actualError?.toString) == fakeListRealmService.removeListStubReturn?.toString
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            // TODO: move to user management service
            // MARK: - List Order Operations
            
//            describe("getListOrder") {
//                context("localStorageService does not throw error") {
//                    let fakeListsOrder = ["1", "2", "3"]
//                    beforeEach {
//                        subject = ListManagementService(
//                            storageContext: .local,
//                            listRealmService: fakeListRealmService)
//                        subject.localStorageService = fakeLocalStorageService
//                        fakeLocalStorageService.getListsOrderStubReturn = (fakeListsOrder, nil)
//                    }
//
//                    it("does the right stuff") {
//                        waitUntil { done in
//                            subject.getListOrder { actualOrder in
//                                // it calls the local storage service's getListsOrder method
//                                expect(fakeLocalStorageService.getListsOrderCalled).to(beTrue())
//
//                                // it propagates the right array through
//                                expect(actualOrder) == fakeListsOrder
//
//                                done()
//                            }
//                        }
//                    }
//                }
//
//                context("listsOrder nil, error returned") {
//                    beforeEach {
//                        subject = ListManagementService(
//                            storageContext: .local,
//                            listRealmService: fakeListRealmService)
//                        subject.localStorageService = fakeLocalStorageService
//                        fakeLocalStorageService.getListsOrderStubReturn = (nil, FakeError.fakeError)
//                    }
//
//                    it("does the right stuff") {
//                        waitUntil { done in
//                            subject.getListOrder { actualOrder in
//                                // it calls the local storage service's getListsOrder method
//                                expect(fakeLocalStorageService.getListsOrderCalled).to(beTrue())
//
//                                // it propagates an empty array through
//                                expect(actualOrder).to(beEmpty())
//
//                                done()
//                            }
//                        }
//                    }
//                }
//            }
            
//            describe("updateListOrder") {
//                let fakeListsOrder = ["1", "2", "3"]
//                context("localStorageService does not throw error") {
//                    beforeEach {
//                        subject = ListManagementService(
//                            storageContext: .local,
//                            listRealmService: fakeListRealmService)
//                        subject.localStorageService = fakeLocalStorageService
//                    }
//                    it("does the right stuff") {
//                        waitUntil { done in
//                            subject.updateListOrder(order: fakeListsOrder) { actualError in
//                                // it calls the local storage service's updateListsOrder method with the right array
//                                expect(fakeLocalStorageService.updateListsOrderCapturedOrderParam) == fakeListsOrder
//
//                                // it propagates the right error through
//                                expect(actualError).to(beNil())
//
//                                done()
//                            }
//                        }
//                    }
//                }
//
//                context("localStorageService throws error") {
//                    beforeEach {
//                        subject = ListManagementService(
//                            storageContext: .local,
//                            listRealmService: fakeListRealmService)
//                        subject.localStorageService = fakeLocalStorageService
//                        fakeLocalStorageService.updateListsOrderStubReturn = FakeError.fakeError
//                    }
//                    it("does the right stuff") {
//                        waitUntil { done in
//                            subject.updateListOrder(order: fakeListsOrder) { actualError in
//                                expect(fakeLocalStorageService.updateListsOrderCapturedOrderParam) == fakeListsOrder
//                                expect(actualError).toNot(beNil())
//                                done()
//                            }
//                        }
//                    }
//                }
//            }
            
            // MARK: - List Item Operations
            
            describe("addListItem") {
                context("storage context local") {
                    let fakeItemName = "fakeItemName"
                    let fakeCategory = CategoryFactory.stubCategory()
                    let fakeList = ListFactory.stubList()
                    let fakeListItem = ListItemFactory.stubListItem(
                        name: fakeItemName,
                        category: fakeCategory)
                    context("localStorageService does not throw error") {
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.saveListItemStubReturn = nil
                        }
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.addListItem(fakeListItem, toList: fakeList) { actualError in
                                    // it calls the local storage service's saveListItem method with the right list item id
                                    expect(fakeLocalStorageService.saveListItemCapturedListItemParam) == fakeListItem
                                    
                                    // it calls the local storage service's saveListItem method with the right list id
                                    expect(fakeLocalStorageService.saveListItemCapturedListIdParam) == fakeList.uuid
                                    
                                    // it propagates the right error through
                                    expect(actualError).to(beNil())
                                    
                                    done()
                                }
                            }
                        }
                    }
                    
                    context("localStorageService throws error") {
                        beforeEach {
                            subject = ListManagementService(
                                storageContext: .local,
                                listRealmService: fakeListRealmService)
                            subject.localStorageService = fakeLocalStorageService
                            fakeLocalStorageService.saveListItemStubReturn = FakeError.fakeError
                        }
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.addListItem(fakeListItem, toList: fakeList) { actualError in
                                    // it calls the local storage service's saveListItem method with the right list item id
                                    expect(fakeLocalStorageService.saveListItemCapturedListItemParam) == fakeListItem
                                    
                                    // it calls the local storage service's saveListItem method with the right list id
                                    expect(fakeLocalStorageService.saveListItemCapturedListIdParam) == fakeList.uuid
                                    
                                    // it propagates the right error through
                                    expect(actualError).toNot(beNil())
                                    
                                    done()
                                }
                            }
                        }
                    }
                }
                
                context("storage context remote") {
                    let fakeItemName = "fakeItemName"
                    let fakeCategory = CategoryFactory.stubCategory()
                    let fakeList = ListFactory.stubList()
                    let fakeListItem = ListItemFactory.stubListItem(
                        name: fakeItemName,
                        category: fakeCategory)
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        fakeListRealmService.addListItemStubReturn = FakeError.fakeError
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.addListItem(fakeListItem, toList: fakeList) { actualError in
                                // it calls the ListRealmService's addListItem method with the right list item
                                expect(fakeListRealmService.addListItemCapturedListItemParam) == fakeListItem
                                
                                // it calls the ListRealmService's addListItem method with the right list
                                expect(fakeListRealmService.addListItemCapturedListParam) == fakeList
                                
                                // it propagates the right error through
                                expect(actualError?.toString) == fakeListRealmService.addListItemStubReturn?.toString
                                
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("updateListItem") {
                context("storage context local") {
                    let fakeListItem = ListItemFactory.stubListItem()
                    let fakeList = ListFactory.stubList(items: [fakeListItem])
                    
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .local,
                            listRealmService: fakeListRealmService)
                        subject.localStorageService = fakeLocalStorageService
                        fakeLocalStorageService.saveListItemStubReturn = FakeError.fakeError
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.updateListItem(fakeListItem, onList: fakeList) { actualError in
                                // it calls the local storage service's saveListItem method with the right list item id
                                expect(fakeLocalStorageService.saveListItemCapturedListItemParam) == fakeListItem
                                
                                // it calls the local storage service's saveListItem method with the right list id
                                expect(fakeLocalStorageService.saveListItemCapturedListIdParam) == fakeList.uuid
                                
                                // it propagates the right error through
                                expect(actualError?.toString) == fakeLocalStorageService.saveListItemStubReturn?.toString
                                
                                done()
                            }
                        }
                    }
                }
                
                context("storage context remote") {
                    let fakeListItem = ListItemFactory.stubListItem()
                    let fakeList = ListFactory.stubList(items: [fakeListItem])
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        fakeListRealmService.updateListItemStubReturn = FakeError.fakeError
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.updateListItem(fakeListItem, onList: fakeList) { actualError in
                                // it calls the ListRealmService's updateListItem method with the right list item
                                expect(fakeListRealmService.updateListItemCapturedListItemParam) == fakeListItem
                                
                                // it calls the ListRealmService's updateListItem method with the right list
                                expect(fakeListRealmService.updateListItemCapturedListParam) == fakeList
                                
                                // it propagates the right error through
                                expect(actualError?.toString) == fakeListRealmService.updateListItemStubReturn?.toString
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("removeListItem") {
                context("storage context local") {
                    let fakeListItem = ListItemFactory.stubListItem()
                    let fakeList = ListFactory.stubList(items: [fakeListItem])
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .local,
                            listRealmService: fakeListRealmService)
                        subject.localStorageService = fakeLocalStorageService
                        fakeLocalStorageService.removeListItemStubReturn = FakeError.fakeError
                    }
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.removeListItem(fakeListItem, fromList: fakeList) { actualError in
                                // it calls the local storage service's removeListItem method with the right list item id
                                expect(fakeLocalStorageService.removeListItemCapturedListItemIdParam) == fakeListItem.uuid
                                
                                // it calls the local storage service's removeListItem method with the right list id
                                expect(fakeLocalStorageService.removeListItemCapturedListIdParam) == fakeList.uuid
                                
                                // it propagates the right error through
                                expect(actualError?.toString) == fakeLocalStorageService.removeListItemStubReturn?.toString
                                
                                done()
                            }
                        }
                    }
                }

                context("storage context remote") {
                    let fakeListItem = ListItemFactory.stubListItem()
                    let fakeList = ListFactory.stubList(items: [fakeListItem])
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        fakeListRealmService.removeListItemStubReturn = FakeError.fakeError
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.removeListItem(fakeListItem, fromList: fakeList) { actualError in
                                // it calls the ListRealmService's removeListItem method with the right list item
                                expect(fakeListRealmService.removeListItemCapturedListItemParam) == fakeListItem
                                
                                // it calls the ListRealmService's removeListItem method with the right list
                                expect(fakeListRealmService.removeListItemCapturedListParam) == fakeList
                                
                                // it propagates the right error through
                                expect(actualError?.toString) == fakeListRealmService.removeListItemStubReturn?.toString
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("moveListItemToNewList") {
                context("storage context local") {
                    let fakeListItem = ListItemFactory.stubListItem()
                    let fakeSrcList = ListFactory.stubList(uuid: "1")
                    let fakeDestList = ListFactory.stubList(uuid: "2")
                    
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .local,
                            listRealmService: fakeListRealmService)
                        subject.localStorageService = fakeLocalStorageService
                        fakeLocalStorageService.moveListItemToNewListStubReturn = FakeError.fakeError
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.moveListItemToNewList(fakeListItem, fromListWithId: fakeSrcList.uuid!, toListWithData: fakeDestList.uuid!) { actualError in
                                // it calls the LocalListStorageService's moveListItemToNewList method with the right list item id
                                expect(fakeLocalStorageService.moveListItemToNewListCapturedListItemParam) == fakeListItem
                                
                                // it calls the LocalListStorageService's moveListItemToNewList method with the right src list id
                                expect(fakeLocalStorageService.moveListItemToNewListCapturedSrcListId) == fakeSrcList.uuid
                                
                                // it calls the LocalListStorageService's moveListItemToNewList method with the right dest list id
                                expect(fakeLocalStorageService.moveListItemToNewListCapturedDestListId) == fakeDestList.uuid
                                
                                // it propagates the right error
                                expect(actualError?.toString) == fakeLocalStorageService.moveListItemToNewListStubReturn?.toString

                                done()
                            }
                        }
                    }
                }
                
                context("storage context remote") {
                    let fakeListItem = ListItemFactory.stubListItem()
                    let fakeSrcList = ListFactory.stubList(uuid: "1")
                    let fakeDestList = ListFactory.stubList(uuid: "2")
                    
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        fakeListRealmService.getListsStubReturn = [fakeSrcList, fakeDestList]
                        fakeListRealmService.moveListItemToNewListStubReturn = FakeError.fakeError
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.moveListItemToNewList(fakeListItem, fromListWithId: fakeSrcList.uuid!, toListWithData: fakeDestList.uuid!) { actualError in
                                
                                // it calls the ListRealmService's moveListItemToNewList with the right listItem param
                                expect(fakeListRealmService.moveListItemToNewListCapturedListItemParam) == fakeListItem
                                
                                // it calls the ListRealmService's moveListItemToNewList with the right srcListId param
                                expect(fakeListRealmService.moveListItemToNewListCapturedSrcListIdParam) == fakeSrcList.uuid
                                
                                // it calls the ListRealmService's moveListItemToNewList with the right destListId param
                                expect(fakeListRealmService.moveListItemToNewListCapturedDestListIdParam) == fakeDestList.uuid
                                
                                // it does not propagate an error through
                                expect(actualError?.toString) == fakeListRealmService.moveListItemToNewListStubReturn?.toString

                                done()
                            }
                        }
                    }
                }
            }
            
            describe("updateCategoryOnAllItems") {
                context("storage context local") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .local,
                            listRealmService: fakeListRealmService)
                        subject.localStorageService = fakeLocalStorageService
                        
                        subject.updateCategoryOnAllItems(id: fakeCategory.uuid!, to: fakeCategory)
                    }
                    
                    it("calls the LocalListStorageService's updateCategoryOnAllItems with the right category id param") {
                        let actual = fakeLocalStorageService.updateCategoryOnAllItemsCapturedCategoryIdParam
                        let expected = fakeCategory.uuid
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the LocalListStorageService's updateCategoryOnAllItems with the right new category param") {
                        let actual = fakeLocalStorageService.updateCategoryOnAllItemsCapturedNewCategoryParam
                        let expected = fakeCategory
                        
                        expect(actual) == expected
                    }
                }
                
                context("storage context remote") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        
                        subject.updateCategoryOnAllItems(id: fakeCategory.uuid!, to: fakeCategory)
                    }
                    
                    it("calls the ListRealmService's updateCategoryOnAllItems with the right category id param") {
                        let actual = fakeListRealmService.updateCategoryOnAllItemsCapturedCategoryIdParam
                        let expected = fakeCategory.uuid
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the ListRealmService's updateCategoryOnAllItems with the right new category param") {
                        let actual = fakeListRealmService.updateCategoryOnAllItemsCapturedNewCategoryParam
                        let expected = fakeCategory
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("removeCategoryFromAllItems") {
                context("storage context local") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .local,
                            listRealmService: fakeListRealmService)
                        subject.localStorageService = fakeLocalStorageService
                        
                        subject.removeCategoryFromAllItems(id: fakeCategory.uuid!)
                    }
                    
                    it("calls the LocalListStorageService's updateCategoryOnAllItems with the right category id param") {
                        let actual = fakeLocalStorageService.updateCategoryOnAllItemsCapturedCategoryIdParam
                        let expected = fakeCategory.uuid
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the LocalListStorageService's updateCategoryOnAllItems with the right new category param") {
                        let actual = fakeLocalStorageService.updateCategoryOnAllItemsCapturedNewCategoryParam
                        
                        expect(actual).to(beNil())
                    }
                }
                
                context("storage context remote") {
                    let fakeCategory = CategoryFactory.stubCategory()
                    beforeEach {
                        subject = ListManagementService(
                            storageContext: .remote,
                            listRealmService: fakeListRealmService)
                        
                        subject.removeCategoryFromAllItems(id: fakeCategory.uuid!)
                    }
                    
                    it("calls the ListRealmService's removeCategoryFromAllItems with the right category id param") {
                        let actual = fakeListRealmService.removeCategoryFromAllItemsCapturedCategoryIdParam
                        let expected = fakeCategory.uuid
                        
                        expect(actual) == expected
                    }
                }
            }
            
            // this isn't testing multiple items
            describe("addRecentItems(_:toList:)") {
                var fakeRecentItems: [(name: String, category: listMaven.Category?)]!
                var fakeList: List!
                
                context("storage context local") {
                    beforeEach {
                        let fakeRecentItem1 = (name: "fakeName", category: CategoryFactory.stubCategory())
                        fakeRecentItems = [fakeRecentItem1]
                        fakeList = ListFactory.stubList()
                        
                        subject = ListManagementService(
                            storageContext: .local,
                            listRealmService: fakeListRealmService)
                        subject.localStorageService = fakeLocalStorageService
                        
                        subject.addRecentItems(fakeRecentItems, toList: fakeList)
                    }
                    
                    describe("LocalStorageService's saveListItem captured ListItem's properties") {
                        it("has the right name") {
                            let actual = fakeLocalStorageService.saveListItemCapturedListItemParam?.name
                            let expected = fakeRecentItems[0].name
                            
                            expect(actual) == expected
                        }
                        
                        it("has the right category") {
                            let actual = fakeLocalStorageService.saveListItemCapturedListItemParam?.categoryV2
                            let expected = fakeRecentItems[0].category
                            
                            expect(actual) == expected
                        }
                    }
                    
                    it("calls the LocalStorageService's saveListItem with the right list id") {
                        let actual = fakeLocalStorageService.saveListItemCapturedListIdParam
                        let expected = fakeList.uuid
                        
                        expect(actual) == expected
                    }
                }
            }
        }
    }
}
