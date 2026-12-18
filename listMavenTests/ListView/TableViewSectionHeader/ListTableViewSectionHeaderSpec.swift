//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListTableViewSectionHeaderSpec: QuickSpec {
//    override func spec() {
//        var subject: ListTableViewSectionHeader!
//        var fakeViewModel: FakeListTableViewSectionHeaderViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        var fakeMavenImage: FakeMavenImage!
//        
//        beforeEach {
//            fakeViewModel = FakeListTableViewSectionHeaderViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            fakeMavenImage = FakeMavenImage()
//            
//            subject = ListTableViewSectionHeader.newInstance()
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//            subject.mavenImage = fakeMavenImage
//        }
//        
//        describe("setting the view model") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeMavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                fakeViewModel.titleText = "fakeTitleText"
//                fakeViewModel.categoryImageName = .testImage
//                fakeViewModel.stubCollapseArrowImageName = .testImage
//                
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("cell styling") {
//                describe("tint color") {
//                    it("calls the MavenColors' get method with the right case") {
//                        let actual = fakeMavenColors.getCapturedColorParam[0]
//                        let expected = MavenColor.backgroundPrimary
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right color") {
//                        let actual = subject.tintColor.cgColor
//                        let expected = fakeMavenColors.getStubReturn?.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("separatorView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[1]
//                            let expected = MavenColor.separator
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.separatorView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("contentBackgroundView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[2]
//                            let expected = MavenColor.backgroundSecondary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.contentBackgroundView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    it("sets the right corner radius") {
//                        let actual = subject.contentBackgroundView.layer.cornerRadius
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
//                                    let actual = subject.contentBackgroundView.layer.shadowColor
//                                    let expected = UIColor.shadowGray2.cgColor
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right radius") {
//                                    let actual = subject.contentBackgroundView.layer.shadowRadius
//                                    let expected: CGFloat = 3
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right opacity") {
//                                    let actual = subject.contentBackgroundView.layer.shadowOpacity
//                                    let expected: Float = 0.25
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
//                                    let actual = subject.contentBackgroundView.layer.shadowOpacity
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
//                    it("sets the right text") {
//                        let actual = subject.titleLabel.text
//                        let expected = fakeViewModel.titleText
//
//                        expect(actual) == expected
//                    }
//                    
//                    describe("text color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            guard fakeMavenColors.getCapturedColorParam.indices.contains(3) else {
//                                fail("fakeMavenColors does not contain expected index")
//                                return
//                            }
//
//                            let actual = fakeMavenColors.getCapturedColorParam[3]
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
//                describe("categoryTypeImageView") {
//                    it("calls the MavenImage's fromFile method with the right ImageName") {
//                        let actual = fakeMavenImage.fromFileCapturedImageNamedParam[0]
//                        let expected = fakeViewModel.categoryImageName
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right image") {
//                        let actual = subject.categoryTypeImageView.image?.pngData()
//                        let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("collapseArrowImageView") {
//                    it("calls the MavenImage's fromFile method with the right ImageName") {
//                        let actual = fakeMavenImage.fromFileCapturedImageNamedParam[1]
//                        let expected = fakeViewModel.stubCollapseArrowImageName
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right image") {
//                        let actual = subject.collapseArrowImageView.image?.pngData()
//                        let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("buttons") {
//                    describe("options") {
//                        describe("view model's showAddButton property value") {
//                            context("true") {
//                                beforeEach {
//                                    fakeViewModel.showOptionsButton = true
//                                    subject.viewModel = fakeViewModel
//                                }
//                                
//                                it("calls the MavenImage's fromFile method with the right ImageName") {
//                                    let actual = fakeMavenImage.fromFileCapturedImageNamedParam[4]
//                                    let expected = ImageName.moreHorizontalBlueGray
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("does not hide the button") {
//                                    let actual = subject.optionsButton.isHidden
//                                    
//                                    expect(actual).to(beFalse())
//                                }
//                            }
//                            
//                            context("false") {
//                                beforeEach {
//                                    fakeViewModel.showOptionsButton = false
//                                    subject.viewModel = fakeViewModel
//                                }
//                                
//                                it("hides the button") {
//                                    let actual = subject.optionsButton.isHidden
//                                    
//                                    expect(actual).to(beTrue())
//                                }
//                            }
//                        }
//                    }
//                }
//                
//                describe("corner masking") {
//                    context("top") {
//                        beforeEach {
//                            fakeViewModel.stubMaskedCorners = .top
//                            
//                            subject.viewModel = fakeViewModel
//                        }
//                        it("masks the right corners") {
//                            let actual = subject.contentBackgroundView.layer.maskedCorners
//                            let expected = MaskedCorners.top.rawValue
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right constant on the contentBackgroundViewBottomConstraint") {
//                            let actual = subject.contentBackgroundViewBottomConstraint.constant
//                            let expected: CGFloat = 0
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("shows the separatorView") {
//                            let actual = subject.separatorView.isHidden
//                            
//                            expect(actual).to(beFalse())
//                        }
//                    }
//                    
//                    context("all") {
//                        beforeEach {
//                            fakeViewModel.stubMaskedCorners = .all
//                            
//                            subject.viewModel = fakeViewModel
//                        }
//                        it("masks the right corners") {
//                            let actual = subject.contentBackgroundView.layer.maskedCorners
//                            let expected = MaskedCorners.all.rawValue
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right constant on the contentBackgroundViewBottomConstraint") {
//                            let actual = subject.contentBackgroundViewBottomConstraint.constant
//                            let expected: CGFloat = 7.5
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("hides the separatorView") {
//                            let actual = subject.separatorView.isHidden
//                            
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                }
//            }
//
//            describe("gesture recognizers") {
//                describe("long press") {
//                    beforeEach {
//                        subject.viewModel = fakeViewModel
//                    }
//
//                    it("adds a long press gesture recognizer to the gestureRecognizerView") {
//                        let actual = subject.gestureRecognizerView.gestureRecognizers?[0]
//                        let expected = UILongPressGestureRecognizer.self
//
//                        expect(actual).to(beAnInstanceOf(expected))
//                    }
//                }
//                
//                describe("tap") {
//                    beforeEach {
//                        subject.viewModel = fakeViewModel
//                    }
//
//                    it("adds a tap gesture recognizer to the gestureRecognizerView") {
//                        let actual = subject.gestureRecognizerView.gestureRecognizers?[1]
//                        let expected = UITapGestureRecognizer.self
//
//                        expect(actual).to(beAnInstanceOf(expected))
//                    }
//                }
//            }
//        }
//        
//        describe("callbacks") {
//            describe("gestureViewLongPressed(_:)") {
//                context("state began") {
//                    beforeEach {
//                        let fakeUILongPressGestureRecognizer = UILongPressGestureRecognizer()
//                        fakeUILongPressGestureRecognizer.state = .began
//                        subject.viewModel = fakeViewModel
//                        subject.gestureViewLongPressed(gestureReconizer: fakeUILongPressGestureRecognizer)
//                    }
//                    
//                    it("calls the view model's gestureViewLongPressedCalled method") {
//                        let actual = fakeViewModel.gestureViewLongPressedCalled
//                        
//                        expect(actual).to(beTrue())
//                    }
//                }
//                context("state anything other than began") {
//                    beforeEach {
//                        let fakeUILongPressGestureRecognizer = UILongPressGestureRecognizer()
//                        fakeUILongPressGestureRecognizer.state = .ended
//                        subject.gestureViewLongPressed(gestureReconizer: fakeUILongPressGestureRecognizer)
//                    }
//                    
//                    it("does not call the view model's gestureViewLongPressedCalled method") {
//                        let actual = fakeViewModel.gestureViewLongPressedCalled
//                        
//                        expect(actual).to(beFalse())
//                    }
//                }
//            }
//            
//            describe("gestureViewTapped") {
//                beforeEach {
//                    subject.viewModel = fakeViewModel
//                    let fakeTapGestureRecognizer = UITapGestureRecognizer()
//                    subject.gestureViewTapped(gestureReconizer: fakeTapGestureRecognizer)
//                }
//                
//                it("calls the view model's gestureViewTapped method") {
//                    let actual = fakeViewModel?.gestureViewTappedCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//    }
//}
//
//class FakeListTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol {
//    var optionsButtonMenu: UIMenu = UIMenu()
//    
//    var titleText: String?
//    
//    var categoryImageName: ImageName = .testImage
//    
//    var stubCollapseArrowImageName: ImageName?
//
//    var collapseArrowImageName: ImageName {
//        stubCollapseArrowImageName ?? .testImage
//    }
//    
//    var stubMaskedCorners: MaskedCorners?
//
//    var maskedCorners: MaskedCorners  {
//        stubMaskedCorners ?? .all
//    }
//    
//    var mavenImage: MavenImageProtocol = FakeMavenImage()
//
//    var showOptionsButton: Bool = false
//    
//    var delegate: ListTableViewSectionHeaderViewModelDelegate?
//    
//    var addButtonTappedCalled = false
//
//    func optionsButtonTapped() {
//        addButtonTappedCalled = true
//    }
//
//    var gestureViewTappedCalled = false
//
//    func gestureViewTapped() {
//        gestureViewTappedCalled = true
//    }
//
//    var gestureViewLongPressedCalled = false
//
//    func gestureViewLongPressed() {
//        gestureViewLongPressedCalled = true
//    }
//}
