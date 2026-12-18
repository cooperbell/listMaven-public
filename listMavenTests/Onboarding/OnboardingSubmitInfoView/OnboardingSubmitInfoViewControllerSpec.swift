//import Quick
//import Nimble
//
//@testable import listMaven
//
//class OnboardingSubmitInfoViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: OnboardingSubmitInfoViewController!
//        var fakeViewModel: FakeOnboardingSubmitInfoViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "OnboardingSubmitInfoView",
//                bundle: nil)
//            
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "OnboardingSubmitInfoView")
//                as? OnboardingSubmitInfoViewController
//            
//            fakeViewModel = FakeOnboardingSubmitInfoViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.viewModel = fakeViewModel
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//            
//                        
//            subject.loadViewIfNeeded()
//        }
//        
//        describe("viewDidLoad") {
//            beforeEach {
//                fakeViewModel.stubTitleText = "fakeTitleText"
//                fakeViewModel.stubTextfieldPlaceholderText = NSAttributedString(string: "fakeString")
//                fakeViewModel.stubActionButtonTitleText = "fakeActionButtonTitleText"
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//
//                subject.viewDidLoad()
//            }
//            
//            describe("setup") {
//                it("assigns the view model's viewControllerDelegate to the subject") {
//                    let actual = fakeViewModel.viewControllerDelegate
//                    let expected = subject
//                    
//                    expect(actual) === expected
//                }
//                
//                describe("subview styling") {
//                    describe("view") {
//                        describe("background color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[0]
//                                let expected = MavenColor.backgroundPrimary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.view.backgroundColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                    
//                    describe("stylizeTextfieldUnderlineView") {
//                        describe("background color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[1]
//                                let expected = MavenColor.labelSecondary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.textfieldUnderlineView.backgroundColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("applies the max corner radius") {
//                            let actual = subject.textfieldUnderlineView.layer.cornerRadius
//                            let expected: CGFloat = subject.textfieldUnderlineView.frame.height / 2
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("stylizeActionButton") {
//                        describe("titleColor") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[2]
//                                let expected = MavenColor.labelPrimaryReversed
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.actionButton.titleColor(for: .normal)?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("sets the right font") {
//                            let actual = subject.actionButton.titleLabel?.font
//                            let expected = UIFont(name: MavenFonts.latoSemiBold.rawValue, size: 16)
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("applies the right corner radius") {
//                            let actual = subject.actionButton.layer.cornerRadius
//                            let expected: CGFloat = 15
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("subview setup") {
//                    describe("titleLabel") {
//                        describe("textColor") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[3]
//                                let expected = MavenColor.labelPrimary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.titleLabel.textColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("sets the right text") {
//                            let actual = subject.titleLabel.text
//                            let expected = fakeViewModel.stubTitleText
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("textfield") {
//                        it("sets the right attributedPlaceholder") {
//                            let actual = subject.textfield.attributedPlaceholder
//                            let expected = fakeViewModel.stubTextfieldPlaceholderText
//                            
//                            expect(actual?.isEqual(to: expected!)).to(beTrue())
//                        }
//                        
//                        describe("textColor") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[4]
//                                let expected = MavenColor.labelPrimary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.textfield.textColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        
//                        it("assigns the delegate to the subject") {
//                            let actual = subject.textfield.delegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                    }
//                    
//                    describe("actionButton") {
//                        it("disables the action button") {
//                            let actual = subject.actionButton.isEnabled
//                            
//                            expect(actual).to(beFalse())
//                        }
//                        
//                        describe("background color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[5]
//                                let expected = MavenColor.disabled
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.actionButton.backgroundColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("sets the right title") {
//                            let actual = subject.actionButton.title(for: .normal)
//                            let expected = fakeViewModel.stubActionButtonTitleText
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
//        
//        describe("callbacks") {
//            describe("skipButtonTapped(_:)") {
//                beforeEach {
//                    subject.skipButtonTapped(Any.self)
//                }
//                
//                it("calls the viewModel's skipButtonTapped method") {
//                    let actual = fakeViewModel.skipButtonTappedCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//            
//            describe("actionButtonTapped(_:)") {
//                beforeEach {
//                    subject.actionButtonTapped(Any.self)
//                }
//                
//                it("calls the viewModel's actionButtonTapped method") {
//                    let actual = fakeViewModel.actionButtonTappedCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//            
//            describe("textFieldDidChange(_:)") {
//                context("textfield text is non-empty") {
//                    beforeEach {
//                        subject.textfield.text = "fakeText"
//                        subject.textFieldDidChange(subject.textfield)
//                    }
//                    
//                    it("enables the action button") {
//                        let actual = subject.actionButton.isEnabled
//                        
//                        expect(actual).to(beTrue())
//                    }
//                    
//                    it("sets the right background color") {
//                        let actual = subject.actionButton.backgroundColor?.cgColor
//                        let expected = UIColor.mavenGreen.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("textfield text is empty") {
//                    beforeEach {
//                        subject.textfield.text = ""
//                        subject.textFieldDidChange(subject.textfield)
//                    }
//                    
//                    it("disables the action button") {
//                        let actual = subject.actionButton.isEnabled
//                        
//                        expect(actual).to(beFalse())
//                    }
//                    
////                    it("sets the right background color") {
////                        let actual = subject.actionButton.backgroundColor?.cgColor
////                        let expected = UIColor.disabledGray.cgColor
////                        
////                        expect(actual) == expected
////                    }
//                }
//            }
//        }
//        
//        describe("OnboardingSubmitInfoViewModelViewControllerDelegate") {
//            var returnedValue: String?
//            
//            beforeEach {
//                subject.textfield.text = "fakeTextfieldText"
//                returnedValue = subject.onboardingSubmitInfoViewModelGetTextFieldText(FakeOnboardingSubmitInfoViewModel())
//            }
//            
//            it("returns the right string") {
//                let actual = returnedValue
//                let expected = subject.textfield.text
//                
//                expect(actual) == expected
//            }
//        }
//    }
//}
//
//class FakeOnboardingSubmitInfoViewModel: OnboardingSubmitInfoViewModelProtocol {
//    var stubTitleText: String?
//
//    var titleText: String {
//        stubTitleText ?? ""
//    }
//    
//    var stubTextfieldPlaceholderText: NSAttributedString?
//
//    var textfieldPlaceholderText: NSAttributedString {
//        stubTextfieldPlaceholderText ?? NSAttributedString(string: "")
//    }
//    
//    var stubActionButtonTitleText: String?
//
//    var actionButtonTitleText: String {
//        stubActionButtonTitleText ?? ""
//    }
//    
//    var mavenUserDefaults: MavenUserDefaultsProtocol = FakeMavenUserDefaults()
//    
//    var viewControllerDelegate: OnboardingSubmitInfoViewModelViewControllerDelegate?
//    
//    var getOnboardingSubmitInfoViewModelCapturedContextParam: OnboardingSubmitInfoContext?
//    var getOnboardingSubmitInfoViewModelStubReturn: OnboardingSubmitInfoViewModelProtocol?
//
//    func getOnboardingSubmitInfoViewModel(
//        forContext context: OnboardingSubmitInfoContext
//    ) -> OnboardingSubmitInfoViewModelProtocol {
//        getOnboardingSubmitInfoViewModelCapturedContextParam = context
//        return
//            getOnboardingSubmitInfoViewModelStubReturn ??
//            FakeOnboardingSubmitInfoViewModel()
//    }
//    
//    var actionButtonTappedCalled = false
//
//    func actionButtonTapped() {
//        actionButtonTappedCalled = true
//    }
//    
//    var skipButtonTappedCalled = false
//
//    func skipButtonTapped() {
//        skipButtonTappedCalled = true
//    }
//    
//    
//}
