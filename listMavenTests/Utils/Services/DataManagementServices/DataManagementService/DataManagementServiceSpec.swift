import Quick
import Nimble

@testable import listMaven

class DataManagementServiceSpec: QuickSpec {
    override func spec() {
        var subject: DataManagementServiceProtocol!
        var fakeUserManagementService: FakeUserManagementService!
        var fakeListManagementService: FakeListManagementService!
        var fakeCategoryManagementService: FakeCategoryManagementService!
        var fakeAddedItemDataManagementService: FakeAddedItemDataManagementService!
        var fakeDelegate: FakeDataManagementServiceDelegate?
        
        beforeEach {
            fakeUserManagementService = FakeUserManagementService()
            fakeListManagementService = FakeListManagementService()
            fakeCategoryManagementService = FakeCategoryManagementService()
            fakeAddedItemDataManagementService = FakeAddedItemDataManagementService()
            fakeDelegate = FakeDataManagementServiceDelegate()
        }
        
//        describe("init") {
//
//        }
        
        // MARK: - User Operations
        
        describe("User Operations") {
            describe("getUserProfileData()") {
                var returnedValue: (userName: String?, email: String?)?

                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    fakeUserManagementService.getUserProfileDataStubReturn = (userName: "fakeUserName", email: "fakeEmail")
                    returnedValue = subject.getUserProfileData()
                }
                
                it("calls the UserManagementService's getUserProfileData() method") {
                    let actual = fakeUserManagementService.getUserProfileDataCalled
                    
                    expect(actual).to(beTrue())
                }
                
                it("returns the right value") {
                    let actual = returnedValue
                    let expected = fakeUserManagementService.getUserProfileDataStubReturn
                    
                    expect(actual?.userName) == expected?.userName
                    expect(actual?.email) == expected?.email
                }
            }
            
            describe("updateUserName(_:)") {
                let fakeUserName = "fakeUserName"
                var returnedError: Error?
                
                beforeEach {
                    fakeUserManagementService.updateUserNameStubReturn = FakeError.fakeError
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    returnedError = subject.updateUserName(fakeUserName)
                }
                
                it("calls the UserManagementService's updateUserName method with the right string") {
                    let actual = fakeUserManagementService.updateUserNameCapturedNameParam
                    let expected = fakeUserName
                    
                    expect(actual) == expected
                }
                
                it("returns the right error") {
                    let actual = returnedError?.toString
                    let expected = fakeUserManagementService.updateUserNameStubReturn?.toString
                    
                    expect(actual) == expected
                }
            }
        }
        
        // MARK: - List Operations
        
