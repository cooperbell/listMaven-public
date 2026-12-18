import Quick
import Nimble

@testable import listMaven

class DynamicLinkServiceSpec: QuickSpec {
    override func spec() {
        var subject: DynamicLinkService!
        var fakeNotificationCenter: FakeMavenNotificationCenter!
        var fakeSendListService: FakeMavenSendListService!
        var fakeNetworkManager: FakeMavenNetworkManager!
        
        beforeEach {
            fakeNotificationCenter = FakeMavenNotificationCenter()
            fakeSendListService = FakeMavenSendListService()
            fakeNetworkManager = FakeMavenNetworkManager()
            
            subject = DynamicLinkService()
            subject.notificationCenter = fakeNotificationCenter
            subject.sendListService = fakeSendListService
            subject.networkManager = fakeNetworkManager
        }
        
        describe("Public Methods") {
            describe("getLinkForContext") {
                context("happy path") {
                    describe("DyanmicLinkContext") {
                        context("sendList") {
                            context("happy path") {
                                let fakeList = ListFactory.stubList()
                                beforeEach {
                                    fakeNetworkManager.stubIsNetworkConnected = true
                                    fakeSendListService.getLinkForListStubCompletion = (URLFactory.stubURL(), nil)
                                }
                                
                                it("does the right stuff") {
                                    waitUntil { done in
                                        subject.getLinkForContext(.sendList, object: fakeList) { actualURL, actualError in
                                            
                                            // it calls the MavenSendListSerivce's getLinkForList method with the right list
                                            expect(fakeSendListService.getLinkForListCapturedListParam) == fakeList
                                            
                                            // it propagates back the right URL
                                            expect(actualURL) == fakeSendListService.getLinkForListStubCompletion?.0
                                            
                                            // it propagates back the right error
                                            expect(actualError?.toString).to(beNil())
                                            
                                            done()
                                        }
                                    }
                                }
                            }
                            
                            context("passed in object is not of type List") {
                                beforeEach {
                                    fakeNetworkManager.stubIsNetworkConnected = true
                                }
                                
                                it("does the right stuff") {
                                    waitUntil { done in
                                        subject.getLinkForContext(.sendList, object: 44) { actualURL, actualError in
                                            // it propagates back the right URL
                                            expect(actualURL).to(beNil())
                                            
                                            // it propagates back the right error
                                            expect(actualError?.toString) == DynamicLinkServiceError.invalidObject.toString
                                            
                                            done()
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                
                context("no network connection") {
                    beforeEach {
                        fakeNetworkManager.stubIsNetworkConnected = false
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.getLinkForContext(.sendList, object: nil) { actualURL, actualError in
                                // it propagates back the right URL
                                expect(actualURL).to(beNil())
                                
                                // it propagates back the right error
                                expect(actualError?.toString) == DynamicLinkServiceError.networkNotConnectedError.toString
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("handleLink(_:)") {
                context("happy path") {
                    var fakeQueryItems: [URLQueryItem]!
                    beforeEach {
                        let fakeQueryItem = URLQueryItem(name: "asd", value: "asdf")
                        fakeQueryItems = [fakeQueryItem]
                        let url = URLFactory.stubURL(queryItems: fakeQueryItems)
                        subject.handleLink(url!)
                    }
                    
                    it("calls the MavenSendListService's handleQueryItems method with the right query items") {
                        let actual = fakeSendListService.handleQueryItemsCapturedURLQueryItems
                        let expected = fakeQueryItems
                        
                        expect(actual) == expected
                    }
                }
                
                context("query item parsing error") {
                    beforeEach {
                        let url = URLFactory.stubURL(queryItems: nil)
                        subject.handleLink(url!)
                    }
                    
                    it("calls the notification center's post method with the right MavenNotificationName") {
                        let actual = fakeNotificationCenter.postCapturedNameParam
                        let expected = MavenNotificationName.dynamicLinkParsingError
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the notification center's post method with the right object") {
                        let actual = fakeNotificationCenter.postCapturedObjectParam as? DynamicLinkServiceError
                        let expected = DynamicLinkServiceError.invalidURL
                        
                        expect(actual) == expected
                    }
                }
            }
        }
    }
}
