import Quick
import Nimble

@testable import listMaven

class AboutSendViaListMavenViewModelSpec: QuickSpec {
    override func spec() {
        var subject: AboutSendViaListMavenViewModel!
        var fakeMavenImage: FakeMavenImage!
        var fakeMavenTheme: FakeMavenTheme!
        var fakeMavenColors: FakeMavenColors!
        
        beforeEach {
            fakeMavenImage = FakeMavenImage()
            fakeMavenTheme = FakeMavenTheme()
            fakeMavenColors = FakeMavenColors()
        }
        
        describe("Properties") {
            describe("numberOfSections") {
                beforeEach {
                    subject = AboutSendViaListMavenViewModel()
                }
                
                it("returns the right number") {
                    let actual = subject.numberOfSections
                    let expected = 1
                    
                    expect(actual) == expected
                }
                
                describe("screenTimeoutMinutes") {
                    beforeEach {
                        subject = AboutSendViaListMavenViewModel()
                    }
                    
                    it("returns the right value") {
                        let actual = subject.screenTimeoutMinutes
                        let expected: Double = 1
                        
                        expect(actual) == expected
                    }
                }
            }
            
//            describe("dataSource") {
//                describe("theme") {
//                    context("light") {
//                        var returnedDataSource: [(rowType: CustomTableViewRowType, data: Any?)]!
//                        beforeEach {
//                            fakeMavenTheme.stubIsLight = true
//                            fakemavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                            subject = AboutSendViaListMavenViewModel()
//                            subject.mavenImage = fakeMavenImage
//                            subject.theme = fakeMavenTheme
//
//                            returnedDataSource = subject.dataSource
//                        }
//
//                        it("has the right number of elements") {
//                            let actual = returnedDataSource.count
//                            let expected = 9
//
//                            expect(actual) == expected
//                        }
//
//                        describe("first element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[0].rowType
//                                let expected = CustomTableViewRowType.h1header
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[0].data as? String
//                                let expected = "Send via listMaven"
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("second element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[1].rowType
//                                let expected = CustomTableViewRowType.h2header
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[1].data as? String
//                                let expected = "Securely send your lists to anyone!"
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("third element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[2].rowType
//                                let expected = CustomTableViewRowType.image
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = (returnedDataSource[2].data as? MavenImage.ImageName)
//                                let expected = MavenImage.ImageName.sendViaListMavenLight
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("fourth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[3].rowType
//                                let expected = CustomTableViewRowType.h2headerStyled
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[3].data as? String
//                                let expected = "How it works"
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("fifth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[4].rowType
//                                let expected = CustomTableViewRowType.iconBodyText
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[4].data as? (MavenImage.ImageName, String)
//                                let expected = (MavenImage.ImageName.send, "Choose the list you want to send")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//
//                        describe("sixth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[5].rowType
//                                let expected = CustomTableViewRowType.iconBodyText
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[5].data as? (MavenImage.ImageName, String)
//                                let expected = (MavenImage.ImageName.share, "Share the link via messages, social media, etc")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//
//                        describe("seventh element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[6].rowType
//                                let expected = CustomTableViewRowType.iconBodyText
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[6].data as? (MavenImage.ImageName, String)
//                                let expected = (MavenImage.ImageName.phone, "The list will appear in their listMaven app!*")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//
//                        describe("eigth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[7].rowType
//                                let expected = CustomTableViewRowType.iconBodyText
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[7].data as? (MavenImage.ImageName, String)
//                                let expected = (MavenImage.ImageName.lock, "Sent securely with encryption")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//
//                        describe("ninth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[8].rowType
//                                let expected = CustomTableViewRowType.actionButton
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[8].data as? (String, String)
//                                let expected = ("Got it", "*Users do not need listMaven installed to accept lists")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//                    }
//
//                    context("dark") {
//                        var returnedDataSource: [(rowType: CustomTableViewRowType, data: Any?)]!
//                        beforeEach {
//                            fakeMavenTheme.stubIsLight = false
//                            fakemavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                            subject = AboutSendViaListMavenViewModel()
//                            subject.MavenImage = fakeMavenImage
//                            subject.theme = fakeMavenTheme
//
//                            returnedDataSource = subject.dataSource
//                        }
//
//                        it("has the right number of elements") {
//                            let actual = returnedDataSource.count
//                            let expected = 9
//
//                            expect(actual) == expected
//                        }
//
//                        describe("first element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[0].rowType
//                                let expected = CustomTableViewRowType.h1header
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[0].data as? String
//                                let expected = "Send via listMaven"
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("second element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[1].rowType
//                                let expected = CustomTableViewRowType.h2header
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[1].data as? String
//                                let expected = "Securely send your lists to anyone!"
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("third element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[2].rowType
//                                let expected = CustomTableViewRowType.image
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = (returnedDataSource[2].data as? MavenImage.ImageName)
//                                let expected = MavenImage.ImageName.sendViaListMavenDark
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("fourth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[3].rowType
//                                let expected = CustomTableViewRowType.h2headerStyled
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[3].data as? String
//                                let expected = "How it works"
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("fifth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[4].rowType
//                                let expected = CustomTableViewRowType.iconBodyText
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[4].data as? (MavenImage.ImageName, String)
//                                let expected = (MavenImage.ImageName.sendDark, "Choose the list you want to send")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//
//                        describe("sixth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[5].rowType
//                                let expected = CustomTableViewRowType.iconBodyText
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[5].data as? (MavenImage.ImageName, String)
//                                let expected = (MavenImage.ImageName.shareDark, "Share the link via messages, social media, etc")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//
//                        describe("seventh element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[6].rowType
//                                let expected = CustomTableViewRowType.iconBodyText
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[6].data as? (MavenImage.ImageName, String)
//                                let expected = (MavenImage.ImageName.phoneDark, "The list will appear in their listMaven app!*")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//
//                        describe("eigth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[7].rowType
//                                let expected = CustomTableViewRowType.iconBodyText
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[7].data as? (MavenImage.ImageName, String)
//                                let expected = (MavenImage.ImageName.lockDark, "Sent securely with encryption")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//
//                        describe("ninth element") {
//                            it("has the right row type") {
//                                let actual = returnedDataSource[8].rowType
//                                let expected = CustomTableViewRowType.actionButton
//
//                                expect(actual) == expected
//                            }
//
//                            it("has the right data") {
//                                let actual = returnedDataSource[8].data as? (String, String)
//                                let expected = ("Got it", "*Users do not need listMaven installed to accept lists")
//
//
//                                expect(actual?.0) == expected.0
//                                expect(actual?.1) == expected.1
//                            }
//                        }
//                    }
//                }
//            }
        }
        
//        describe("Methods") {
//            describe("getCenterTitleVewModel(at:)") {
//                describe("rowType") {
//                    context("h1header") {
//                        let indexPath = IndexPath(row: 0, section: 0)
//                        beforeEach {
//                            fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                            subject = AboutSendViaListMavenViewModel()
//                            subject.colors = fakeMavenColors
//
//                            _ = subject.getCenterTitleVewModel(at: indexPath)
//                        }
//
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.labelPrimary
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("h2header") {
//                        let indexPath = IndexPath(row: 1, section: 0)
//                        beforeEach {
//                            fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                            subject = AboutSendViaListMavenViewModel()
//                            subject.colors = fakeMavenColors
//
//                            _ = subject.getCenterTitleVewModel(at: indexPath)
//                        }
//
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.labelSecondary
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("h2headerStyled") {
//                        let indexPath = IndexPath(row: 3, section: 0)
//                        beforeEach {
//                            fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                            subject = AboutSendViaListMavenViewModel()
//                            subject.colors = fakeMavenColors
//
//                            _ = subject.getCenterTitleVewModel(at: indexPath)
//                        }
//
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.labelPrimary
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
    }
}
