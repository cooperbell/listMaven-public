import Quick
import Nimble

@testable import listMaven

class AboutViewControllerSpec: QuickSpec {
    override func spec() {
        var subject: AboutViewController!
        var fakeViewModel: FakeAboutViewModel!
        var fakeControllerPresenter: FakeControllerPresenter!
        var fakeMavenImage: FakeMavenImage!
        var fakeMavenColors: FakeMavenColors!
        
        beforeEach {
            let storyboard = UIStoryboard(
                name: "AboutView",
                bundle: nil)
            
            subject = storyboard.instantiateViewController(
                withIdentifier: "AboutView")
                as? AboutViewController
            
            fakeViewModel = FakeAboutViewModel()
            fakeControllerPresenter = FakeControllerPresenter()
            fakeMavenImage = FakeMavenImage()
            fakeMavenColors = FakeMavenColors()
            
            subject.controllerPresenter = fakeControllerPresenter
            subject.MavenImage = fakeMavenImage
            subject.colors = fakeMavenColors
            
            subject.loadViewIfNeeded()
        }
        
        // MARK: - viewDidLoad
        
        describe("viewDidLoad") {
            beforeEach {
                fakeViewModel.stubCloseButtonImageNormal = .testImage
                fakeViewModel.stubCloseButtonImageHighlighted = .testImageHighlighted
                fakeViewModel.stubHeroImage = .testImage
                fakemavenImage.fromFileStubReturn = ImageFactory.fakeImage
                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
                fakemavenImage.fromFileCapturedImageNamedParam = []

                subject.viewModel = fakeViewModel
                subject.viewDidLoad()
            }
            
            describe("view styling") {
                describe("view background color") {
                    it("calls the MavenColors' get method with the right case") {
                        let actual = fakeMavenColors.getCapturedColorParam[0]
                        let expected = MavenColor.backgroundPrimary
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right background color on the view") {
                        let actual = subject.view.backgroundColor?.cgColor
                        let expected = fakeMavenColors.getStubReturn?.cgColor
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("subview setup") {
                describe("closeButton") {
                    describe("normal state") {
                        it("calls the MavenImage's fromFile method with the right case") {
                            let actual = fakemavenImage.fromFileCapturedImageNamedParam[0]
                            let expected = fakeViewModel.stubCloseButtonImageNormal
                            
                            expect(actual) == expected
                        }
                        it("sets the right image") {
                            let actual = subject.closeButton.image(for: .normal)?.pngData()
                            let expected = fakemavenImage.fromFileStubReturn?.pngData()
                            
                            expect(actual) == expected
                        }
                    }
                    
                    describe("highlighted state") {
                        it("calls the MavenImage's fromFile method with the right case") {
                            let actual = fakemavenImage.fromFileCapturedImageNamedParam[1]
                            let expected = fakeViewModel.stubCloseButtonImageHighlighted
                            
                            expect(actual) == expected
                        }
                        it("sets the right image") {
                            let actual = subject.closeButton.image(for: .highlighted)?.pngData()
                            let expected = fakemavenImage.fromFileStubReturn?.pngData()
                            
                            expect(actual) == expected
                        }
                    }
                }
                
                describe("titleLabel") {
                    it("sets the right text") {
                        let actual = subject.titleLabel.text
                        let expected = fakeViewModel.titleText
                        
                        expect(actual) == expected
                    }
                    
                    describe("text color") {
                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[1]
                            let expected = MavenColor.labelPrimary
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right color") {
                            let actual = subject.titleLabel.textColor.cgColor
                            let expected = fakeMavenColors.getStubReturn?.cgColor
                            
                            expect(actual) == expected
                        }
                    }
                }
                
                describe("heroImageView") {
                    describe("highlighted state") {
                        it("calls the MavenImage's fromFile method with the right case") {
                            let actual = fakemavenImage.fromFileCapturedImageNamedParam[2]
                            let expected = fakeViewModel.stubHeroImage
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right image") {
                            let actual = subject.heroImageView.image?.pngData()
                            let expected = fakemavenImage.fromFileStubReturn?.pngData()
                            
                            expect(actual) == expected
                        }
                    }
                }
                
                describe("learnMoreButton") {
                    it("has the right title") {
                        let actual = subject.learnMoreButton.title(for: .normal)
                        let expected = fakeViewModel.learnMoreButtonTitle
                        
                        expect(actual) == expected
                    }
                    
                    it("has the right corner radius") {
                        let actual = subject.learnMoreButton.layer.cornerRadius
                        let expected: CGFloat = MavenConstants.tableViewCellCornerRadiusDefault
                        
                        expect(actual) == expected
                    }
                    
                    describe("background color") {
                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[2]
                            let expected = MavenColor.backgroundSecondary
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right color") {
                            let actual = subject.learnMoreButton.backgroundColor?.cgColor
                            let expected = fakeMavenColors.getStubReturn?.cgColor
                            
                            expect(actual) == expected
                        }
                    }
                    
                    describe("title color") {
                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[3]
                            let expected = MavenColor.labelPrimary
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right color") {
                            let actual = subject.learnMoreButton.titleColor(for: .normal)?.cgColor
                            let expected = fakeMavenColors.getStubReturn?.cgColor
                            
                            expect(actual) == expected
                        }
                    }
                }
                
                describe("privacyPolicyButton") {
                    it("has the right title") {
                        let actual = subject.privacyPolicyButton.title(for: .normal)
                        let expected = fakeViewModel.privacyPolicyButtonTitle
                        
                        expect(actual) == expected
                    }
                    
                    it("has the right corner radius") {
                        let actual = subject.privacyPolicyButton.layer.cornerRadius
                        let expected: CGFloat = MavenConstants.tableViewCellCornerRadiusDefault
                        
                        expect(actual) == expected
                    }
                    
                    describe("background color") {
                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[5]
                            let expected = MavenColor.backgroundSecondary
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right color") {
                            let actual = subject.privacyPolicyButton.backgroundColor?.cgColor
                            let expected = fakeMavenColors.getStubReturn?.cgColor
                            
                            expect(actual) == expected
                        }
                    }
                    
                    describe("title color") {
                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[7]
                            let expected = MavenColor.labelPrimary
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right color") {
                            let actual = subject.privacyPolicyButton.titleColor(for: .normal)?.cgColor
                            let expected = fakeMavenColors.getStubReturn?.cgColor
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
        }
        
        // MARK: - Callbacks
        
        describe("Callbacks") {
            // TODO: figure out how to test nav controller popping
//            describe("closeButtonTapped") {
//                beforeEach {
//                    subject.closeButtonTapped(Any.self)
//                }
//                it("pops the view controller") {
//                    let actual = fakeControllerPresenter.dismissCalled
//
//                    expect(actual).to(beTrue())
//                }
//            }
            
            describe("aboutTheTeamButtonTapped") {
                beforeEach {
                    fakeViewModel.learnMoreUrl = URLFactory.stubURL()
                    subject.viewModel = fakeViewModel
                    
                    subject.learnMoreButtonTapped(Any.self)
                }
                
                it("presents the right view controller") {
                    let actual = fakeControllerPresenter.capturedPresentedController
                    let expected = MavenSFSafariViewController.self
                    
                    expect(actual).to(beAnInstanceOf(expected))
                }
                
                it("inits MavenSFSafariViewController with the right url") {
                    let capturedVC = fakeControllerPresenter.capturedPresentedController as? MavenSFSafariViewController
                    
                    let actual = capturedVC?.url
                    let expected = fakeViewModel.learnMoreUrl
                    
                    expect(actual) == expected
                }
            }
            
            describe("privacyPolicyButtonTapped") {
                beforeEach {
                    fakeViewModel.privacyPolicyUrl = URLFactory.stubURL()
                    subject.viewModel = fakeViewModel
                    
                    subject.privacyPolicyButtonTapped(Any.self)
                }
                
                it("presents the right view controller") {
                    let actual = fakeControllerPresenter.capturedPresentedController
                    let expected = MavenSFSafariViewController.self
                    
                    expect(actual).to(beAnInstanceOf(expected))
                }
                
                it("inits MavenSFSafariViewController with the right url") {
                    let capturedVC = fakeControllerPresenter.capturedPresentedController as? MavenSFSafariViewController
                    
                    let actual = capturedVC?.url
                    let expected = fakeViewModel.privacyPolicyUrl
                    
                    expect(actual) == expected
                }
            }
        }
    }
}

class FakeAboutViewModel: AboutViewModelProtocol {
    var stubTitleText: String?

    var titleText: String {
        stubTitleText ?? ""
    }

    var stubCloseButtonImageNormal: MavenImage.ImageName3?

    var closeButtonImageNormal: MavenImage.ImageName3 {
        stubCloseButtonImageNormal ?? .testImage
    }
    
    var stubCloseButtonImageHighlighted: MavenImage.ImageName3?

    var closeButtonImageHighlighted: MavenImage.ImageName3 {
        stubCloseButtonImageHighlighted ?? .testImageHighlighted
    }
    
    var stubHeroImage: MavenImage.ImageName3?

    var heroImage: MavenImage.ImageName3 {
        stubHeroImage ?? .testImage
    }
    
    var stubLearnMoreButtonTitle: String?

    var learnMoreButtonTitle: String {
        stubLearnMoreButtonTitle ?? ""
    }
    
    var stubPrivacyPolicyButtonTitle: String?

    var privacyPolicyButtonTitle: String {
        stubPrivacyPolicyButtonTitle ?? ""
    }

    var stubTermsAndConditionsButtonTitle: String?

    var termsAndConditionsButtonTitle: String {
        stubTermsAndConditionsButtonTitle ?? ""
    }

    var learnMoreUrl: URL?
    
    var privacyPolicyUrl: URL?

    var termsAndConditionsUrl: URL?

    var theme: MavenThemeProtocol = FakeMavenTheme()
}