        describe("List Operations") {
            describe("getLists") {
                let fakeLists = [ListFactory.stubList(), ListFactory.stubList()]
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    fakeListManagementService.getListsStubCompletion = fakeLists
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.getLists { actualLists in
                            expect(fakeListManagementService.getListsCalled).to(beTrue())
                            expect(actualLists) == fakeLists

                            done()
                        }
                    }
                }
            }
            
            describe("addNewList(name:completion:)") {
                let fakeName = "fakeName"
                context("no error") {
                    beforeEach {
                        subject = DataManagementService(
                            storageContext: .local,
                            userManagementService: fakeUserManagementService,
                            listManagementService: fakeListManagementService,
                            categoryManagementService: fakeCategoryManagementService,
                            addedItemDataManagementService: fakeAddedItemDataManagementService)
                        fakeListManagementService.addNewListNameStubCompletion = (ListFactory.stubList(), nil)
                    }

                    it("does the right stuff") {
                        waitUntil { done in
                            subject.addNewList(name: fakeName) { actualList, actualError in
                                // it calls listManagementService's addNewList with the right name
                                expect(fakeListManagementService.addNewListNameCapturedNameParam) == fakeName
                                
                                // it calls the UserManagementService's saveListId method with the right id
                                expect(fakeUserManagementService.saveAddedListIdCapturedListIdParam) == fakeListManagementService.addNewListNameStubCompletion?.0?.uuid
                                
                                // it propagates the right list through the completion
                                expect(actualList) == fakeListManagementService.addNewListNameStubCompletion?.0
                                
                                // it propagates the right error through the completion
                                expect(actualError).to(beNil())
                                
                                done()
                            }
                        }
                    }
                }
                
                context("error") {
                    beforeEach {
                        subject = DataManagementService(
                            storageContext: .local,
                            userManagementService: fakeUserManagementService,
                            listManagementService: fakeListManagementService,
                            categoryManagementService: fakeCategoryManagementService,
                            addedItemDataManagementService: fakeAddedItemDataManagementService)
                        fakeListManagementService.addNewListNameStubCompletion = (nil, FakeError.fakeError)
                    }

                    it("does the right stuff") {
                        waitUntil { done in
                            subject.addNewList(name: fakeName) { actualList, actualError in
                                // it calls listManagementService's addNewList with the right name
                                expect(fakeListManagementService.addNewListNameCapturedNameParam) == fakeName
                                
                                // it does not call the UserManagementService's saveListId method
                                expect(fakeUserManagementService.saveAddedListIdCapturedListIdParam).to(beNil())
                                
                                // it does not propagate a list through the completion
                                expect(actualList).to(beNil())
                                
                                // it propagates the right error through the completion
                                expect(actualError?.toString) == fakeListManagementService.addNewListNameStubCompletion?.1?.toString
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("addNewList(_:completion:)") {
                let fakeList = ListFactory.stubList()
                context("happy path") {
                    beforeEach {
                        subject = DataManagementService(
                            storageContext: .local,
                            userManagementService: fakeUserManagementService,
                            listManagementService: fakeListManagementService,
                            categoryManagementService: fakeCategoryManagementService,
                            addedItemDataManagementService: fakeAddedItemDataManagementService)
                        fakeListManagementService.addNewListStubCompletion = (fakeList, nil)
                    }

                    it("does the right stuff") {
                        waitUntil { done in
                            subject.addNewList(fakeList) { actualList, actualError in
                                // it calls listManagementService's addNewList with the right list
                                expect(fakeListManagementService.addNewListCapturedListParam) == fakeList
                                
                                // it calls the UserManagementService's saveListId method with the right id
                                expect(fakeUserManagementService.saveAddedListIdCapturedListIdParam) == fakeListManagementService.addNewListStubCompletion?.0?.uuid
                                
                                // it propagates the right list through the completion
                                expect(actualList) == fakeListManagementService.addNewListStubCompletion?.0
                                
                                // it propagates the right error through the completion
                                expect(actualError).to(beNil())
                                
                                done()
                            }
                        }
                    }
                }

                context("error") {
                    beforeEach {
                        subject = DataManagementService(
                            storageContext: .local,
                            userManagementService: fakeUserManagementService,
                            listManagementService: fakeListManagementService,
                            categoryManagementService: fakeCategoryManagementService,
                            addedItemDataManagementService: fakeAddedItemDataManagementService)
                        fakeListManagementService.addNewListStubCompletion = (nil, FakeError.fakeError)
                    }

                    it("does the right stuff") {
                        waitUntil { done in
                            subject.addNewList(fakeList) { actualList, actualError in
                                // it calls listManagementService's addNewList with the right list
                                expect(fakeListManagementService.addNewListCapturedListParam) == fakeList
                                
                                // it does not call the UserManagementService's saveListId method
                                expect(fakeUserManagementService.saveAddedListIdCapturedListIdParam).to(beNil())
                                
                                // it propagates the right list through the completion
                                expect(actualList).to(beNil())
                                
                                // it propagates the right error through the completion
                                expect(actualError?.toString) == fakeListManagementService.addNewListStubCompletion?.1?.toString
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("generateNewList") {
                let fakeList = ListFactory.stubList()
                let fakeName = "fakeName"
                var response: List!
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    fakeListManagementService.generateNewListStubReturn = fakeList
                    response = subject.generateNewList(name: fakeName)
                }
                
                it("calls the listManagementService's generateNewList method with the right name") {
                    let actual = fakeListManagementService.generateNewListCapturedNameParam
                    let expected = fakeName
                    
                    expect(actual) == expected
                }
                
                it("returns the right list") {
                    let actual = response
                    let expected = fakeListManagementService.generateNewListStubReturn
                    
                    expect(actual) == expected
                }
            }
            
            describe("updateList") {
                let fakeList = ListFactory.stubList()
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    fakeListManagementService.updateListStubCompletion = FakeError.fakeError
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.updateList(fakeList) { actualError in
                            // it calls listManagementService's updateList with the right list
                            expect(fakeListManagementService.updateListCapturedListParam) == fakeList
                            
                            // it propagates the right error through the completion
                            expect(actualError?.toString) == fakeListManagementService.updateListStubCompletion?.toString
                            
                            done()
                        }
                    }
                }
            }
            
            describe("removeList") {
                let fakeList = ListFactory.stubList()
                context("happy path") {
                    beforeEach {
                        subject = DataManagementService(
                            storageContext: .local,
                            userManagementService: fakeUserManagementService,
                            listManagementService: fakeListManagementService,
                            categoryManagementService: fakeCategoryManagementService,
                            addedItemDataManagementService: fakeAddedItemDataManagementService)
                        fakeListManagementService.removeListStubCompletion = nil
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.removeList(fakeList) { actualError in
                                // it calls listManagementService's updateList with the right list
                                expect(fakeListManagementService.removeListCapturedListParam) == fakeList
                                
                                // it calls UserManagementService's removeListId with the right id
                                expect(fakeUserManagementService.removeListIdCapturedListIdParam) == fakeList.uuid
                                
                                // it propagates the right error through the completion
                                expect(actualError).to(beNil())
                                
                                done()
                            }
                        }
                    }
                }
                
                context("error") {
                    beforeEach {
                        subject = DataManagementService(
                            storageContext: .local,
                            userManagementService: fakeUserManagementService,
                            listManagementService: fakeListManagementService,
                            categoryManagementService: fakeCategoryManagementService,
                            addedItemDataManagementService: fakeAddedItemDataManagementService)
                        fakeListManagementService.removeListStubCompletion = FakeError.fakeError
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.removeList(fakeList) { actualError in
                                // it calls listManagementService's updateList with the right list
                                expect(fakeListManagementService.removeListCapturedListParam) == fakeList
                                
                                // it does not call UserManagementService's removeListId
                                expect(fakeUserManagementService.removeListIdCapturedListIdParam).to(beNil())
                                
                                // it propagates the right error through the completion
                                expect(actualError?.toString) == fakeListManagementService.removeListStubCompletion?.toString
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("getListOrder") {
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    fakeUserManagementService.getListsOrderStubReturn = ["1", "2"]
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.getListOrder { actualOrder in
                            // it calls the UserManagementService's getListOrder method
                            expect(fakeUserManagementService.getListsOrderCalled).to(beTrue())
                            
                            // it propagates the right data through the completion
                            expect(actualOrder) == fakeUserManagementService.getListsOrderStubReturn
                            
                            done()
                        }
                    }
                }
            }
            
            describe("updateListOrder") {
                let fakeListOrder = ["1", "2"]
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.updateListOrder(order: fakeListOrder) { actualError in
                            // it calls the userManagementService's updateListOrder with the right string arr
                            expect(fakeUserManagementService.updateListOrderCapturedListOrderParam) == fakeListOrder
                            
                            // it propagates the right error through the completion
                            expect(actualError).to(beNil())
                            
                            done()
                        }
                    }
                }
            }
        }
        
        // MARK: - List Item Operation Methods
        
        describe("addListItem") {
            
        }

        describe("updateListItem") {
            context("category exists") {
                let fakeListItem = ListItemFactory.stubListItem(category: CategoryFactory.stubCategory())
                let fakeList = ListFactory.stubList()
                
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    subject.delegate = fakeDelegate
                    fakeListManagementService.updateListItemStubCompletion = FakeError.fakeError
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.updateListItem(fakeListItem, onList: fakeList) { actualListItem, actualError in
                            // it calls the listManagementService's updateListItem with the right list item
                            expect(fakeListManagementService.updateListItemCapturedListItemParam) == fakeListItem
                            
                            // it calls the listManagementService's updateListItem with the right list
                            expect(fakeListManagementService.updateListItemCapturedOnListParam) == fakeList
                            
                            // it calls the categoryManagementService's addCategory with the right category
                            expect(fakeCategoryManagementService.addCategoryCapturedCategoryParam) == fakeListItem.categoryV2
                            
                            // it propagates the right error through the completion
                            expect(actualError?.toString) == fakeListManagementService.updateListItemStubCompletion?.toString
                            
                            done()
                        }
                    }
                }
            }
            
            context("category does not exist") {
                let fakeListItem = ListItemFactory.stubListItem(category: nil)
                let fakeList = ListFactory.stubList()
                
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    subject.delegate = fakeDelegate
                    fakeListManagementService.updateListItemStubCompletion = FakeError.fakeError
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.updateListItem(fakeListItem, onList: fakeList) { actualListItem, actualError in
                            // it calls the listManagementService's updateListItem with the right list item
                            expect(fakeListManagementService.updateListItemCapturedListItemParam) == fakeListItem
                            
                            // it calls the listManagementService's updateListItem with the right list
                            expect(fakeListManagementService.updateListItemCapturedOnListParam) == fakeList
                            
                            // it does not call the categoryManagementService's addCategory method
                            expect(fakeCategoryManagementService.addCategoryCapturedCategoryParam).to(beNil())
                            
                            // it propagates the right error through the completion
                            expect(actualError?.toString) == fakeListManagementService.updateListItemStubCompletion?.toString
                            
                            done()
                        }
                    }
                }
            }
        }

        describe("removeListItem") {
            let fakeListItem = ListItemFactory.stubListItem()
            let fakeList = ListFactory.stubList()
            
            beforeEach {
                subject = DataManagementService(
                    storageContext: .local,
                    userManagementService: fakeUserManagementService,
                    listManagementService: fakeListManagementService,
                    categoryManagementService: fakeCategoryManagementService,
                    addedItemDataManagementService: fakeAddedItemDataManagementService)
                fakeListManagementService.removeListItemStubCompletion = FakeError.fakeError
            }
            
            it("does the right stuff") {
                waitUntil { done in
                    subject.removeListItem(fakeListItem, fromList: fakeList) { actualError in
                        // it calls the listManagementService's removeListItem with the right list item
                        expect(fakeListManagementService.removeListItemCapturedListItem) == fakeListItem
                        
                        // it calls the listManagementService's removeListItem with the right list
                        expect(fakeListManagementService.removeListItemCapturedFromListParam) == fakeList
                        
                        // it propagates the right error through the completion
                        expect(actualError?.toString) == fakeListManagementService.removeListItemStubCompletion?.toString
                        
                        done()
                    }
                }
            }
        }
        
        describe("moveListItemToNewList") {
            let fakeListItem = ListItemFactory.stubListItem()
            let fakeSrcList = ListFactory.stubList(uuid: "1")
            let fakeDestList = ListFactory.stubList(uuid: "2")
            
            beforeEach {
                subject = DataManagementService(
                    storageContext: .local,
                    userManagementService: fakeUserManagementService,
                    listManagementService: fakeListManagementService,
                    categoryManagementService: fakeCategoryManagementService,
                    addedItemDataManagementService: fakeAddedItemDataManagementService)
                fakeListManagementService.moveListItemToNewListStubCompletion = FakeError.fakeError
            }
            
            it("does the right stuff") {
                waitUntil { done in
                    subject.moveListItemToNewList(fakeListItem, fromListWithId: fakeSrcList.uuid!, toListWithId: fakeDestList.uuid!) { actualError in
                        // it calls the listManagementService's moveListItemToNewList with the right list item
                        expect(fakeListManagementService.moveListItemToNewListCapturedListItemParam) == fakeListItem
                        
                        // it calls the listManagementService's moveListItemToNewList with the right src list
                        expect(fakeListManagementService.moveListItemToNewListCapturedFromListWithIdParam) == fakeSrcList.uuid!
                        
                        // it calls the listManagementService's moveListItemToNewList with the right dest list
                        expect(fakeListManagementService.moveListItemToNewListCapturedToListWithDataParam) == fakeDestList.uuid!
                        
                        // it propagates the right error through the completion
                        expect(actualError?.toString) == fakeListManagementService.moveListItemToNewListStubCompletion?.toString
                        
                        done()
                    }
                }
            }
        }
        
        // MARK: - Categories

        describe("getCategories") {
            context("localStorageService does not throw error") {
                let fakeCategory1 = CategoryFactory.stubCategory(name: "fakeCategoryName1")
                let fakeCategory2 = CategoryFactory.stubCategory(name: "fakeCategoryName2")
                let fakeCategories = [fakeCategory1, fakeCategory2]
                var returnedCategories: [listMaven.Category]?
                
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    
                    fakeCategoryManagementService.getCategoriesStubReturn = fakeCategories
                    
                    returnedCategories = subject.getCategories()
                }
                
                it("calls the CategoryManagementService's getCategories() method") {
                    let actual = fakeCategoryManagementService.getCategoriesCalled
                    
                    expect(actual).to(beTrue())
                }
                
                it("returns the right categories") {
                    let actual = returnedCategories
                    let expected = fakeCategories
                    
                    expect(actual) == expected
                }
            }
        }
        
        describe("addCategory(name:commonCategory:completion:)") {
            let fakeName = "fakeName"
            let fakeCommonCategory = CommonCategory.snacks
            let fakeCategory = CategoryFactory.stubCategory(name: fakeName)
            beforeEach {
                subject = DataManagementService(
                    storageContext: .local,
                    userManagementService: fakeUserManagementService,
                    listManagementService: fakeListManagementService,
                    categoryManagementService: fakeCategoryManagementService,
                    addedItemDataManagementService: fakeAddedItemDataManagementService)
                fakeCategoryManagementService.addCategoryByNameStubCompletion = (fakeCategory, FakeError.fakeError)
            }
            
            it("does the right stuff") {
                waitUntil { done in
                    subject.addCategory(name: fakeName, commonCategory: fakeCommonCategory) { actualCategory, actualError in
                        // it calls the categoryManagementService addCategory method with the right name
                        expect(fakeCategoryManagementService.addCategoryByNameCapturedNameParam) == fakeName
                        
                        // it calls the categoryManagementService addCategory method with the right CommonCategory
                        expect(fakeCategoryManagementService.addCategoryByNameCapturedCommonCategoryParam) == fakeCommonCategory
                        
                        expect(actualCategory) == fakeCategory
                        expect(actualError?.toString) == fakeCategoryManagementService.addCategoryByNameStubCompletion?.1?.toString
                        
                        done()
                    }
                }
            }
        }
        
        describe("addCategory(_:completion:)") {
            let fakeCategory = CategoryFactory.stubCategory()
            beforeEach {
                subject = DataManagementService(
                    storageContext: .local,
                    userManagementService: fakeUserManagementService,
                    listManagementService: fakeListManagementService,
                    categoryManagementService: fakeCategoryManagementService,
                    addedItemDataManagementService: fakeAddedItemDataManagementService)
                fakeCategoryManagementService.addCategoryStubCompletion = FakeError.fakeError
            }
            
            it("does the right stuff") {
                waitUntil { done in
                    subject.addCategory(fakeCategory) { actualError in
                        // it calls the categoryManagementService addCategory method with the category
                        expect(fakeCategoryManagementService.addCategoryCapturedCategoryParam) == fakeCategory
                        
                        // it propagates the right error through
                        expect(actualError?.toString) == fakeCategoryManagementService.addCategoryStubCompletion?.toString
                        
                        done()
                    }
                }
            }
        }
        
        describe("updateCategory(id:name:commonCategory:completion:)") {
            context("happy path") {
                let fakeCategory = CategoryFactory.stubCategory()
                let fakeNewName = "fakeNewCategoryName"
                let fakeCommonCategory = CommonCategory.snacks
                var updatedCategory = fakeCategory
                updatedCategory.name = fakeNewName
                
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    fakeCategoryManagementService.updateCategoryNameStubCompletion = (updatedCategory, nil)
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.updateCategory(id: fakeCategory.uuid!, name: fakeNewName, commonCategory: fakeCommonCategory) { actualError in
                            // it calls categoryManagementService.updateCategory with the right id
                            expect(fakeCategoryManagementService.updateCategoryNameCapturedIdParam) == fakeCategory.uuid
                            
                            // it calls categoryManagementService.updateCategory with the right new name
                            expect(fakeCategoryManagementService.updateCategoryNameCapturedNewName) == fakeNewName
                            
                            // it calls the categoryManagementService addCategory method with the right CommonCategory
                            expect(fakeCategoryManagementService.updateCategoryNameCapturedCommonCategoryParam) == fakeCommonCategory
                            
                            // it calls the listManagementService's updateCategoryOnAllItems with the right category id
                            expect(fakeListManagementService.updateCategoryOnAllItemsCapturedIdParam) == updatedCategory.uuid
                            
                            // it calls the listManagementService's updateCategoryOnAllItems with the right updated category
                            expect(fakeListManagementService.updateCategoryOnAllItemsCapturedNewCategoryParam) == updatedCategory
                            
                            // does not propagate an error through
                            expect(actualError).to(beNil())
                            
                            done()
                        }
                    }
                }
            }
        }
        
        describe("removeCategory") {
            context("localStorageService does not throw error") {
                let fakeCategory = CategoryFactory.stubCategory()
                var returnedError: Error?

                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    fakeCategoryManagementService.removeCategoryStubReturn = nil
                    
                    returnedError = subject.removeCategory(fakeCategory)
                }
                
                it("calls the CategoryManagementService's removeCategory() method with the right category id") {
                    let actual = fakeCategoryManagementService.removeCategoryCapturedIdParam
                    let expected = fakeCategory.uuid
                    
                    expect(actual) == expected
                }
                
                it("calls the listManagementService's removeCategoryOnAllItems with the right category id") {
                    let actual = fakeListManagementService.removeCategoryFromAllItemsCapturedIdParam
                    let expected = fakeCategory.uuid
                    
                    expect(actual) == expected
                }
                
                it("does not return an error") {
                    let actual = returnedError
                    
                    expect(actual).to(beNil())
                }
            }
        }
        
        // MARK: - Added Item Data
        
        describe("Added Item Data Operations") {
            describe("getItemNamesForRootSubstring(_:completion:)") {
                let fakeQuery = "fakeQuery"
                let fakeItemNames = ["as", "df"]
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    
                    fakeAddedItemDataManagementService.getItemNamesForRootSubstringStubCompletion = fakeItemNames
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.getItemNamesForRootSubstring(fakeQuery) { actualResponse in
                            
                            // it calls the AddedItemDataManagementService's getItemNamesForRootSubstring method with the right arg value
                            
                            expect(fakeAddedItemDataManagementService.getItemNamesForRootSubstringCapturedQueryParam) == fakeQuery
                            
                            // it propagates the right response through the completion
                            
                            expect(actualResponse) == fakeAddedItemDataManagementService.getItemNamesForRootSubstringStubCompletion
                            
                            done()
                        }
                    }
                }
            }
            
            describe("removeSuggestedItem(name:completion:)") {
                let fakeSuggestedItem = "fakeSuggestedItem"
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    
                    fakeAddedItemDataManagementService.removeAddedItemDataStubReturn = FakeError.fakeError
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.removeSuggestedItem(name: fakeSuggestedItem) { actualError in
                            
                            // it calls the AddedItemDataManagementService's removeAddedItemData with the right arg value
                            
                            expect(fakeAddedItemDataManagementService.removeAddedItemDataCapturedNameParam) == fakeSuggestedItem
                            
                            // it propagates the right error through
                            expect(actualError?.toString) == fakeAddedItemDataManagementService.removeAddedItemDataStubReturn?.toString
                            
                            done()
                        }
                    }
                }
            }
            
            describe("removeAllAddedItemData(completion:)") {
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    
                    fakeAddedItemDataManagementService.removeAllAddedItemDataStubReturn = FakeError.fakeError
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.removeAllAddedItemData { actualError in
                            
                            // it calls the AddedItemDataManagementService's removeAllAddedItemData method
                            
                            expect(fakeAddedItemDataManagementService.removeAllAddedItemDataCalled).to(beTrue())
                            
                            // it propagates the right error through
                            expect(actualError?.toString) == fakeAddedItemDataManagementService.removeAllAddedItemDataStubReturn?.toString
                            
                            done()
                        }
                    }
                }
            }
        }
        
        // MARK: - UserManagementServiceDelegate
        
        describe("UserManagementServiceDelegate") {
            describe("userManagementService(_:listOrderUpdated:)") {
                let fakeListOrder = ["as", "df"]
                beforeEach {
                    subject = DataManagementService(
                        storageContext: .local,
                        userManagementService: fakeUserManagementService,
                        listManagementService: fakeListManagementService,
                        categoryManagementService: fakeCategoryManagementService,
                        addedItemDataManagementService: fakeAddedItemDataManagementService)
                    
                    subject.delegate = fakeDelegate
                    
                    subject.userManagementService(fakeUserManagementService, listOrderUpdated: fakeListOrder)
                }
                
                it("calls the delegate's listOrderUpdated method with the right list order") {
                    let actual = fakeDelegate?.listOrderUpdatedCapturedListOrderParam
                    let expected = fakeListOrder
                    
                    expect(actual) == expected
                }
            }
            
            describe("userManagementService(_:firstNameUpdated:)") {
                context("first name non-nil") {
                    let fakeFirstName = "fakeFirstName"
                    beforeEach {
                        subject = DataManagementService(
                            storageContext: .local,
                            userManagementService: fakeUserManagementService,
                            listManagementService: fakeListManagementService,
                            categoryManagementService: fakeCategoryManagementService,
                            addedItemDataManagementService: fakeAddedItemDataManagementService)
                        
                        subject.delegate = fakeDelegate
                        
                        subject.userManagementService(fakeUserManagementService, firstNameUpdated: fakeFirstName)
                    }
                    
                    it("calls the delegate's firstNameUpdated method with the right string") {
                        let actual = fakeDelegate?.firstNameUpdatedCapturedFirstNameParam
                        let expected = fakeFirstName
                        
                        expect(actual) == expected
                    }
                }
                
                context("first name nil") {
                    beforeEach {
                        subject = DataManagementService(
                            storageContext: .local,
                            userManagementService: fakeUserManagementService,
                            listManagementService: fakeListManagementService,
                            categoryManagementService: fakeCategoryManagementService,
                            addedItemDataManagementService: fakeAddedItemDataManagementService)
                        
                        subject.delegate = fakeDelegate
                        
                        subject.userManagementService(fakeUserManagementService, firstNameUpdated: nil)
                    }
                    
                    it("calls the delegate's firstNameUpdated method with an empty string") {
                        let actual = fakeDelegate?.firstNameUpdatedCapturedFirstNameParam
                        
                        expect(actual).to(beEmpty())
                    }
                }
            }
        }
        
        // MARK: - ListManagementServiceDelegate

