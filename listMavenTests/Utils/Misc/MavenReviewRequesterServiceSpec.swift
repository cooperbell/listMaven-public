import Quick
import Nimble

@testable import listMaven

class MavenReviewRequesterSpec: QuickSpec {
    override func spec() {
        var subject: MavenReviewRequesterService!
        var fakeUserDefaults: FakeMavenUserDefaults!
        var fakeNotifCenter: FakeMavenNotificationCenter!
        var fakeMavenUtils: FakeMavenUtils!
        var fakeAppSessionService: FakeAppSessionService!
        var fakeMavenStoreKitReviewController: FakeMavenStoreKitReviewController!
        
        beforeEach {
            fakeUserDefaults = FakeMavenUserDefaults()
            fakeNotifCenter = FakeMavenNotificationCenter()
            fakeMavenUtils = FakeMavenUtils()
            fakeAppSessionService = FakeAppSessionService()
            fakeMavenStoreKitReviewController = FakeMavenStoreKitReviewController()
        }
        
        describe("initialization methods") {
            describe("configure()") {
                beforeEach {
                    MavenReviewRequesterService.configure()
                }
                it("does not configure in DEBUG build config") {
                    let actual = MavenReviewRequesterService.sharedInstance
                    
                    expect(actual).to(beNil())
                }
            }
            
            describe("init") {
                beforeEach {
                    subject = MavenReviewRequesterService(
                        notificationCenter: fakeNotifCenter)
                }
                
                it("sends the right name param") {
                    let actual = fakeNotifCenter.addObserverCapturedNameParam[0]
                    let expected = MavenNotificationName.itemAdded
                    
                    expect(actual) == expected
                }
                
                it("sends the right object param") {
                    let actual = fakeNotifCenter.addObserverCapturedObjectParam[0]
                    
                    expect(actual).to(beNil())
                }
            }
            
            describe("callbacks") {
                describe("itemAdded(_:)") {
                    let fakeNotif = NotificationFactory.stub()
                    describe("recording the added item") {
                        context("user default for itemAddCount already exists") {
                            let fakeItemAddCount = 2
                            beforeEach {
                                fakeUserDefaults.getObjectStubReturnValueForKey.append((.itemAddCount, fakeItemAddCount))
                                subject = MavenReviewRequesterService(
                                    notificationCenter: fakeNotifCenter)
                                subject.userDefaults = fakeUserDefaults
                                subject.itemAdded(fakeNotif)
                            }
                            
                            it("calls the userDefaults' getObject method with the right key enum") {
                                let actual = fakeUserDefaults.getObjectCapturedWithKeyParam[0]
                                let expected = MavenUserDefaults.Key.itemAddCount
                                
                                expect(actual) == expected
                            }
                            
                            it("calls the userDefaults' setObject method with the right number") {
                                let actual = fakeUserDefaults.setObjectCapturedValueParam as! Int
                                let expected = fakeItemAddCount + 1
                                
                                expect(actual) == expected
                            }
                            
                            it("calls the userDefaults' setObject method with the right key enum") {
                                let actual = fakeUserDefaults.setObjectCapturedWithKeyParam
                                let expected = MavenUserDefaults.Key.itemAddCount
                                
                                expect(actual) == expected
                            }
                        }
                        context("user default for itemAddCount does not exist") {
                            beforeEach {
                                fakeUserDefaults.getObjectStubReturnValueForKey = [nil]
                                subject = MavenReviewRequesterService(
                                    notificationCenter: fakeNotifCenter)
                                subject.userDefaults = fakeUserDefaults
                                subject.itemAdded(fakeNotif)
                            }
                            
                            it("calls the userDefaults' getObject method with the right key enum") {
                                let actual = fakeUserDefaults.getObjectCapturedWithKeyParam[0]
                                let expected = MavenUserDefaults.Key.itemAddCount
                                
                                expect(actual) == expected
                            }
                            
                            it("calls the userDefaults' getObject method with the right key enum") {
                                let actual = fakeUserDefaults.getObjectCapturedWithKeyParam[0]
                                let expected = MavenUserDefaults.Key.itemAddCount
                                
                                expect(actual) == expected
                            }
                            
                            it("calls the userDefaults' setObject method with the right key enum") {
                                let actual = fakeUserDefaults.setObjectCapturedWithKeyParam
                                let expected = MavenUserDefaults.Key.itemAddCount
                                
                                expect(actual) == expected
                            }
                        }
                    }
                    
                    describe("checking for review requesting eligibility") {
                        context("happy path") {
                            beforeEach {
                                fakeUserDefaults.getObjectStubReturnValueForKey.append((.itemAddCount, 30))
                                fakeAppSessionService.stubTotalAppSessions = 30
                                fakeUserDefaults.getObjectStubReturnValueForKey.append((.dateOfLastReviewRequest, DateFactory.stubDistantPast))
                                fakeMavenUtils.stubCurrentDate = DateFactory.stubCurrentDate()
                                
                                subject = MavenReviewRequesterService(
                                    notificationCenter: fakeNotifCenter)
                                subject.userDefaults = fakeUserDefaults
                                subject.mavenUtils = fakeMavenUtils
                                subject.appSessionService = fakeAppSessionService
                                subject.storeKitReviewController = fakeMavenStoreKitReviewController
                                subject.itemAdded(fakeNotif)
                            }
                            
                            it("calls the storeKitReviewController's requestReview method") {
                                let actual = fakeMavenStoreKitReviewController.requestReviewCalled
                                
                                expect(actual).to(beTrue())
                            }
                            
                            it("calls the userDefaults' setObject with the right date") {
                                let actual = fakeUserDefaults.setObjectCapturedValueParam as? Date
                                let expected = fakeMavenUtils.stubCurrentDate
                                
                                expect(actual) == expected
                            }
                            
                            it("calls the userDefaults' setObject with the right key") {
                                let actual = fakeUserDefaults.setObjectCapturedWithKeyParam
                                let expected = MavenUserDefaults.Key.dateOfLastReviewRequest
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("unable to get object for .dateOfLastReviewRequest key") {
                            beforeEach {
                                fakeUserDefaults.getObjectStubReturnValueForKey.append((.itemAddCount, 30))
                                fakeAppSessionService.stubTotalAppSessions = 30
                                fakeMavenUtils.stubCurrentDate = DateFactory.stubCurrentDate()
                                
                                subject = MavenReviewRequesterService(
                                    notificationCenter: fakeNotifCenter)
                                subject.userDefaults = fakeUserDefaults
                                subject.mavenUtils = fakeMavenUtils
                                subject.appSessionService = fakeAppSessionService
                                subject.storeKitReviewController = fakeMavenStoreKitReviewController
                                subject.itemAdded(fakeNotif)
                            }

                            it("calls the storeKitReviewController's requestReview method") {
                                let actual = fakeMavenStoreKitReviewController.requestReviewCalled
                                
                                expect(actual).to(beTrue())
                            }
                            
                            it("calls the userDefaults' setObject with the right date") {
                                let actual = fakeUserDefaults.setObjectCapturedValueParam as? Date
                                let expected = fakeMavenUtils.stubCurrentDate
                                
                                expect(actual) == expected
                            }
                            
                            it("calls the userDefaults' setObject with the right key") {
                                let actual = fakeUserDefaults.setObjectCapturedWithKeyParam
                                let expected = MavenUserDefaults.Key.dateOfLastReviewRequest
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("appSessionCount not above threshold") {
                            beforeEach {
                                fakeUserDefaults.getObjectStubReturnValueForKey.append((.itemAddCount, 30))
                                fakeAppSessionService.stubTotalAppSessions = 5
                                
                                subject = MavenReviewRequesterService(
                                    notificationCenter: fakeNotifCenter)
                                subject.userDefaults = fakeUserDefaults
                                subject.appSessionService = fakeAppSessionService
                                subject.itemAdded(fakeNotif)
                            }
                            
                            it("does not call the storeKitReviewController's requestReview method") {
                                let actual = fakeMavenStoreKitReviewController.requestReviewCalled
                                
                                expect(actual).to(beFalse())
                            }
                        }
                        
                        context("itemAddCount not above threshold") {
                            beforeEach {
                                fakeUserDefaults.getObjectStubReturnValueForKey.append((.itemAddCount, 3))
                                fakeAppSessionService.stubTotalAppSessions = 20
                                
                                subject = MavenReviewRequesterService(
                                    notificationCenter: fakeNotifCenter)
                                subject.userDefaults = fakeUserDefaults
                                subject.appSessionService = fakeAppSessionService
                                subject.itemAdded(fakeNotif)
                            }
                            
                            it("does not call the storeKitReviewController's requestReview method") {
                                let actual = fakeMavenStoreKitReviewController.requestReviewCalled
                                
                                expect(actual).to(beFalse())
                            }
                        }
                        
                        context("date not longer than threshold") {
                            beforeEach {
                                fakeUserDefaults.getObjectStubReturnValueForKey.append((.itemAddCount, 30))
                                fakeAppSessionService.stubTotalAppSessions = 20
                                fakeUserDefaults.getObjectStubReturnValueForKey.append((.dateOfLastReviewRequest, DateFactory.stubCurrentDate()))
                                
                                subject = MavenReviewRequesterService(
                                    notificationCenter: fakeNotifCenter)
                                subject.userDefaults = fakeUserDefaults
                                subject.appSessionService = fakeAppSessionService
                                subject.itemAdded(fakeNotif)
                            }
                            
                            it("does not call the storeKitReviewController's requestReview method") {
                                let actual = fakeMavenStoreKitReviewController.requestReviewCalled
                                
                                expect(actual).to(beFalse())
                            }
                        }
                    }
                }
            }
        }
    }
}
