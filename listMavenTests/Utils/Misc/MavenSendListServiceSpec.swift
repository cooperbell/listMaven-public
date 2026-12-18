import Quick
import Nimble

@testable import listMaven

class MavenSendListServiceSpec: QuickSpec {
    override func spec() {
        var subject: MavenSendListService!
        var fakeSendListLinkConstructor: FakeSendListLinkConstructor!
        var fakeNotificationCenter: FakeMavenNotificationCenter!
        
        beforeEach {
            fakeSendListLinkConstructor = FakeSendListLinkConstructor()
            fakeNotificationCenter = FakeMavenNotificationCenter()
            
            subject = MavenSendListService()
            subject.sendListLinkConstructor = fakeSendListLinkConstructor
            subject.notificationCenter = fakeNotificationCenter
        }
        
        describe("Public methods") {
            describe("getLinkForList(_:completion:") {
                let fakeList = ListFactory.stubList()
                beforeEach {
                    fakeSendListLinkConstructor.buildLinkForListStubCompletion = (URL(string: "test"), FakeError.fakeError)
                }
                
                it("does the right stuff") {
                    waitUntil { done in
                        subject.getLinkForList(fakeList) { actualUrl, actualError in
                            // it calls the sendListLinkBuilder's buildLinkForList method with the right list
                            expect(fakeSendListLinkConstructor.buildLinkForListCapturedListParam) == fakeList
                            
                            // it propagates the right url through the completion
                            expect(actualUrl) == fakeSendListLinkConstructor.buildLinkForListStubCompletion?.0
                            
                            // it propagates the right error through the completion
                            expect(actualError?.toString) == fakeSendListLinkConstructor.buildLinkForListStubCompletion?.1?.toString

                            done()
                        }
                    }
                }
            }
            
            describe("handleQueryItems(_:)") {
                context("happy path") {
                    beforeEach {
                        fakeSendListLinkConstructor.deserializeListFromStrStubReturn = ListFactory.stubList()
                        fakeSendListLinkConstructor.deserializeDateFromStrStubReturn = DateFactory.stubCurrentDate()
                        let fakeQueryItemListData = URLQueryItem(name: SendListLinkConstructor.QueryKey.listData.rawValue, value: "fakeValue")
                        let fakeQueryItemSendDate = URLQueryItem(name: SendListLinkConstructor.QueryKey.sendDate.rawValue, value: "fakeValue")
                        let fakeQueryItems = [fakeQueryItemListData, fakeQueryItemSendDate]
                        subject.handleQueryItems(fakeQueryItems)
                    }
                    
                    it("calls the MavenNotificationCenter's post method with the right key") {
                        let actual = fakeNotificationCenter.postCapturedNameParam
                        let expected = MavenNotificationName.recievedListData
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the MavenNotificationCenter's post method with the right object") {
                        let actual = fakeNotificationCenter.postCapturedObjectParam as? List
                        let expected = fakeSendListLinkConstructor.deserializeListFromStrStubReturn
                        
                        expect(actual) == expected
                    }
                }
                
                describe("error scenarios") {
                    context("one or more of the query keys missing") {
                        beforeEach {
                            subject.handleQueryItems([])
                        }
                        
                        it("calls the MavenNotificationCenter's post method with the right key") {
                            let actual = fakeNotificationCenter.postCapturedNameParam
                            let expected = MavenNotificationName.receivedListDataError
                            
                            expect(actual) == expected
                        }
                        
                        it("calls the MavenNotificationCenter's post method with the right object") {
                            let actual = fakeNotificationCenter.postCapturedObjectParam as? MavenSendListServiceError
                            let expected = MavenSendListServiceError.missingParams
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("unable to deserailize a param") {
                        beforeEach {
                            fakeSendListLinkConstructor.deserializeListFromStrStubReturn = nil
                            let fakeQueryItemListData = URLQueryItem(name: SendListLinkConstructor.QueryKey.listData.rawValue, value: "fakeValue")
                            let fakeQueryItemSendDate = URLQueryItem(name: SendListLinkConstructor.QueryKey.sendDate.rawValue, value: "fakeValue")
                            let fakeQueryItems = [fakeQueryItemListData, fakeQueryItemSendDate]
                            subject.handleQueryItems(fakeQueryItems)
                        }
                        
                        it("calls the MavenNotificationCenter's post method with the right key") {
                            let actual = fakeNotificationCenter.postCapturedNameParam
                            let expected = MavenNotificationName.receivedListDataError
                            
                            expect(actual) == expected
                        }
                        
                        it("calls the MavenNotificationCenter's post method with the right object") {
                            let actual = fakeNotificationCenter.postCapturedObjectParam as? MavenSendListServiceError
                            let expected = MavenSendListServiceError.badParams
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("send date is beyond 1 week old") {
                        beforeEach {
                            fakeSendListLinkConstructor.deserializeListFromStrStubReturn = ListFactory.stubList()
                            fakeSendListLinkConstructor.deserializeDateFromStrStubReturn = DateFactory.stubDistantPast
                            let fakeQueryItemListData = URLQueryItem(name: SendListLinkConstructor.QueryKey.listData.rawValue, value: "fakeValue")
                            let fakeQueryItemSendDate = URLQueryItem(name: SendListLinkConstructor.QueryKey.sendDate.rawValue, value: "fakeValue")
                            let fakeQueryItems = [fakeQueryItemListData, fakeQueryItemSendDate]
                            subject.handleQueryItems(fakeQueryItems)
                        }
                        
                        it("calls the MavenNotificationCenter's post method with the right key") {
                            let actual = fakeNotificationCenter.postCapturedNameParam
                            let expected = MavenNotificationName.receivedListDataError
                            
                            expect(actual) == expected
                        }
                        
                        it("calls the MavenNotificationCenter's post method with the right object") {
                            let actual = fakeNotificationCenter.postCapturedObjectParam as? MavenSendListServiceError
                            let expected = MavenSendListServiceError.expired
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
        }
    }
}
