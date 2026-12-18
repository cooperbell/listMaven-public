//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ProfileNameTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: ProfileNameTableViewCell!
//        var fakeViewModel: FakeProfileNameTableViewCellViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = ProfileNameTableViewCell.newInstance()
//            fakeViewModel = FakeProfileNameTableViewCellViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//        }
//        
//        // MARK: - Lifecycle methods
//        
//        describe("awakeFromNib") {
//            it("sets the right selection style") {
//                let actual = subject.selectionStyle
//                let expected = UITableViewCell.SelectionStyle.none
//                
//                expect(actual) == expected
//            }
//        }
//        
//        // MARK: - setCellUI
//        
//        describe("viewModel didSet") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("view styling") {
//                describe("bottomSeparatorView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.separator
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.bottomSeparatorView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("cellBackgroundView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[1]
//                            let expected = MavenColor.backgroundSecondary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.cellBackgroundView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    it("sets the right corner radius") {
//                        let actual = subject.cellBackgroundView.layer.cornerRadius
//                        let expected: CGFloat = MavenConstants.cornerRadiusDefault
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("shadow properties") {
//                        describe("theme") {
//                            context("light") {
//                                beforeEach {
//                                    fakeMavenTheme.theme = .light
//                                    subject.viewModel = fakeViewModel
//                                }
//                                
//                                it("sets the right color") {
//                                    let actual = subject.cellBackgroundView.layer.shadowColor
//                                    let expected = UIColor.shadowGray2.cgColor
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right radius") {
//                                    let actual = subject.cellBackgroundView.layer.shadowRadius
//                                    let expected: CGFloat = 6
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right opacity") {
//                                    let actual = subject.cellBackgroundView.layer.shadowOpacity
//                                    let expected: Float = 1
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                            
//                            context("dark") {
//                                beforeEach {
//                                    fakeMavenTheme.theme = .dark
//                                    subject.viewModel = fakeViewModel
//                                }
//                                
//                                it("sets the right opacity") {
//                                    let actual = subject.cellBackgroundView.layer.shadowOpacity
//                                    let expected: Float = 0
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                }
//            }
//            
//            describe("setCellUI") {
//                describe("titleLabel") {
//                    it("has the right font") {
//                        let actual = subject.titleLabel.font
//                        let expected = UIFont(name: MavenFonts.latoMedium.rawValue, size: 14)
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("text color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[2]
//                            let expected = MavenColor.labelPrimary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.titleLabel.textColor.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("nameTextField") {
//                    it("assigns the textfield's delegate to the table view cell") {
//                        let actual = subject.nameTextField.delegate
//                        let expected = subject
//                        
//                        expect(actual) === expected
//                    }
//                    
//                    it("sets the right placeholder") {
//                        let actual = subject.nameTextField.placeholder
//                        let expected = fakeViewModel.textFieldPlaceholder
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right name text") {
//                        let actual = subject.nameTextField.text
//                        let expected = fakeViewModel.nameTextfieldText
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("has the right font") {
//                        let actual = subject.nameTextField.font
//                        let expected = UIFont(name: MavenFonts.latoMedium.rawValue, size: 16)
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("text color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[3]
//                            let expected = MavenColor.labelPrimary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.nameTextField.textColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
//        
//        // MARK: - UITextFieldDelegate
//        
//        describe("UITextFieldDelegate") {
//            describe("textFieldShouldEndEditing") {
//                beforeEach {
//                    subject.viewModel = fakeViewModel
//                }
//                
//                let fakeTextfieldText = "fakeText"
//                var returnValue: Bool!
//                beforeEach {
//                    subject.nameTextField.text = fakeTextfieldText
//                    returnValue = subject.textFieldShouldEndEditing(subject.nameTextField)
//                }
//                
//                it("returns the right value") {
//                    let actual = returnValue
//                    
//                    expect(actual).to(beTrue())
//                }
//                
//                it("resigns the text field as the first responder") {
//                    let actual = subject.nameTextField.isFirstResponder
//                    
//                    expect(actual).to(beFalse())
//                }
//                
//                it("calls the view model's textfieldDidEndEditing with the right text param") {
//                    let actual = fakeViewModel.textfieldDidEndEditingCapturedWithTextParam
//                    let expected = fakeTextfieldText
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("textFieldShouldReturn") {
//                var returnValue: Bool!
//                beforeEach {
//                    returnValue = subject.textFieldShouldReturn(subject.nameTextField)
//                }
//                
//                it("returns the right value") {
//                    let actual = returnValue
//                    
//                    expect(actual).to(beTrue())
//                }
//                
//                it("resigns the text field as the first responder") {
//                    let actual = subject.nameTextField.isFirstResponder
//                    
//                    expect(actual).to(beFalse())
//                }
//            }
//        }
//    }
//}
//
//class FakeProfileNameTableViewCellViewModel: ProfileNameTableViewCellViewModelProtocol {
//    var stubTitleText: String?
//
//    var titleText: String {
//        stubTitleText ?? ""
//    }
//    
//    var nameTextfieldText: String = "fakeName"
//    
//    var textFieldPlaceholder: String = "fakeTextFieldPlaceholder"
//    
//    var maskedCorners: MaskedCorners?
//
//    var delegate: ProfileNameTableViewCellViewModelDelegate?
//    
//    var textfieldDidEndEditingCapturedWithTextParam: String?
//    
//    func textfieldDidEndEditing(withText text: String?) {
//        textfieldDidEndEditingCapturedWithTextParam = text
//    }
//}