//        describe("ListManagementServiceDelegate") {
//            describe("listManagementService(_:listsUpdated:)") {
//                let fakeLists = ListFactory.stubListArray()
//                beforeEach {
//                    subject = DataManagementService(
//                        storageContext: .local,
//                        userManagementService: fakeUserManagementService,
//                        listManagementService: fakeListManagementService,
//                        categoryManagementService: fakeCategoryManagementService,
//                        addedItemDataManagementService: fakeAddedItemDataManagementService)
//
//                    subject.delegate = fakeDelegate
//
//                    subject.listManagementService(fakeListManagementService, listsUpdated: fakeLists)
//                }
//
//                it("") {
//
//                }
//            }
//
//            describe("listManagementService(_:listsUpdated:)") {
//
//            }
//        }
        
        // MARK: - CategoryManagementServiceDelegate
        
        describe("CategoryManagementServiceDelegate") {
            describe("categoryManagementService(_:categoriesUpdated:") {
                context("storage context local") {
                    let fakeCategories = CategoryFactory.stubCategoryArray()
                    beforeEach {
                        subject = DataManagementService(
                            storageContext: .local,
                            userManagementService: fakeUserManagementService,
                            listManagementService: fakeListManagementService,
                            categoryManagementService: fakeCategoryManagementService,
                            addedItemDataManagementService: fakeAddedItemDataManagementService)

                        subject.delegate = fakeDelegate
                        subject.categoryManagementService(FakeCategoryManagementService(), categoriesUpdated: fakeCategories)
                    }

                    it("calls the delegate's categoriesUpdated method with the right categories") {
                        let actual = fakeDelegate?.categoriesUpdatedCapturedCategoriesParam
                        let expected = fakeCategories
                        
                        expect(actual) == expected
                    }
                }
            }
        }
    }
}

