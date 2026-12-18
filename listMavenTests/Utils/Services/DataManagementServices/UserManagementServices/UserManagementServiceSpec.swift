import Quick
import Nimble

@testable import listMaven

class UserManagementServiceSpec: QuickSpec {
    override func spec() {
        var subject: UserManagementService!
        var fakeUserLocalStorageService: FakeUserLocalStorageService!
        var fakeUserRealmSerivce: FakeUserRealmService!
        var fakeMavenUserDefaults: FakeMavenUserDefaults!
        var fakeDelegate: FakeUserManagementServiceDelegate!
        
        beforeEach {
            fakeUserLocalStorageService = FakeUserLocalStorageService()
            fakeUserRealmSerivce = FakeUserRealmService()
            fakeMavenUserDefaults = FakeMavenUserDefaults()
            fakeDelegate = FakeUserManagementServiceDelegate()
        }
        
        describe("init") {
            context("storage context == local") {
                beforeEach {
                    subject = UserManagementService(
                        storageContext: .local,
                        userRealmService: fakeUserRealmSerivce,
                        delegate: fakeDelegate)
                }
                
                it("assigns the right value to the storageContext property") {
                    let actual = subject.storageContext
                    let expected = StorageContext.local
                    
                    expect(actual) == expected
                }
                
                it("assigns the delegate to the given delegate") {
                    let actual = subject.delegate
                    let expected = fakeDelegate
                    
                    expect(actual) === expected
                }
                
                it("assigns the localStorageService's delegate to the subject") {
                    let actual = subject.localStorageService.delegate
                    let expected = subject
                    
                    expect(actual) === expected
                }
                
                it("does not assign anything to the userRealmService property") {
                    let actual = subject.userRealmService
                    
                    expect(actual).to(beNil())
                }
            }
            
            context("storage context == remote") {
                beforeEach {
                    subject = UserManagementService(
                        storageContext: .remote,
                        userRealmService: fakeUserRealmSerivce,
                        delegate: fakeDelegate)
                }
                
                it("assigns the right value to the storageContext property") {
                    let actual = subject.storageContext
                    let expected = StorageContext.remote
                    
                    expect(actual) == expected
                }
                
                it("assigns the delegate to the given delegate") {
                    let actual = subject.delegate
                    let expected = fakeDelegate
                    
                    expect(actual) === expected
                }
                
                it("it assigns the userRealmService property the given userRealmService") {
                    let actual = subject.userRealmService
                    let expected = fakeUserRealmSerivce
                    
                    expect(actual) === expected
                }
            }
        }
        
        describe("Methods") {
            describe("saveAddedListId(_:)") {
                context("storage context local") {
                    let fakeListId = "fakeListId"
                    let fakeListOrder = ["as", "df"]

                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .local,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        subject.localStorageService = fakeUserLocalStorageService
                        fakeUserLocalStorageService.getListsOrderStubReturn = (fakeListOrder, nil)
                        subject.saveAddedListId(fakeListId)
                    }
                    
                    it("calls the UserLocalStorageService's updateListOrder with the right value") {
                        let actual = fakeUserLocalStorageService.updateListsOrderCapturedOrderParam
                        
                        var expectedOrder = fakeListOrder
                        expectedOrder.append(fakeListId)
                        let expected = expectedOrder
                        
                        expect(actual) == expected
                    }
                }
                
                context("storage context remote") {
                    let fakeListId = "fakeListId"
                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .remote,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        subject.saveAddedListId(fakeListId)
                    }
                    
                    it("calls the UserRealmService's saveAddedListId method with the right id") {
                        let actual = fakeUserRealmSerivce.saveAddedListIdCapturedListIdParam
                        let expected = fakeListId
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("removeListId(_:)") {
                context("storage context local") {
                    let fakeListId = "fakeListId"
                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .local,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        subject.removeListId(fakeListId)
                    }
                    
                    it("does not call the UserRealmService's removeListId method") {
                        let actual = fakeUserRealmSerivce.removeListIdCapturedListIdParam
                        
                        expect(actual).to(beNil())
                    }
                }
                
                context("storage context remote") {
                    let fakeListId = "fakeListId"
                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .remote,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        subject.removeListId(fakeListId)
                    }
                    
                    it("calls the UserRealmService's removeListId method with the right id") {
                        let actual = fakeUserRealmSerivce.removeListIdCapturedListIdParam
                        let expected = fakeListId
                        
                        expect(actual) == expected
                    }
                }
            }

            describe("getListsOrder()") {
                context("storage context local") {
                    var returnedValue: [String]!
                    
                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .local,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        subject.localStorageService = fakeUserLocalStorageService
                        fakeUserLocalStorageService.getListsOrderStubReturn = (["as", "df"], nil)
                        
                        returnedValue = subject.getListsOrder()
                    }
                    
                    it("calls the UserLocalStorageService's getListsOrder method") {
                        let actual = fakeUserLocalStorageService.getListsOrderCalled
                        
                        expect(actual).to(beTrue())
                    }
                    
                    it("returns the right value") {
                        let actual = returnedValue
                        let expected = fakeUserLocalStorageService.getListsOrderStubReturn?.listOrder
                        
                        expect(actual) == expected
                    }
                }
                
                context("storage context remote") {
                    var returnedValue: [String]!
                    
                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .remote,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        fakeUserRealmSerivce.getListsOrderStubReturn = ["as", "df"]
                        returnedValue = subject.getListsOrder()
                    }
                    
                    it("calls the userRealmService's getListsOrder method") {
                        let actual = fakeUserRealmSerivce.getListsOrderCalled
                        
                        expect(actual).to(beTrue())
                    }
                    
                    it("returns the right value") {
                        let actual = returnedValue
                        let expected = fakeUserRealmSerivce.getListsOrderStubReturn
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("updateListOrder(_:)") {
                context("storage context local") {
                    let fakeListOrder = ["as", "df"]
                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .local,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        subject.localStorageService = fakeUserLocalStorageService
                        
                        subject.updateListOrder(fakeListOrder)
                    }
                    
                    it("calls the UserLocalStorageService's updateListOrder with the right value") {
                        let actual = fakeUserLocalStorageService.updateListsOrderCapturedOrderParam
                        let expected = fakeListOrder
                        
                        expect(actual) == expected
                    }
                }
                
                context("storage context remote") {
                    let fakeListOrder = ["as", "df"]
                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .remote,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        subject.updateListOrder(fakeListOrder)
                    }
                    
                    it("calls the userRealmService's updateListOrder with the right value") {
                        let actual = fakeUserRealmSerivce.updateListOrderCapturedListOrderParam
                        let expected = fakeListOrder
                        
                        expect(actual) == expected
                    }
                }
            }
            
