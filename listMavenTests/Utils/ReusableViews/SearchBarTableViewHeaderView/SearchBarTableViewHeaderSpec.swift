//import Quick
//import Nimble
//
//@testable import listMaven
//
//class SearchBarTableViewHeaderSpec: QuickSpec {
//    override func spec() {
//        var subject: SearchBarTableViewHeader!
//        var fakeViewModel: FakeSearchBarTableViewHeaderViewModel!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeTheme: FakeMavenTheme!
//        var fakeColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = SearchBarTableViewHeader.newInstance()
//            
//            fakeViewModel = FakeSearchBarTableViewHeaderViewModel()
//            fakeMavenImage = FakeMavenImage()
//            fakeTheme = FakeMavenTheme()
//            fakeColors = FakeMavenColors()
//            
//            subject.mavenImage = fakeMavenImage
//            subject.theme = fakeTheme
//            subject.colors = fakeColors
//        }
//        
//        describe("settings the view model") {
//            beforeEach {
//                fakeColors.getStubReturn = ColorFactory.fakeColor
//                fakeMavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                fakeViewModel.stubTextfieldPlaceholder = NSAttributedString(string: "fakeString")
//                fakeViewModel.horizontalConstraint = 44
//                fakeViewModel.initialText = "fakeInitialText"
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("view styling") {
//                describe("tint color") {
//                    it("calls the color's get method with the right MavenColor") {
//                        let actual = fakeColors.getCapturedColorParam[0]
//                        let expected = MavenColor.cardBackgroundView
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right color") {
//                        let actual = subject.tintColor.cgColor
//                        let expected = fakeColors.getStubReturn?.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("cellBackgroundView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeColors.getCapturedColorParam[1]
//                            let expected = MavenColor.backgroundSecondary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.cellBackgroundView.backgroundColor?.cgColor
//                            let expected = fakeColors.getStubReturn?.cgColor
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
//                    it("masks the right corners") {
//                        let actual = subject.cellBackgroundView.layer.maskedCorners
//                        let expected = MaskedCorners.all.rawValue
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("shadow properties") {
//                        it("sets the right color") {
//                            let actual = subject.cellBackgroundView.layer.shadowColor
//                            let expected = UIColor.shadowGray2.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right radius") {
//                            let actual = subject.cellBackgroundView.layer.shadowRadius
//                            let expected: CGFloat = 6
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right opacity") {
//                            let actual = subject.cellBackgroundView.layer.shadowOpacity
//                            let expected: Float = 1
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("horizontal constraints") {
//                        it("sets the right value on the leadingConstraint's constant") {
//                            let actual = subject.leadingConstraint.constant
//                            let expected = fakeViewModel.horizontalConstraint
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right value on the trailingConstraint's constant") {
//                            let actual = subject.trailingConstraint.constant
//                            let expected = fakeViewModel.horizontalConstraint
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//            
//            describe("setCellUI") {
//                describe("textfield setup") {
//                    it("assigns the textfield's delegate to the subject") {
//                        let actual = subject.textfield.delegate
//                        let expected = subject
//                        
//                        expect(actual) === expected
//                    }
//                    
//                    it("sets the right text") {
//                        let actual = subject.textfield.text
//                        
//                        expect(actual) == fakeViewModel.initialText
//                    }
//                    
//                    describe("text color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeColors.getCapturedColorParam[2]
//                            let expected = MavenColor.labelPrimary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.textfield.textColor?.cgColor
//                            let expected = fakeColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    it("sets the right returnKeyType") {
//                        let actual = subject.textfield.returnKeyType
//                        let expected = UIReturnKeyType.done
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right autocapitalizationType") {
//                        let actual = subject.textfield.autocapitalizationType
//                        let expected = UITextAutocapitalizationType.sentences
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right placeholder") {
//                        let actual = subject.textfield.attributedPlaceholder
//                        let expected = fakeViewModel.stubTextfieldPlaceholder
//                        
//                        expect(actual?.isEqual(to: expected!)).to(beTrue())
//                    }
//                }
//                
////                describe("supportingImageView") {
////                    context("viewModel's supportingImageName property does exist") {
////                        beforeEach {
////                            fakeViewModel.stubSupportingImageName = .testImage
////                            subject.viewModel = fakeViewModel
////                        }
////                        
////                        it("calls MavenImage's fromFile method with the right ImageName") {
////                            let actual = fakeMavenImage.fromFileCapturedImageNamedParam[0]
////                            let expected = fakeViewModel.supportingImageName
////
////                            expect(actual) == expected
////                        }
////
////                        it("sets the right image") {
////                            let actual = subject.supportingImageView.image?.pngData()
////                            let expected = fakeMavenImage.fromFileStubReturn?.pngData()
////
////                            expect(actual) == expected
////                        }
////                    }
////                    
////                    context("viewModel's supportingImageName property does exist") {
////                        beforeEach {
////                            fakeViewModel.stubSupportingImageName = nil
////                            subject.viewModel = fakeViewModel
////                        }
////                        
////                        it("hides the supportingImageView") {
////                            let actual = subject.supportingImageView.isHidden
////                            
////                            expect(actual).to(beTrue())
////                        }
////                    }
////                }
//                
//                describe("BackgroundViewTapGesture") {
//                    it("adds a tap gesture recognizer to the cell background view") {
//                        let actual = subject
//                            .cellBackgroundView
//                            .gestureRecognizers?
//                            .contains { $0.isKind(of: UITapGestureRecognizer.self) }
//                        
//                        expect(actual).to(beTrue())
//                    }
//                }
//            }
//            
//            describe("Callbacks") {
//                describe("textFieldDidChange(_:)") {
//                    beforeEach {
//                        subject.textfield.text = "fakeText"
//                        subject.textFieldDidChange(subject.textfield)
//                    }
//                    
//                    it("calls the view model's textFieldUpdatedText method with the right text") {
//                        let actual = fakeViewModel.textfieldUpdatedTextCapturedTextParam
//                        let expected = subject.textfield.text
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeSearchBarTableViewHeaderViewModel: SearchBarTableViewHeaderViewModelProtocol {
//    var initialText: String?
//    
//    var stubTextfieldPlaceholder: NSAttributedString?
//
//    var textfieldPlaceholder: NSAttributedString {
//        stubTextfieldPlaceholder ?? NSAttributedString(string: "")
//    }
//    
//    var stubSupportingImageName: ImageName?
//
//    var supportingImageName: ImageName? {
//        stubSupportingImageName
//    }
//    
//    var horizontalConstraint: CGFloat = 5
//
//    var theme: MavenThemeProtocol = FakeMavenTheme()
//    
//    var colors: MavenColorsProtocol = FakeMavenColors()
//    
//    var delegate: SearchBarTableViewHeaderViewModelDelegate?
//
//    var textfieldUpdatedTextCapturedTextParam: String?
//
//    func textfieldUpdatedText(_ text: String) {
//        textfieldUpdatedTextCapturedTextParam = text
//    }
//}
