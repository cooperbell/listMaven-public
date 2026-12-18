//import Quick
//import Nimble
//
//@testable import listMaven
//
//class OnboardingSubmitInfoViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: OnboardingSubmitInfoViewModel!
//        var fakeMavenUserDefaults: FakeMavenUserDefaults!
//        var fakeViewControllerDelegate: FakeOnboardingSubmitInfoViewModelViewControllerDelegate!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            fakeMavenUserDefaults = FakeMavenUserDefaults()
//            fakeViewControllerDelegate = FakeOnboardingSubmitInfoViewModelViewControllerDelegate()
//            fakeMavenColors = FakeMavenColors()
//        }
//        
//        describe("Public Properties") {
//            describe("titleText") {
//                context("enterName context") {
//                    beforeEach {
//                        subject = OnboardingSubmitInfoViewModel(context: .enterName)
//                    }
//                    
//                    it("returns the right string") {
//                        let actual = subject.titleText
//                        let expected = "What is your first name?"
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("enterListName context") {
//                    beforeEach {
//                        subject = OnboardingSubmitInfoViewModel(context: .enterListName)
//                    }
//                    
//                    it("returns the right string") {
//                        let actual = subject.titleText
//                        let expected = "Give your first list a name"
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//            
//            describe("textfieldPlaceholderText") {
//                context("enterName context") {
//                    var actualString: NSAttributedString!
//
//                    beforeEach {
//                        fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                        subject = OnboardingSubmitInfoViewModel(context: .enterName)
//                        subject.colors = fakeMavenColors
//                        
//                        actualString = subject.textfieldPlaceholderText
//                    }
//                    
//                    it("returns the right string") {
//                        let actual = subject.textfieldPlaceholderText
//                        let expected = NSAttributedString(
//                            string: "First Name",
//                            attributes: [.foregroundColor: fakeMavenColors.getStubReturn])
//                        
//                        
//                        expect(actual.isEqual(to: expected)).to(beTrue())
//                    }
//                    
//                    it("calls the MavenColors' get method with the right case") {
//                        let actual = fakeMavenColors.getCapturedColorParam[0]
//                        let expected = MavenColor.labelSecondary
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("enterListName context") {
//                    beforeEach {
//                        subject = OnboardingSubmitInfoViewModel(context: .enterListName)
//                    }
//                    
//                    it("returns the right string") {
//                        let actual = subject.textfieldPlaceholderText
//                        let expected = NSAttributedString(
//                            string: "List Name",
//                            attributes: [.foregroundColor: UIColor.mavenGrayDark])
//                        
//                        
//                        expect(actual.isEqual(to: expected)).to(beTrue())
//                    }
//                }
//            }
//            
//            describe("actionButtonTitleText") {
//                context("enterName context") {
//                    beforeEach {
//                        subject = OnboardingSubmitInfoViewModel(context: .enterName)
//                    }
//                    
//                    it("returns the right string") {
//                        let actual = subject.actionButtonTitleText
//                        let expected = "Submit"
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("enterListName context") {
//                    beforeEach {
//                        subject = OnboardingSubmitInfoViewModel(context: .enterListName)
//                    }
//                    
//                    it("returns the right string") {
//                        let actual = subject.actionButtonTitleText
//                        let expected = "Submit"
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//        
//        describe("Public Methods") {
//            describe("getOnboardingSubmitInfoViewModel(forContext:)") {
//                beforeEach {
//                    subject = OnboardingSubmitInfoViewModel(context: .enterName)
//                }
//                
//                it("returns a view model of the right kind") {
//                    let actual = subject.getOnboardingSubmitInfoViewModel(forContext: .enterName)
//                    let expected = OnboardingSubmitInfoViewModel.self
//                    
//                    expect(actual).to(beAKindOf(expected))
//                }
//            }
//            
//            describe("actionButtonTapped()") {
//                context("enterName context") {
//                    let fakeTextFieldText = "fakeTextFieldText"
//                    beforeEach {
//                        subject = OnboardingSubmitInfoViewModel(context: .enterName)
//                        subject.mavenUserDefaults = fakeMavenUserDefaults
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        fakeViewControllerDelegate.getTextFieldTextStubReturn = fakeTextFieldText
//                        
//                        subject.actionButtonTapped()
//                    }
//                    
//                    it("calls the mavenUserDefaults' setObject with the right value") {
//                        let actual = fakeMavenUserDefaults.setObjectCapturedValueParam as? String
//                        let expected = fakeTextFieldText
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the mavenUserDefaults' setObject with the right key") {
//                        let actual = fakeMavenUserDefaults.setObjectCapturedWithKeyParam
//                        let expected = MavenUserDefaults.Key.userName
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the viewControllerDelegate's getTextFieldText method") {
//                        let actual = fakeViewControllerDelegate.getTextFieldTextCalled
//                        
//                        expect(actual).to(beTrue())
//                    }
//                
//                    it("calls the viewControllerDelegate's navigateToEnterListNameView method") {
//                        let actual = fakeViewControllerDelegate.navigateToEnterListNameViewCalled
//                        
//                        expect(actual).to(beTrue())
//                    }
//                }
//            }
//            
//            describe("skipButtonTapped()") {
//                context("enterName context") {
//                    beforeEach {
//                        subject = OnboardingSubmitInfoViewModel(context: .enterName)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        
//                        subject.skipButtonTapped()
//                    }
//                    
//                    it("calls the viewControllerDelegate's navigateToEnterListNameView method") {
//                        let actual = fakeViewControllerDelegate.navigateToEnterListNameViewCalled
//                        
//                        expect(actual).to(beTrue())
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeOnboardingSubmitInfoViewModelViewControllerDelegate: OnboardingSubmitInfoViewModelViewControllerDelegate {
//    var getTextFieldTextCalled = false
//    var getTextFieldTextStubReturn: String?
//
//    func onboardingSubmitInfoViewModelGetTextFieldText(
//        _ onboardingSubmitInfoViewModel: OnboardingSubmitInfoViewModelProtocol
//    ) -> String? {
//        getTextFieldTextCalled = true
//        return getTextFieldTextStubReturn
//    }
//    
//    var navigateToEnterListNameViewCalled = false
//
//    func onboardingSubmitInfoViewModelNavigateToEnterListNameView(
//        _ onboardingSubmitInfoViewModel: OnboardingSubmitInfoViewModelProtocol
//    ) {
//        navigateToEnterListNameViewCalled = true
//    }
//}