class FakeDataManagementServiceDelegate: DataManagementServiceDelegate {
    func dataManagementService(
        _ dataManagementServiceProtocol: listMaven.DataManagementServiceProtocol,
        quantityTypesUpdated: [listMaven.QuantityType]
    ) {}
    
    var allListsUpdatedCapturedListsParam: [List]?
    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        allListsUpdated lists: [List]
    ) {
        allListsUpdatedCapturedListsParam = lists
    }
    
    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        listUpdated list: List
    ) {
        return
    }
    
    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        listRemovedWithId id: String
    ) { }

    var listOrderUpdatedCapturedListOrderParam: [String]?

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        listOrderUpdated listOrder: [String]
    ) {
        listOrderUpdatedCapturedListOrderParam = listOrder
    }
    
    var categoriesUpdatedCapturedCategoriesParam: [listMaven.Category]?
    
    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        categoriesUpdated categories: [listMaven.Category]
    ) {
        categoriesUpdatedCapturedCategoriesParam = categories
    }
    
    var firstNameUpdatedCapturedFirstNameParam: String?

    func dataManagementService(
        _ dataManagementServiceProtocol: DataManagementServiceProtocol,
        firstNameUpdated firstName: String
    ) {
        firstNameUpdatedCapturedFirstNameParam = firstName
    }
}
