import Quick
import Nimble

@testable import listMaven

class ListOptionViewCellViewModelSpec: QuickSpec {
    override func spec() {
        var subject: ListOptionViewCellViewModel!
        var fakeDelegate: FakeListOptionViewCellViewModelDelegate!
        var fakeMavenImage: FakeMavenImage!
        var fakeMavenColors: FakeMavenColors!
        
        beforeEach {
            fakeDelegate = FakeListOptionViewCellViewModelDelegate()
            fakeMavenImage = FakeMavenImage()
            fakeMavenColors = FakeMavenColors()
        }
        
        describe("Public properties") {
            describe("optionText") {
                let fakeListOptionData = ListOptionDataFactory.stubListOptionData()
                beforeEach {
                    subject = ListOptionViewCellViewModel(
                        listOptionData: fakeListOptionData)
                }
                
                it("returns the right string") {
                    let actual = subject.optionText
                    let expected = fakeListOptionData.title
                    
                    expect(actual) == expected
                }
            }
            
            describe("optionSubtitleText") {
                let fakeListOptionData = ListOptionDataFactory.stubListOptionData()
                beforeEach {
                    subject = ListOptionViewCellViewModel(
                        listOptionData: fakeListOptionData)
                }
                
                it("returns the right string") {
                    let actual = subject.optionSubtitleText
                    let expected = fakeListOptionData.subtitle
                    
                    expect(actual) == expected
                }
            }
            
            describe("actionButtonImage") {
                let fakeListOptionData = ListOptionDataFactory.stubListOptionData()
                var actualImage: UIImage!
                beforeEach {
                    fakemavenImage.fromFileStubReturn = ImageFactory.fakeImage
                    subject = ListOptionViewCellViewModel(
                        listOptionData: fakeListOptionData)
                    subject.MavenImage = fakeMavenImage
                    
                    actualImage = subject.actionButtonImage
                }
                
                it("calls mavenImage's fromFile method with the right case") {
                    let actual = fakemavenImage.fromFileCapturedImageNamedParam[0]
                    let expected = fakeListOptionData.actionButtonImage
                    
                    expect(actual) == expected
                }
                
                it("sets the right image") {
                    let actual = actualImage?.pngData()
                    let expected = fakemavenImage.fromFileStubReturn?.pngData()
                    
                    expect(actual) == expected
                }
            }
            
            describe("actionButtonImageHighlighted") {
                let fakeListOptionData = ListOptionDataFactory.stubListOptionData()
                var actualImage: UIImage!
                beforeEach {
                    fakemavenImage.fromFileStubReturn = ImageFactory.fakeImage
                    subject = ListOptionViewCellViewModel(
                        listOptionData: fakeListOptionData)
                    subject.MavenImage = fakeMavenImage
                    
                    actualImage = subject.actionButtonImageHighlighted
                }
                
                it("calls mavenImage's fromFile method with the right case") {
                    let actual = fakemavenImage.fromFileCapturedImageNamedParam[0]
                    let expected = fakeListOptionData.actionButtonImageHighlighted
                    
                    expect(actual) == expected
                }
                
                it("sets the right image") {
                    let actual = actualImage?.pngData()
                    let expected = fakemavenImage.fromFileStubReturn?.pngData()
                    
                    expect(actual) == expected
                }
            }
            
            describe("enableActionButton") {
                let fakeListOptionData = ListOptionDataFactory.stubListOptionData()
                beforeEach {
                    subject = ListOptionViewCellViewModel(
                        listOptionData: fakeListOptionData)
                }
                
                it("returns the right string") {
                    let actual = subject.enableActionButton
                    let expected = fakeListOptionData.actionButtonImage != nil
                    
                    expect(actual) == expected
                }
            }
            
            describe("optionStyle") {
                let fakeListOptionData = ListOptionDataFactory.stubListOptionData()
                beforeEach {
                    subject = ListOptionViewCellViewModel(
                        listOptionData: fakeListOptionData)
                }
                
                it("returns the right style") {
                    let actual = subject.optionStyle
                    let expected = fakeListOptionData.style
                    
                    expect(actual) == expected
                }
            }
        }
        
        describe("Public methods") {
            describe("getOptionImageBasedOnHighlightedState(_:)") {
                let fakeListOptionData = ListOptionDataFactory.stubListOptionData()
                beforeEach {
                    subject = ListOptionViewCellViewModel(
                        listOptionData: fakeListOptionData)
                }
                context("true") {
                    it("returns the right image") {
                        let actual = subject.getOptionImageBasedOnHighlightedState(true)?.pngData()
                        let expected = UIImage(named: "testImageHighlighted")?.pngData()
                        
                        expect(actual) == expected
                    }
                }
                
                context("false") {
                    it("returns the right image") {
                        let actual = subject.getOptionImageBasedOnHighlightedState(false)?.pngData()
                        let expected = UIImage(named: "testImage")?.pngData()
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("getOptionTextColorBasedOnHighlightedState(_:)") {
                describe("optionStyle") {
                    context("destructive") {
                        describe("isHighlighted param value") {
                            context("true") {
                                let fakeListOptionData = ListOptionDataFactory.stubListOptionData(style: .destructive)
                                var actualColor: UIColor!
                                beforeEach {
                                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
                                    subject = ListOptionViewCellViewModel(
                                        listOptionData: fakeListOptionData)
                                    subject.colors = fakeMavenColors
                                    
                                    actualColor = subject.getOptionTextColorBasedOnHighlightedState(true)
                                }
                                
                                it("calls the MavenColors' get method with the right case") {
                                    let actual = fakeMavenColors.getCapturedColorParam[0]
                                    let expected = MavenColor.destructiveHighlighted
                                    
                                    expect(actual) == expected
                                }
                                
                                it("returns the right color") {
                                    let actual = actualColor?.cgColor
                                    let expected = fakeMavenColors.getStubReturn?.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("false") {
                                let fakeListOptionData = ListOptionDataFactory.stubListOptionData(style: .destructive)
                                var actualColor: UIColor!
                                beforeEach {
                                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
                                    subject = ListOptionViewCellViewModel(
                                        listOptionData: fakeListOptionData)
                                    subject.colors = fakeMavenColors
                                    
                                    actualColor = subject.getOptionTextColorBasedOnHighlightedState(false)
                                }
                                
                                it("calls the MavenColors' get method with the right case") {
                                    let actual = fakeMavenColors.getCapturedColorParam[0]
                                    let expected = MavenColor.destructive
                                    
                                    expect(actual) == expected
                                }
                                
                                it("returns the right color") {
                                    let actual = actualColor?.cgColor
                                    let expected = fakeMavenColors.getStubReturn?.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("non-destructive") {
                        describe("isHighlighted param value") {
                            context("true") {
                                let fakeListOptionData = ListOptionDataFactory.stubListOptionData(style: .default)
                                beforeEach {
                                    subject = ListOptionViewCellViewModel(
                                        listOptionData: fakeListOptionData)
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.getOptionTextColorBasedOnHighlightedState(true).cgColor
                                    let expected = UIColor.highlighted.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("false") {
                                let fakeListOptionData = ListOptionDataFactory.stubListOptionData(style: .default)
                                var actualColor: UIColor!
                                beforeEach {
                                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
                                    subject = ListOptionViewCellViewModel(
                                        listOptionData: fakeListOptionData)
                                    subject.colors = fakeMavenColors
                                    
                                    actualColor = subject.getOptionTextColorBasedOnHighlightedState(false)
                                }
                                
                                it("returns the right color") {
                                    let actual = actualColor?.cgColor
                                    let expected = fakeMavenColors.getStubReturn?.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                }
            }
            
            describe("actionButtonTapped()") {
                let fakeListOptionData = ListOptionDataFactory.stubListOptionData()
                beforeEach {
                    subject = ListOptionViewCellViewModel(
                        listOptionData: fakeListOptionData)
                    subject.delegate = fakeDelegate
                    subject.actionButtonTapped()
                }
                
                it("calls the delegate's actionButtonTappedForOption method with the right option") {
                    let actual = fakeDelegate.actionButtonTappedForOptionCapturedOptionParam
                    let expected = fakeListOptionData.option
                    
                    expect(actual) == expected
                }
            }
            
            describe("buttonTapped()") {
                let fakeListOptionData = ListOptionDataFactory.stubListOptionData(style: .default)
                beforeEach {
                    subject = ListOptionViewCellViewModel(
                        listOptionData: fakeListOptionData)
                    subject.delegate = fakeDelegate
                    subject.buttonTapped()
                }
                
                it("calls the delegate's optionSelected method with the right option") {
                    let actual = fakeDelegate.optionSelectedCapturedOption
                    let expected = fakeListOptionData.option
                    
                    expect(actual) == expected
                }
            }
        }
    }
}

class FakeListOptionViewCellViewModelDelegate: ListOptionViewCellViewModelDelegate {
    var optionSelectedCapturedOption: ListOption?
    
    func listOptionViewCellViewModel(
        _ listOptionViewCellViewModel: ListOptionViewCellViewModelProtocol,
        optionSelected option: ListOption
    ) {
        optionSelectedCapturedOption = option
    }
    
    var actionButtonTappedForOptionCapturedOptionParam: ListOption?

    func listOptionViewCellViewModel(
        _ listOptionViewCellViewModel: ListOptionViewCellViewModelProtocol,
        actionButtonTappedForOption option: ListOption
    ) {
        actionButtonTappedForOptionCapturedOptionParam = option
    }
}
