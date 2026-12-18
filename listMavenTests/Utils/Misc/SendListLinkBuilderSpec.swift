import Quick
import Nimble

@testable import listMaven

class SendListLinkBuilderSpec: QuickSpec {
    override func spec() {
        var subject: SendListLinkConstructor!
        var fakeMavenCrypto: FakeMavenCrypto!
        var fakeDynamicLinkBuilder: FakeMavenDynamicLinkBuilder!
        var fakeMavenUtils: FakeMavenUtils!
        var fakeJSONCoder: FakeMavenJSONCoder!
        
        beforeEach {
            subject = SendListLinkConstructor()
            fakeMavenCrypto = FakeMavenCrypto()
            fakeDynamicLinkBuilder = FakeMavenDynamicLinkBuilder()
            fakeMavenUtils = FakeMavenUtils()
            fakeJSONCoder = FakeMavenJSONCoder()

            subject.mavenCrypto = fakeMavenCrypto
            subject.dynamicLinkBuilder = fakeDynamicLinkBuilder
            subject.mavenUtils = fakeMavenUtils
            subject.mavenJSONCoder = fakeJSONCoder
        }
        
        describe("Public methods") {
            describe("buildLinkForList(_:completion:)") {
                context("happy path") {
                    let fakeList = ListFactory.fakeEncryptedList
                    beforeEach {
                        fakeMavenUtils.stubCurrentDate = Date()
                        fakeMavenCrypto.aesEncryptStubReturn = "fakeEncryptedStr"
                        fakeJSONCoder.encodeStubReturn = try! JSONEncoder().encode(fakeList)
                        fakeDynamicLinkBuilder.generateShortLinkStubCompletion = (URL(fileURLWithPath: "asdf"), nil)
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.buildLinkForList(fakeList) { actualURL, actualError in
                                // it calls mavenJSONCoder's encode method with the right list
                                expect(fakeJSONCoder.encodeCapturedValueParam as? List) == fakeList
                                
                                // it calls mavenCrypto's aesEncrypt with the right date str
                                expect(fakeMavenCrypto.aesEncryptCapturedStringParams[1]) == fakeMavenUtils.stubCurrentDate?.format(.isoFull)
                                
                                // it calls dynamicLinkBuilder's generateShortLink() with the right queryStr
                                expect(fakeDynamicLinkBuilder.generateShortLinkCapturedQueryItemParam) == "ld=\(fakeMavenCrypto.aesEncryptStubReturn!)&sd=\(fakeMavenCrypto.aesEncryptStubReturn!)"
                                
                                // it calls dynamicLinkBuilder's generateShortLink() with the right socialMetaTagParam title
                                expect(fakeDynamicLinkBuilder.generateShortLinkCapturedSocialMetaTagParams?.title) == "List '\(fakeList.name!)' has been sent to you"
                                
                                // it calls dynamicLinkBuilder's generateShortLink() with the right socialMetaTagParam description
                                
                                expect(fakeDynamicLinkBuilder.generateShortLinkCapturedSocialMetaTagParams?.description) == "Tap Open below to import it"
                                
                                // it propagates back the right url
                                expect(actualURL) == fakeDynamicLinkBuilder.generateShortLinkStubCompletion?.0
                                
                                // it propagates back the right error
                                expect(actualError).to(beNil())
                                
                                done()
                            }
                        }
                    }
                }
                
                context("generateShortLink returns error") {
                    context("general error") {
                        let fakeList = ListFactory.fakeEncryptedList
                        beforeEach {
                            fakeMavenUtils.stubCurrentDate = Date()
                            fakeMavenCrypto.aesEncryptStubReturn = "fakeEncryptedStr"
                            fakeJSONCoder.encodeStubReturn = try! JSONEncoder().encode(fakeList)
                            fakeDynamicLinkBuilder.generateShortLinkStubCompletion = (nil, FakeError.fakeError)
                        }
                        
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.buildLinkForList(fakeList) { actualURL, actualError in
                                    // it calls mavenJSONCoder's encode method with the right list
                                    expect(fakeJSONCoder.encodeCapturedValueParam as? List) == fakeList
                                    
                                    // it calls mavenCrypto's aesEncrypt with the right date str
                                    expect(fakeMavenCrypto.aesEncryptCapturedStringParams[1]) == fakeMavenUtils.stubCurrentDate?.format(.isoFull)
                                    
                                    // it calls dynamicLinkBuilder's generateShortLink() with the right queryStr
                                    expect(fakeDynamicLinkBuilder.generateShortLinkCapturedQueryItemParam) == "ld=\(fakeMavenCrypto.aesEncryptStubReturn!)&sd=\(fakeMavenCrypto.aesEncryptStubReturn!)"
                                    
                                    // it calls dynamicLinkBuilder's generateShortLink() with the right socialMetaTagParam title
                                    expect(fakeDynamicLinkBuilder.generateShortLinkCapturedSocialMetaTagParams?.title) == "List '\(fakeList.name!)' has been sent to you"
                                    
                                    // it calls dynamicLinkBuilder's generateShortLink() with the right socialMetaTagParam description
                                    
                                    expect(fakeDynamicLinkBuilder.generateShortLinkCapturedSocialMetaTagParams?.description) == "Tap Open below to import it"
                                    
                                    // it propagates back the right url
                                    expect(actualURL).to(beNil())
                                    
                                    // it propagates back the right error
                                    expect(actualError?.toString) == fakeDynamicLinkBuilder.generateShortLinkStubCompletion?.1?.toString
                                    
                                    done()
                                }
                            }
                        }
                    }
                    
                    context("max length exceeded error") {
                        let fakeList = ListFactory.fakeEncryptedList
                        let fakeError = FakeError.custom("Length of DynamicLink 4321 is over the allowed limit of 1234")
                        beforeEach {
                            fakeMavenUtils.stubCurrentDate = Date()
                            fakeMavenCrypto.aesEncryptStubReturn = "fakeEncryptedStr"
                            fakeJSONCoder.encodeStubReturn = try! JSONEncoder().encode(fakeList)
                            fakeDynamicLinkBuilder.generateShortLinkStubCompletion = (nil, fakeError)
                        }
                        
                        it("does the right stuff") {
                            waitUntil { done in
                                subject.buildLinkForList(fakeList) { actualURL, actualError in
                                    // it calls mavenJSONCoder's encode method with the right list
                                    expect(fakeJSONCoder.encodeCapturedValueParam as? List) == fakeList
                                    
                                    // it calls mavenCrypto's aesEncrypt with the right date str
                                    expect(fakeMavenCrypto.aesEncryptCapturedStringParams[1]) == fakeMavenUtils.stubCurrentDate?.format(.isoFull)
                                    
                                    // it calls dynamicLinkBuilder's generateShortLink() with the right queryStr
                                    expect(fakeDynamicLinkBuilder.generateShortLinkCapturedQueryItemParam) == "ld=\(fakeMavenCrypto.aesEncryptStubReturn!)&sd=\(fakeMavenCrypto.aesEncryptStubReturn!)"
                                    
                                    // it calls dynamicLinkBuilder's generateShortLink() with the right socialMetaTagParam title
                                    expect(fakeDynamicLinkBuilder.generateShortLinkCapturedSocialMetaTagParams?.title) == "List '\(fakeList.name!)' has been sent to you"
                                    
                                    // it calls dynamicLinkBuilder's generateShortLink() with the right socialMetaTagParam description
                                    
                                    expect(fakeDynamicLinkBuilder.generateShortLinkCapturedSocialMetaTagParams?.description) == "Tap Open below to import it"
                                    
                                    // it propagates back the right url
                                    expect(actualURL).to(beNil())
                                    
                                    // it propagates back the right error
                                    let expectedError = SendListLinkBuilderError.listMaxSizeExceeded
                                    expect(actualError).to(beAKindOf(SendListLinkBuilderError.self))
                                    expect(actualError?.toString) == expectedError.toString
                                    
                                    done()
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