            // TODO: redo with getUserProfileData()
            describe("getUserProfileData()") {
                context("storage context local") {
                    let fakeUserName = "fakeUserName"
                    var returnedValue: (userName: String?, email: String?)?

                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .local,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)

                        fakeMavenUserDefaults.getObjectStubReturnValueForKey = [(.userName, fakeUserName)]
                        subject.mavenUserDefaults = fakeMavenUserDefaults

                        returnedValue = subject.getUserProfileData()
                    }

                    it("calls the mavenUserDefaults' getObject method with the right key case") {
                        let actual = fakeMavenUserDefaults.getObjectCapturedWithKeyParam[0]
                        let expected = MavenUserDefaults.Key.userName

                        expect(actual) == expected
                    }

                    it("returns the right value") {
                        let actual = returnedValue

                        expect(actual?.userName) == fakeUserName
                        expect(actual?.email).to(beNil())
                    }
                }
                
                context("storage context remote") {
                    let fakeUserName = "fakeUserName"
                    let fakeEmail = "fakeEmail"

                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .remote,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)

                        fakeUserRealmSerivce.firstName = fakeUserName
                        fakeUserRealmSerivce.email = fakeEmail
                    }

                    it("returns the right value") {
                        let actual = subject.getUserProfileData()
                        let expected = (userName: fakeUserName, email: fakeEmail)

                        expect(actual.userName) == expected.userName
                        expect(actual.email) == expected.email
                    }
                }
            }
            
            describe("updateUserName(_:)") {
                let fakeUserName = "fakeUserName"
                context("new name matches current name") {
                    var returnedValue: Error?
                    
                    beforeEach {
                        fakeMavenUserDefaults.getObjectStubReturnValueForKey = [(.userName, fakeUserName)]
                        subject = UserManagementService(
                            storageContext: .local,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        subject.mavenUserDefaults = fakeMavenUserDefaults
                        
                        returnedValue = subject.updateUserName(fakeUserName)
                    }
                    
                    it("does not call the mavenUserDefaults' setObject method") {
                        let actual = fakeMavenUserDefaults.setObjectCapturedValueParam
                        
                        expect(actual).to(beNil())
                    }
                    
                    it("returns the right error") {
                        let actual = returnedValue
                        
                        expect(actual).to(beNil())
                    }
                }
                
                context("storage context local") {
                    var returnedValue: Error?

                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .local,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        subject.mavenUserDefaults = fakeMavenUserDefaults
                        
                        returnedValue = subject.updateUserName(fakeUserName)
                    }
                    
                    it("calls the mavenUserDefaults' setObject method with the right value") {
                        let actual = fakeMavenUserDefaults.setObjectCapturedValueParam as? String
                        let expected = fakeUserName
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the mavenUserDefaults' setObject method with the right key") {
                        let actual = fakeMavenUserDefaults.setObjectCapturedWithKeyParam
                        let expected = MavenUserDefaults.Key.userName
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the delegate's firstNameUpdated method with the right name") {
                        let actual = fakeDelegate.firstNameUpdatedCapturedFirstName
                        let expected = fakeUserName
                        
                        expect(actual) == expected
                    }
                    
                    it("returns the right error") {
                        let actual = returnedValue
                        
                        expect(actual).to(beNil())
                    }
                }
                
                context("storage context remote") {
                    var returnedValue: Error?
                    beforeEach {
                        subject = UserManagementService(
                            storageContext: .remote,
                            userRealmService: fakeUserRealmSerivce,
                            delegate: fakeDelegate)
                        
                        subject.mavenUserDefaults = fakeMavenUserDefaults
                        fakeUserRealmSerivce.updateNameStubReturn = FakeError.fakeError

                        returnedValue = subject.updateUserName(fakeUserName)
                    }
                    
                    it("calls the userRealmService's updateName method with the right name") {
                        let actual = fakeUserRealmSerivce.updateNameCapturedNameParam
                        let expected = fakeUserName
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the mavenUserDefaults' setObject method with the right value") {
                        let actual = fakeMavenUserDefaults.setObjectCapturedValueParam as? String
                        let expected = fakeUserName
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the mavenUserDefaults' setObject method with the right key") {
                        let actual = fakeMavenUserDefaults.setObjectCapturedWithKeyParam
                        let expected = MavenUserDefaults.Key.userName
                        
                        expect(actual) == expected
                    }
                    
                    it("returns the right error") {
                        let actual = returnedValue
                        
                        expect(actual?.toString) == fakeUserRealmSerivce.updateNameStubReturn?.toString
                    }
                }
            }
        }
        
        // MARK: - UserLocalStorageServiceDelegate
        
        describe("UserLocalStorageServiceDelegate") {
            describe("userLocalStorageService(_:listOrderUpdated:)") {
                let fakeListOrder = ["as", "df"]
                beforeEach {
                    subject = UserManagementService(
                        storageContext: .remote,
                        userRealmService: fakeUserRealmSerivce,
                        delegate: fakeDelegate)
                                        
                    subject.userRealmService(fakeUserRealmSerivce, listOrderUpdated: fakeListOrder)
                }
                
                it("calls the delegate's listOrderUpdated method with the right listOrder") {
                    let actual = fakeDelegate.listOrderUpdatedCapturedListOrder
                    let expected = fakeListOrder
                    
                    expect(actual) == expected
                }
            }
        }
        
        // MARK: - UserRealmServiceDelegate

        describe("UserRealmServiceDelegate") {
            describe("userRealmService(_:listOrderUpdated:)") {
                let fakeListOrder = ["as", "df"]
                beforeEach {
                    subject = UserManagementService(
                        storageContext: .remote,
                        userRealmService: fakeUserRealmSerivce,
                        delegate: fakeDelegate)
                                        
                    subject.userRealmService(fakeUserRealmSerivce, listOrderUpdated: fakeListOrder)
                }
                
                it("calls the delegate's listOrderUpdated method with the right listOrder") {
                    let actual = fakeDelegate.listOrderUpdatedCapturedListOrder
                    let expected = fakeListOrder
                    
                    expect(actual) == expected
                }
            }
            
            describe("userRealmService(_:firstNameUpdated:)") {
                let fakeFirstName = "fakeFirstName"
                beforeEach {
                    subject = UserManagementService(
                        storageContext: .remote,
                        userRealmService: fakeUserRealmSerivce,
                        delegate: fakeDelegate)
                                        
                    subject.userRealmService(fakeUserRealmSerivce, firstNameUpdated: fakeFirstName)
                }
                
                it("calls the delegate's firstNameUpdated method with the right string") {
                    let actual = fakeDelegate.firstNameUpdatedCapturedFirstName
                    let expected = fakeFirstName
                    
                    expect(actual) == expected
                }
            }
        }
    }
}

class FakeUserManagementServiceDelegate: UserManagementServiceDelegate {
    
    var listOrderUpdatedCapturedListOrder: [String]?

    func userManagementService(
        _ userManagementService: UserManagementServiceProtocol,
        listOrderUpdated listOrder: [String]
    ) {
        listOrderUpdatedCapturedListOrder = listOrder
    }
    
    var firstNameUpdatedCapturedFirstName: String?
    
    func userManagementService(
        _ userManagementService: UserManagementServiceProtocol,
        firstNameUpdated firstName: String?
    ) {
        firstNameUpdatedCapturedFirstName = firstName
    }
}
