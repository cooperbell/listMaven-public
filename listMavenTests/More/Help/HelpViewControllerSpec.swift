import Quick
import Nimble
import MessageUI

@testable import listMaven

class HelpViewControllerSpec: QuickSpec {
    override func spec() {
        var subject: HelpViewController!
        var fakeViewModel: FakeHelpViewModel!
        var fakeControllerPresenter: FakeControllerPresenter!
        var fakeMavenImage: FakeMavenImage!
        var fakeMavenTheme: FakeMavenTheme!
        var fakeMavenColors: FakeMavenColors!
        
        beforeEach {
            let storyboard = UIStoryboard(
                name: "HelpView",
                bundle: nil)
            
            subject = storyboard.instantiateViewController(
                withIdentifier: "HelpView")
                as? HelpViewController
            
            fakeViewModel = FakeHelpViewModel()
            fakeControllerPresenter = FakeControllerPresenter()
            fakeMavenImage = FakeMavenImage()
            fakeMavenTheme = FakeMavenTheme()
            fakeMavenColors = FakeMavenColors()
            
            subject.viewModel = fakeViewModel
            subject.controllerPresenter = fakeControllerPresenter
            subject.theme = fakeMavenTheme
            subject.colors = fakeMavenColors
            
            subject.loadViewIfNeeded()
        }
        
        // MARK: - viewDidLoad
        
        describe("viewDidLoad") {
            beforeEach {
                subject.MavenImage = fakeMavenImage
                fakemavenImage.fromFileStubReturn = UIImage(named: "testImage")
                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
                subject.viewDidLoad()
            }
            
            describe("setup") {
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
                    describe("titleLabel") {
                        it("sets the right text") {
                            let actual = subject.titleLabel.text
                            let expected = fakeViewModel.titleText
                            
                            expect(actual) == expected
                        }

                        describe("background color") {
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
                    
                    describe("setupImageView") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.stubIsLight = true
                                    fakemavenImage.fromFileCapturedImageNamedParam = []
                                    subject.viewDidLoad()
                                }
                                
                                it("calls mavenImage's fromFile method with the right case") {
                                    let actual = fakemavenImage.fromFileCapturedImageNamedParam[0]
                                    let expected = MavenImage.ImageName3.helpLight
                                    
                                    expect(actual) == expected
                                }
                                
                                it("sets the right image for normal state") {
                                    let actual = subject.closeButton.image(for: .normal)?.pngData()
                                    let expected = fakemavenImage.fromFileStubReturn?.pngData()
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.stubIsLight = false
                                    fakemavenImage.fromFileCapturedImageNamedParam = []
                                    subject.viewDidLoad()
                                }
                                
                                it("calls mavenImage's fromFile method with the right case") {
                                    let actual = fakemavenImage.fromFileCapturedImageNamedParam[0]
                                    let expected = MavenImage.ImageName3.helpDark
                                    
                                    expect(actual) == expected
                                }
                                
                                it("sets the right image for normal state") {
                                    let actual = subject.closeButton.image(for: .normal)?.pngData()
                                    let expected = fakemavenImage.fromFileStubReturn?.pngData()
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    describe("setupHowItWorksButton") {
                        it("has the right title") {
                            let actual = subject.howItWorksButton.title(for: .normal)
                            let expected = fakeViewModel.howItWorksButtonTitle
                            
                            expect(actual) == expected
                        }
                        
                        it("has the right corner radius") {
                            let actual = subject.howItWorksButton.layer.cornerRadius
                            let expected: CGFloat = 15
                            
                            expect(actual) == expected
                        }
                        
    //                    describe("shadow properties") {

    //                    }
                        
                        it("has the right background color") {
                            let actual = subject.howItWorksButton.backgroundColor?.cgColor
                            let expected = UIColor.mavenGreen.cgColor
                            
                            expect(actual) == expected
                        }
                        
                        describe("background color") {
                            it("calls the MavenColors' get method with the right case") {
                                let actual = fakeMavenColors.getCapturedColorParam[2]
                                let expected = MavenColor.labelPrimaryReversed
                                
                                expect(actual) == expected
                            }
                            
                            it("sets the right color") {
                                let actual = subject.howItWorksButton.titleColor(for: .normal)?.cgColor
                                let expected = fakeMavenColors.getStubReturn?.cgColor
                                
                                expect(actual) == expected
                            }
                        }
                    }
                }
                
                describe("setupContactUsButton") {
                    // having issues with faking NSAttributedString
//                    it("has the right title") {
//                        let actual = subject.contactUsButton.title(for: .normal)
//                        let expected = fakeViewModel.contactUsButtonText.string
//
//                        expect(actual) == expected
//                    }
                    
                    it("has the right title font") {
                        let actual = subject.contactUsButton.titleLabel?.font
                        let expected = UIFont(name: MavenFonts.latoMedium.rawValue, size: 14)
                        
                        expect(actual) == expected
                    }
                    
                    it("has the right height") {
                        let actual = subject.contactUsButton.frame.height
                        let expected: CGFloat = 25
                        
                        expect(actual) == expected
                    }
                }
                
                describe("setupCloseButton") {
                    it("calls mavenImage's fromFile method with the right case") {
                        let actual = fakemavenImage.fromFileCapturedImageNamedParam[1]
                        let expected = MavenImage.ImageName3.arrowLeftDark
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right image for normal state") {
                        let actual = subject.closeButton.image(for: .normal)?.pngData()
                        let expected = fakemavenImage.fromFileStubReturn?.pngData()
                        
                        expect(actual) == expected
                    }
                    
                    it("calls mavenImage's fromFile method with the right case") {
                        let actual = fakemavenImage.fromFileCapturedImageNamedParam[2]
                        let expected = MavenImage.ImageName3.arrowLeftHighlighted
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right image for highlighted state") {
                        let actual = subject.closeButton.image(for: .highlighted)?.pngData()
                        let expected = fakemavenImage.fromFileStubReturn?.pngData()
                        
                        expect(actual) == expected
                    }
                }
            }
        }
        
        // MARK: - Callbacks
        
        describe("Callbacks") {
//            describe("closeButtonTapped") {
//                beforeEach {
//                    subject.closeButtonTapped(Any.self)
//                }
//
//                it("calls the controller presenter's dismiss method") {
//                    let actual = fakeControllerPresenter.dismissCalled
//
//                    expect(actual).to(beTrue())
//                }
//            }
            
            describe("howItWorksButtonTapped") {
                beforeEach {
                    fakeViewModel.stubHowItWorksURL = URLFactory.stubURL()
                    subject.howItWorksButtonTapped(Any.self)
                }
                
                it("presents the right view controller") {
                    let actual = fakeControllerPresenter.capturedPresentedController
                    let expected = MavenSFSafariViewController.self
                    
                    expect(actual).to(beAnInstanceOf(expected))
                }
                
                it("inits MavenSFSafariViewController with the right url") {
                    let capturedVC = fakeControllerPresenter.capturedPresentedController as? MavenSFSafariViewController
                    
                    let actual = capturedVC?.url
                    let expected = fakeViewModel.stubHowItWorksURL
                    
                    expect(actual) == expected
                }
            }
            
            describe("contactUsButtonTapped") {
                beforeEach {
                    fakeViewModel.stubContactUsURL = URLFactory.stubURL()
                    subject.contactUsButtonTapped(Any.self)
                }
                
                it("presents the right view controller") {
                    let actual = fakeControllerPresenter.capturedPresentedController
                    let expected = MavenSFSafariViewController.self
                    
                    expect(actual).to(beAnInstanceOf(expected))
                }
                
                it("inits MavenSFSafariViewController with the right url") {
                    let capturedVC = fakeControllerPresenter.capturedPresentedController as? MavenSFSafariViewController
                    
                    let actual = capturedVC?.url
                    let expected = fakeViewModel.stubContactUsURL
                    
                    expect(actual) == expected
                }
                
                // Gonna have to assume the alert works since it's not really possible to test.
            }
        }
        
        // MARK: - MFMailComposeViewControllerDelegate
        
        describe("MFMailComposeViewControllerDelegate") {
            describe("mailComposeController(:didFinishWith:error:)") {
                context("no error") {
                    beforeEach {
                        let fakeMFMailComposeVC = MFMailComposeViewController()
                        let fakeResult = MFMailComposeResult(rawValue: 2) // 2 is email sent
                        subject.mailComposeController(
                            fakeMFMailComposeVC,
                            didFinishWith: fakeResult!,
                            error: nil)
                    }
                    it("calls the controller presenter's dismiss func") {
                        let actual = fakeControllerPresenter.dismissCalled
                        
                        expect(actual).to(beTrue())
                    }
                }
                
                context("error") {
                    beforeEach {
                        let fakeMFMailComposeVC = MFMailComposeViewController()
                        let fakeResult = MFMailComposeResult(rawValue: 3) // 3 is email failed
                        let fakeError = FakeError.fakeError
                        subject.mailComposeController(
                            fakeMFMailComposeVC,
                            didFinishWith: fakeResult!,
                            error: fakeError)
                    }
                    it("calls the controller presenter's dismiss func") {
                        let actual = fakeControllerPresenter.dismissCalled
                        
                        expect(actual).to(beTrue())
                    }
                }
            }
        }
    }
}

class FakeHelpViewModel: HelpViewModelProtocol {
    var stubTitleText: String?

    var titleText: String {
        stubTitleText ?? "fakeTitleText"
    }
    
    var stubHowItWorksButtonTitle: String?

    var howItWorksButtonTitle: String {
        stubHowItWorksButtonTitle ?? "fakeHowItWorksButtonTitle"
    }
    
    var contactUsButtonText: NSAttributedString {
        return NSAttributedString(string: "fakeContactUsButtonText")
    }
    
    var stubHowItWorksURL: URL?

    var howItWorksURL: URL? {
        stubHowItWorksURL
    }
    
    var stubContactUsURL: URL?

    var contactUsURL: URL? {
        stubContactUsURL
    }

    var emailAliases: [String] = ["fakeEmailAliases"]
    
    var emailAlertTitle: String = "fakeEmailAlertTitle"
    
    var emailAlertMessage: String = "fakeEmailAlertMessage"

    var colors: MavenColorsProtocol = FakeMavenColors()
}
