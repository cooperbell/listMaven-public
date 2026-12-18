import Quick
import Nimble

@testable import listMaven

class UserRealmServiceSpec: QuickSpec {
    override func spec() {
        var subject: UserRealmService!
        var fakeRealmService: FakeRealmService!
        var fakeDelegate: FakeUserRealmServiceDelegate!
        var fakeRealmApp: FakeAppRealmManager!
        
        beforeEach {
            fakeRealmService = FakeRealmService()
            fakeDelegate = FakeUserRealmServiceDelegate()
            fakeRealmApp = FakeAppRealmManager()
            fakeRealmApp.stubCurrentUserId = "1234"
            RealmAppManager.shared = fakeRealmApp
        }
        
        describe("Init") {
            beforeEach {
                beforeEach {
                    subject = UserRealmService(
                        delegate: fakeDelegate,
                        realmService: fakeRealmService)
                }
                
                it("calls the RealmService's observe method") {
                    let actual = fakeRealmService.observeCalled
                    
                    expect(actual).to(beTrue())
                }
                
                it("calls observe from the right object type") {
                    let actual = fakeRealmService.observeCapturedElement
                    let expected = User.self
                    
                    expect(actual).to(beAKindOf(expected))
                }
            }
        }
        
        describe("Properties") {
            describe("firstName") {
                let fakeFirstName = "fakeFirstName"
                beforeEach {
                    fakeRealmService.addMockUser(firstName: fakeFirstName)
                    subject = UserRealmService(
                        delegate: fakeDelegate,
                        realmService: fakeRealmService)
                }
                
                afterEach {
                    fakeRealmService.removeAllObjects()
                }
                
                it("returns the right string") {
                    let actual = subject.firstName
                    let expected = fakeFirstName
                    
                    expect(actual) == expected
                }
            }
            
            describe("email") {
                let fakeEmail = "fakeEmail"
                beforeEach {
                    fakeRealmService.addMockUser(username: fakeEmail)
                    subject = UserRealmService(
                        delegate: fakeDelegate,
                        realmService: fakeRealmService)
                }
                
                afterEach {
                    fakeRealmService.removeAllObjects()
                }
                
                it("returns the right string") {
                    let actual = subject.email
                    let expected = fakeEmail
                    
                    expect(actual) == expected
                }
            }
        }
        
        describe("Methods") {
            describe("saveAddedListId(_:)") {
                beforeEach {
                    fakeRealmService.addMockUser(listIds: [])
                    subject = UserRealmService(
                        delegate: fakeDelegate,
                        realmService: fakeRealmService)
                    
                    subject.saveAddedListId("fakeListId")
                }
                
                afterEach {
                    fakeRealmService.removeAllObjects()
                }
                
                it("calls the RealmService's update method") {
                    let actual = fakeRealmService.updateCalled
                    
                    expect(actual).to(beTrue())
                }
            }
            
            describe("removeListId(_:)") {
                let fakeListId = "fakeListId"
                beforeEach {
                    fakeRealmService.addMockUser(listIds: [fakeListId])
                    subject = UserRealmService(
                        delegate: fakeDelegate,
                        realmService: fakeRealmService)
                    
                    subject.removeListId(fakeListId)
                }
                
                afterEach {
                    fakeRealmService.removeAllObjects()
                }
                
                it("calls the RealmService's update method") {
                    let actual = fakeRealmService.updateCalled
                    
                    expect(actual).to(beTrue())
                }
            }
            
            describe("getListsOrder") {
                let fakeListOrder = ["as", "df"]
                beforeEach {
                    fakeRealmService.addMockUser(listOrder: fakeListOrder)
                    subject = UserRealmService(
                        delegate: fakeDelegate,
                        realmService: fakeRealmService)                    
                }
                
                afterEach {
                    fakeRealmService.removeAllObjects()
                }
                
                it("returns the right array") {
                    let actual = subject.getListsOrder()
                    let expected = fakeListOrder
                    
                    expect(actual) == expected
                }
            }
            
            describe("updateListOrder") {
                let fakeListOrder = ["as", "df"]
                beforeEach {
                    fakeRealmService.addMockUser(firstName: "fakeFirstName")
                    subject = UserRealmService(
                        delegate: fakeDelegate,
                        realmService: fakeRealmService)
                    
                    subject.updateListOrder(fakeListOrder)
                }
                
                afterEach {
                    fakeRealmService.removeAllObjects()
                }
                
                it("calls the RealmService's update method") {
                    let actual = fakeRealmService.updateCalled
                    
                    expect(actual).to(beTrue())
                }
            }
            
            describe("updateName") {
                let fakeNewFirstName = "fakeNewFirstName"
                var returnedError: Error?

                beforeEach {
                    fakeRealmService.addMockUser(firstName: "fakeFirstName")
                    subject = UserRealmService(
                        delegate: fakeDelegate,
                        realmService: fakeRealmService)
                    
                    fakeRealmService.updateStubReturn = FakeError.fakeError
                    
                    returnedError = subject.updateName(fakeNewFirstName)
                }
                
                afterEach {
                    fakeRealmService.removeAllObjects()
                }
                
                it("calls the RealmService's update method") {
                    let actual = fakeRealmService.updateCalled
                    
                    expect(actual).to(beTrue())
                }
                
                it("returns the right error") {
                    let actual = returnedError?.toString
                    let expected = fakeRealmService.updateStubReturn?.toString
                    
                    expect(actual) == expected
                }
            }
        }
    }
}

class FakeUserRealmServiceDelegate: UserRealmServiceDelegate {
    var listIdsUpdatedCapturedListIdsParam: [String]?

    func userRealmService(
        _ userRealmService: UserRealmServiceProtocol,
        listIdsUpdated listIds: [String]
    ) {
        listIdsUpdatedCapturedListIdsParam = listIds
    }

    var listOrderUpdatedCapturedListOrderParam: [String]?

    func userRealmService(
        _ userRealmService: UserRealmServiceProtocol,
        listOrderUpdated listOrder: [String]
    ) {
        listOrderUpdatedCapturedListOrderParam = listOrder
    }

    var firstNameUpdatedCapturedFistNameParam: String?

    func userRealmService(
        _ userRealmService: UserRealmServiceProtocol,
        firstNameUpdated firstName: String?
    ) {
        firstNameUpdatedCapturedFistNameParam = firstName
    }
}
