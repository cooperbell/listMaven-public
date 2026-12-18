import Quick
import Nimble

@testable import listMaven

class SendListLinkConstructorSpec: QuickSpec {
    override func spec() {
        var subject: SendListLinkConstructor!
        var fakeMavenUtils: FakeMavenUtils!
        var fakeMavenCrypto: FakeMavenCrypto!
        var fakeMavenJSONCoder: FakeMavenJSONCoder!
        var fakeMavenDynamicLinkBuilder: FakeMavenDynamicLinkBuilder!
        
        beforeEach {
            fakeMavenUtils = FakeMavenUtils()
            fakeMavenCrypto = FakeMavenCrypto()
            fakeMavenJSONCoder = FakeMavenJSONCoder()
            fakeMavenDynamicLinkBuilder = FakeMavenDynamicLinkBuilder()
            
            subject = SendListLinkConstructor()
            subject.mavenUtils = fakeMavenUtils
            subject.mavenCrypto = fakeMavenCrypto
            subject.mavenJSONCoder = fakeMavenJSONCoder
            subject.dynamicLinkBuilder = fakeMavenDynamicLinkBuilder
        }
        
        describe("Public Methods") {
            describe("buildLinkForList(_:completion:)") {
                context("happy path") {
                    var fakeList: List!
                    beforeEach {
                        fakeMavenCrypto.aesEncryptStubReturn = "fakeEncryptedStr"
                        fakeMavenUtils.stubCurrentDate = fakeMavenUtils.getCurrentDate()
                        fakeList = ListFactory.stubList()
                        let fakeURL = URLFactory.stubURL()
                        fakeMavenDynamicLinkBuilder.generateShortLinkStubCompletion = (fakeURL, nil)
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.buildLinkForList(fakeList) { actualURL, actualError in
                                
                                // it calls the MavenDynamicLinkBuilder's generateShortLink with the right queryItem
                                let actualQueryItem = fakeMavenDynamicLinkBuilder.generateShortLinkCapturedQueryItemParam
                                let expectedQueryItem = "ld=\(fakeMavenCrypto.aesEncryptStubReturn ?? "")&sd=\(fakeMavenCrypto.aesEncryptStubReturn ?? "")"
                                
                                expect(actualQueryItem) == expectedQueryItem
                                
                                // it calls the MavenDynamicLinkBuilder's generateShortLink with the right SocialMetaTagParameters
                                let actualParams = fakeMavenDynamicLinkBuilder.generateShortLinkCapturedSocialMetaTagParams
                                let expectedParams = SocialMetaTagParameters(title: "List '\(fakeList.name!)' has been sent to you", description: "Tap Open below to import it")
                                
                                expect(actualParams) == expectedParams
                                
                                // it returns the right URL
                                expect(actualURL) == fakeMavenDynamicLinkBuilder.generateShortLinkStubCompletion?.0
                                
                                // it returns the right error
                                expect(actualError?.toString).to(beNil())
                                
                                done()
                            }
                        }
                    }
                }
                
                context("unable to create the query item") {
                    var fakeList: List!
                    beforeEach {
                        fakeList = ListFactory.stubList()
                        let fakeURL = URLFactory.stubURL()
                        fakeMavenDynamicLinkBuilder.generateShortLinkStubCompletion = (fakeURL, nil)
                    }
                    
                    it("does the right stuff") {
                        waitUntil { done in
                            subject.buildLinkForList(fakeList) { actualURL, actualError in
                                
                                // it returns the right URL
                                expect(actualURL).to(beNil())
                                
                                // it returns the right error
                                let msg = "Unable to construct query item. Check list data or send date construction"
                                let expectedError = ListViewModelError.dynamicLinkCreationError(msg)
                                expect(actualError?.toString) == expectedError.toString
                                
                                done()
                            }
                        }
                    }
                }
            }
            
            describe("deserializeListFromStr(_:)") {
                let fakeEncryptedString = "fakeEncryptedString"
                context("happy path") {
                    var returnedList: List?
                    beforeEach {
                        fakeMavenCrypto.aesDecryptStubReturn = ListFactory.fakeEncodedListStr
                        fakeMavenJSONCoder.decodeStubReturn = ListFactory.stubList()
                        fakeMavenUtils.generateUUIDStringStubReturn = "fakeUUID"
                        fakeMavenUtils.stubCurrentDate = Date()

                        returnedList = subject.deserializeListFromStr(fakeEncryptedString)
                    }

                    it("calls mavenCrypto's aesDecrypt with the right string") {
                        let actual = fakeMavenCrypto.aesDecryptCapturedEncryptedStrParam
                        let expected = fakeEncryptedString

                        expect(actual) == expected
                    }

                    it("calls mavenJSONCoder's decode with the right object type") {
                        let actual = fakeMavenJSONCoder.decodeCapturedTypeParam
                        let expected = List.Type.self

                        expect(actual).to(beAKindOf(expected))
                    }

                    it("calls mavenJSONCoder's decode with the right data") {
                        let actual = fakeMavenJSONCoder.decodeCapturedDataParam
                        let expected = ListFactory.fakeDecompressedListData

                        expect(actual) == expected
                    }

                    it("updates the uuid") {
                        let actual = returnedList?.uuid
                        let expected = fakeMavenUtils.generateUUIDStringStubReturn

                        expect(actual) == expected
                    }

                    it("updates the createdDate") {
                        let actual = returnedList?.createdDate
                        let expected = fakeMavenUtils.stubCurrentDate

                        expect(actual) == expected
                    }
                }
                
                context("mavenCrypto's aesDecrypt method returns nil") {
                    var returnedList: List?
                    beforeEach {
                        fakeMavenCrypto.aesDecryptStubReturn = nil
                        returnedList = subject.deserializeListFromStr(fakeEncryptedString)
                    }

                    it("returns nil") {
                        let actual = returnedList

                        expect(actual).to(beNil())
                    }
                }

                context("mavenJSONCoder's decode method returns nil") {
                    var returnedList: List?
                    beforeEach {
                        fakeMavenCrypto.aesDecryptStubReturn = ListFactory.fakeEncodedListStr
                        fakeMavenJSONCoder.decodeStubReturn = nil
                        returnedList = subject.deserializeListFromStr(fakeEncryptedString)
                    }

                    it("returns nil") {
                        let actual = returnedList

                        expect(actual).to(beNil())
                    }
                }
            }
            
            describe("deserializeDateFromStr(_:)") {
                let fakeEncryptedString = "fakeEncryptedString"
                context("happy path") {
                    let fakeDate = Date().format(.isoFull)
                    var returnedDate: Date?
                    beforeEach {
                        fakeMavenCrypto.aesDecryptStubReturn = fakeDate
                        returnedDate = subject.deserializeDateFromStr(fakeEncryptedString)
                    }

                    it("calls mavenCrypto's aesDecrypt method with the right string") {
                        let actual = fakeMavenCrypto.aesDecryptCapturedEncryptedStrParam
                        let expected = fakeEncryptedString

                        expect(actual) == expected
                    }

                    it("returns the right date") {
                        let actual = returnedDate
                        let expected = fakeMavenCrypto.aesDecryptStubReturn?.convertToDate(format: .isoFull)

                        expect(actual) == expected
                    }
                }

                context("mavenCrypto's aesDecrypt method returns nil") {
                    var returnedDate: Date?
                    beforeEach {
                        fakeMavenCrypto.aesDecryptStubReturn = nil
                        returnedDate = subject.deserializeDateFromStr(fakeEncryptedString)
                    }

                    it("calls mavenCrypto's aesDecrypt method with the right string") {
                        let actual = fakeMavenCrypto.aesDecryptCapturedEncryptedStrParam
                        let expected = fakeEncryptedString

                        expect(actual) == expected
                    }

                    it("returns nil") {
                        let actual = returnedDate

                        expect(actual).to(beNil())
                    }
                }

                context("cannot convert date") {
                    let fakeDate = "fakeDate"
                    var returnedDate: Date?
                    beforeEach {
                        fakeMavenCrypto.aesDecryptStubReturn = fakeDate
                        returnedDate = subject.deserializeDateFromStr(fakeEncryptedString)
                    }

                    it("calls mavenCrypto's aesDecrypt method with the right string") {
                        let actual = fakeMavenCrypto.aesDecryptCapturedEncryptedStrParam
                        let expected = fakeEncryptedString

                        expect(actual) == expected
                    }

                    it("returns nil") {
                        let actual = returnedDate

                        expect(actual).to(beNil())
                    }
                }
            }
        }
    }
}
