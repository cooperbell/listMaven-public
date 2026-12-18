//import Quick
//import Nimble
//
//@testable import listMaven
//
//class SearchBarTableViewHeaderViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: SearchBarTableViewHeaderViewModel!
//        var fakeTheme: FakeMavenTheme!
//        var fakeColors: FakeMavenColors!
//        var fakeDelegate: FakeSearchBarTableViewHeaderViewModelDelegate!
//        
//        beforeEach {
//            fakeTheme = FakeMavenTheme()
//            fakeColors = FakeMavenColors()
//            fakeDelegate = FakeSearchBarTableViewHeaderViewModelDelegate()
//        }
//        
//        describe("init") {
//            let fakeInitialText = "fakeInitialText"
//            let fakeHorizontalConstraint: CGFloat = 5
//
//            beforeEach {
//                subject = SearchBarTableViewHeaderViewModel(
//                    delegate: fakeDelegate,
//                    initialText: fakeInitialText,
//                    horizontalConstraint: fakeHorizontalConstraint)
//            }
//            
//            it("sets the delegate property correctly") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//            
//            it("sets the initialText property correctly") {
//                let actual = subject.initialText
//                let expected = fakeInitialText
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the horizontalConstraint property correctly") {
//                let actual = subject.horizontalConstraint
//                let expected = fakeHorizontalConstraint
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("Public properties") {
//            describe("textfieldPlaceholder") {
//                context("init default argument") {
//                    beforeEach {
//                        fakeColors.getStubReturn = ColorFactory.fakeColor
//                        subject = SearchBarTableViewHeaderViewModel()
//                        subject.colors = fakeColors
//                    }
//                    
//                    it("returns the right NSAttributedString") {
//                        let actual = subject.textfieldPlaceholder
//                        let expected = NSAttributedString(
//                            string: String("Search"),
//                            attributes: [.foregroundColor: fakeColors.getStubReturn as Any])
//                        
//                        expect(actual.isEqual(to: expected)).to(beTrue())
//                    }
//                }
//                
//                context("init arg specified") {
//                    let fakePlaceholderText = "fakePlaceholderText"
//
//                    beforeEach {
//                        fakeColors.getStubReturn = ColorFactory.fakeColor
//                        subject = SearchBarTableViewHeaderViewModel(placeholderText: fakePlaceholderText)
//                        subject.colors = fakeColors
//                    }
//                    
//                    it("returns the right NSAttributedString") {
//                        let actual = subject.textfieldPlaceholder
//                        let expected = NSAttributedString(
//                            string: String(fakePlaceholderText),
//                            attributes: [.foregroundColor: fakeColors.getStubReturn as Any])
//                        
//                        expect(actual.isEqual(to: expected)).to(beTrue())
//                    }
//                }
//            }
//            
//            describe("supportingImageName") {
//                describe("showSupportingImage private var value") {
//                    context("true") {
//                        describe("theme") {
//                            context("light") {
//                                beforeEach {
//                                    fakeTheme.stubIsLight = true
//                                    subject = SearchBarTableViewHeaderViewModel(showSupportingImage: true)
//                                    subject.theme = fakeTheme
//                                }
//                                
//                                it("returns the right ImageName") {
//                                    let actual = subject.supportingImageName
//                                    let expected = ImageName.magnifyingGlassDark
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                            
//                            context("dark") {
//                                beforeEach {
//                                    fakeTheme.stubIsLight = false
//                                    subject = SearchBarTableViewHeaderViewModel()
//                                    subject.theme = fakeTheme
//                                }
//                                
//                                it("returns the right ImageName") {
//                                    let actual = subject.supportingImageName
//                                    let expected = ImageName.magnifyingGlassLight
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                    
//                    context("false") {
//                        beforeEach {
//                            subject = SearchBarTableViewHeaderViewModel(showSupportingImage: false)
//                        }
//                        
//                        it("returns nil") {
//                            let actual = subject.supportingImageName
//                            
//                            expect(actual).to(beNil())
//                        }
//                    }
//                }
//            }
//        }
//        
//        describe("Public methods") {
//            describe("textfieldUpdatedText(_:)") {
//                let fakeText = "fakeText"
//                beforeEach {
//                    subject = SearchBarTableViewHeaderViewModel()
//                    subject.delegate = fakeDelegate
//                    
//                    subject.textfieldUpdatedText(fakeText)
//                }
//                
//                it("calls the delegate's textfieldUpdatedText method with the right text") {
//                    let actual = fakeDelegate.textfieldUpdatedTextCapturedTextParam
//                    let expected = fakeText
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeSearchBarTableViewHeaderViewModelDelegate: SearchBarTableViewHeaderViewModelDelegate {
//    var textfieldUpdatedTextCapturedTextParam: String?
//
//    func searchBarTableViewHeaderViewModel(
//        _ searchBarTableViewHeaderViewModel: SearchBarTableViewHeaderViewModelProtocol,
//        textfieldUpdatedText text: String
//    ) {
//        textfieldUpdatedTextCapturedTextParam = text
//    }
//}
