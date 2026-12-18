import Quick
import Nimble

@testable import listMaven

class AddedItemDataManagementServiceSpec: QuickSpec {
    override func spec() {
        var subject: AddedItemDataManagementService!
        var fakeAddedItemDataRealmService: FakeAddedItemDataRealmService!
        var fakeLocalAddedItemDataStorageService: FakeLocalAddedItemDataStorageService!
        var fakeRecentItemDataService: FakeRecentItemDataService!
        var fakeMavenUtils: FakeMavenUtils!
        
        beforeEach {
            fakeAddedItemDataRealmService = FakeAddedItemDataRealmService()
            fakeLocalAddedItemDataStorageService = FakeLocalAddedItemDataStorageService()
            fakeRecentItemDataService = FakeRecentItemDataService()
            fakeMavenUtils = FakeMavenUtils()
        }
        
        describe("Init") {
            context("storage context local") {
                beforeEach {
                    subject = AddedItemDataManagementService(
                        storageContext: .local,
                        realmService: fakeAddedItemDataRealmService)
                }
                
                it("assigns the right context to the storageContext property") {
                    let actual = subject.storageContext
                    let expected = StorageContext.local
                    
                    expect(actual) == expected
                }
                
                it("does not assign the realmService property") {
                    let actual = subject.realmService
                    
                    expect(actual).to(beNil())
                }
                
                it("does not assign the subject to the AddedItemDataRealmService's delegate") {
                    let actual = fakeAddedItemDataRealmService.delegate
                    
                    expect(actual).to(beNil())
                }
            }
            
            context("storage context remote") {
                beforeEach {
                    subject = AddedItemDataManagementService(
                        storageContext: .remote,
                        realmService: fakeAddedItemDataRealmService)
                }
                
                it("assigns the right context to the storageContext property") {
                    let actual = subject.storageContext
                    let expected = StorageContext.remote
                    
                    expect(actual) == expected
                }
                
                it("assigns the realmService property") {
                    let actual = subject.realmService
                    let expected = fakeAddedItemDataRealmService
                    
                    expect(actual) === expected
                }
                
                it("assigns the subject to the AddedItemDataRealmService's delegate") {
                    let actual = fakeAddedItemDataRealmService.delegate
                    let expected = subject
                    
                    expect(actual) === expected
                }
            }
        }
        
        describe("Public Properties") {
            describe("recentItemCount") {
                var returnedValue: Int!
                
                beforeEach {
                    fakeLocalAddedItemDataStorageService.getAddedItemDataStubReturn = AddedItemDataFactory.stubAddedItemDataArray()
                    fakeRecentItemDataService.getRecentItemCountStubReturn = 778
                    subject = AddedItemDataManagementService(
                        storageContext: .local,
                        localStorageService: fakeLocalAddedItemDataStorageService)
                    subject.recentItemDataService = fakeRecentItemDataService
                    
                    returnedValue = subject.recentItemCount
                }
                
                it("calls the recentItemDataService's getRecentItemCount method with the right addedItemData") {
                    let actual = fakeRecentItemDataService.getRecentItemCountCapturedAddedItemData
                    let expected = fakeLocalAddedItemDataStorageService.getAddedItemDataStubReturn
                    
                    expect(actual) == expected
                }
                
                it("returns the right value") {
                    let actual = returnedValue
                    let expected = fakeRecentItemDataService.getRecentItemCountStubReturn
                    
                    expect(actual) == expected
                }
            }
        }

        describe("Public methods") {
            describe("recordAddedItemData(_:completion:)") {
                context("storage context local") {
                    context("no existing added item data") {
                        let fakeListItem = ListItemFactory.stubListItem(
                            name: "engineering",
                            category: CategoryFactory.stubCategory(name: "engineering"),
                            quantity: 5)
                        beforeEach {
                            subject = AddedItemDataManagementService(
                                storageContext: .local,
                                localStorageService: fakeLocalAddedItemDataStorageService,
                                realmService: fakeAddedItemDataRealmService)
                            subject.mavenUtils = fakeMavenUtils
                            fakeMavenUtils.stubCurrentDate = Date()
                            _ = subject.recordAddedItemData(fakeListItem)
                        }

                        it("does the right stuff") {
                            let expectedAddedItemCategoryData = AddedItemData.CategoryData(
                                name: "engineering",
                                stem: "engin",
                                datesAdded: [fakeMavenUtils.stubCurrentDate!])
                            let expectedAddedItemQuantityData = AddedItemData.QuantityData(
                                quantity: fakeListItem.quantity,
                                datesAdded: [fakeMavenUtils.stubCurrentDate!])
                            let expectedAddedItemData = AddedItemData(
                                name: "engineering",
                                stem: "engin",
                                datesAdded: [fakeMavenUtils.stubCurrentDate!],
                                categoryData: [expectedAddedItemCategoryData],
                                quantityData: [expectedAddedItemQuantityData])

                            let actual = fakeLocalAddedItemDataStorageService.saveAddedItemDataCapturedAddedItemDataParam
                            let expected = [expectedAddedItemData]

                            expect(actual) == expected
                        }
                    }

                    context("existing added item data, no match for item") {

                    }

                    context("existing added item data, match for item") {

                    }
                }

                context("storage context remote") {
                    context("no existing added item data") {
                        let fakeListItem = ListItemFactory.stubListItem(
                            name: "engineering",
                            category: CategoryFactory.stubCategory(name: "engineering"),
                            quantity: 5)
                        beforeEach {
                            subject = AddedItemDataManagementService(
                                storageContext: .remote,
                                realmService: fakeAddedItemDataRealmService)
                            subject.localStorageService = fakeLocalAddedItemDataStorageService
                            subject.mavenUtils = fakeMavenUtils
                            fakeMavenUtils.stubCurrentDate = Date()
                            _ = subject.recordAddedItemData(fakeListItem)
                        }
                        
                        it("calls the realmService's saveAddedItemData method with the right addedItemData") {
                            let expectedAddedItemCategoryData = AddedItemData.CategoryData(
                                name: "engineering",
                                stem: "engin",
                                datesAdded: [fakeMavenUtils.stubCurrentDate!])
                            let expectedAddedItemQuantityData = AddedItemData.QuantityData(
                                quantity: fakeListItem.quantity,
                                datesAdded: [fakeMavenUtils.stubCurrentDate!])
                            let expectedAddedItemData = AddedItemData(
                                name: "engineering",
                                stem: "engin",
                                datesAdded: [fakeMavenUtils.stubCurrentDate!],
                                categoryData: [expectedAddedItemCategoryData],
                                quantityData: [expectedAddedItemQuantityData])

                            let actual = fakeAddedItemDataRealmService.saveAddedItemDataCapturedAddedItemDataParam
                            let expected = expectedAddedItemData

                            expect(actual) == expected
                        }
                    }
                }
            }
            
            describe("removeAddedItemData(name:)") {
                context("storage context local") {
                    let fakeName = "fakeName"
                    var actualResponse: Error?
                    beforeEach {
                        subject = AddedItemDataManagementService(
                            storageContext: .local,
                            realmService: fakeAddedItemDataRealmService)
                        subject.localStorageService = fakeLocalAddedItemDataStorageService
                        fakeLocalAddedItemDataStorageService.removeAddedItemDataStubReturn = FakeError.fakeError
                        actualResponse = subject.removeAddedItemData(name: fakeName)
                    }
                    
                    it("calls the local storage service's removeAddedItemData with the right name") {
                        let actual = fakeLocalAddedItemDataStorageService.removeAddedItemDataCapturedNameParam
                        let expected = "fakeName"
                        
                        expect(actual) == expected
                    }
                    
                    it("returns the right error") {
                        let actual = actualResponse?.toString
                        let expected = fakeLocalAddedItemDataStorageService.removeAddedItemDataStubReturn?.toString
                        
                        expect(actual) == expected
                    }
                }
                
                context("storage context remote") {
                    let fakeName = "fakeName"
                    var actualResponse: Error?
                    beforeEach {
                        subject = AddedItemDataManagementService(
                            storageContext: .remote,
                            realmService: fakeAddedItemDataRealmService)
                        fakeAddedItemDataRealmService.removeAddedItemDataStubReturn = FakeError.fakeError
                        actualResponse = subject.removeAddedItemData(name: fakeName)
                    }
                    
                    it("calls the AddedItemDataRealmService's removeAddedItemData with the right name") {
                        let actual = fakeAddedItemDataRealmService.removeAddedItemDataCapturedNameParam
                        let expected = "fakeName"
                        
                        expect(actual) == expected
                    }
                    
                    it("returns the right error") {
                        let actual = actualResponse?.toString
                        let expected = fakeAddedItemDataRealmService.removeAddedItemDataStubReturn?.toString
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("removeAllAddedItemData()") {
                context("storage context local") {
                    var actualResponse: Error?
                    beforeEach {
                        subject = AddedItemDataManagementService(
                            storageContext: .local,
                            realmService: fakeAddedItemDataRealmService)
                        subject.localStorageService = fakeLocalAddedItemDataStorageService
                        fakeLocalAddedItemDataStorageService.removeAllAddedItemDataStubReturn = FakeError.fakeError
                        actualResponse = subject.removeAllAddedItemData()
                    }
                    
                    it("calls the local storage service's removeAllAddedItemData") {
                        let actual = fakeLocalAddedItemDataStorageService.removeAllAddedItemDataCalled
                        
                        expect(actual).to(beTrue())
                    }
                    
                    it("returns the right error") {
                        let actual = actualResponse?.toString
                        let expected = fakeLocalAddedItemDataStorageService.removeAllAddedItemDataStubReturn?.toString
                        
                        expect(actual) == expected
                    }
                }
                
                context("storage context remote") {
                    var actualResponse: Error?
                    beforeEach {
                        subject = AddedItemDataManagementService(
                            storageContext: .remote,
                            realmService: fakeAddedItemDataRealmService)
                        fakeAddedItemDataRealmService.removeAllAddedItemDataStubReturn = FakeError.fakeError
                        actualResponse = subject.removeAllAddedItemData()
                    }
                    
                    it("calls the AddedItemDataRealmService's removeAllAddedItemData") {
                        let actual = fakeAddedItemDataRealmService.removeAllAddedItemDataCalled
                        
                        expect(actual).to(beTrue())
                    }
                    
                    it("returns the right error") {
                        let actual = actualResponse?.toString
                        let expected = fakeAddedItemDataRealmService.removeAllAddedItemDataStubReturn?.toString
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("getRecentItems(query:)") {
                var returnedValue: [RecentItemData]!
                let fakeQuery = "fakeQuery"
                
                beforeEach {
                    fakeLocalAddedItemDataStorageService.getAddedItemDataStubReturn = AddedItemDataFactory.stubAddedItemDataArray()
                    fakeRecentItemDataService.getRecentItemsStubReturn = RecentItemDataFactory.stubArray()
                    subject = AddedItemDataManagementService(
                        storageContext: .local,
                        localStorageService: fakeLocalAddedItemDataStorageService)
                    subject.recentItemDataService = fakeRecentItemDataService
                    
                    returnedValue = subject.getRecentItems(query: fakeQuery)
                }
                
                it("calls the recentItemDataService's getRecentItems method with the right query string") {
                    let actual = fakeRecentItemDataService.getRecentItemsCapturedQueryParam
                    let expected = fakeQuery
                    
                    expect(actual) == expected
                }
                
                it("calls the recentItemDataService's getRecentItems method with the right addedItemData") {
                    let actual = fakeRecentItemDataService.getRecentItemsCapturedAddedItemData
                    let expected = fakeLocalAddedItemDataStorageService.getAddedItemDataStubReturn
                    
                    expect(actual) == expected
                }
                
                it("returns the right value") {
                    let actual = returnedValue
                    let expected = fakeRecentItemDataService.getRecentItemsStubReturn
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
