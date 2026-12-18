//import Quick
//import Nimble
//
//@testable import listMaven
//import Foundation
//
//class RecentItemTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: RecentItemTableViewCell!
//        var fakeViewModel: FakeRecentItemTableViewCellViewModel!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeTheme: FakeMavenTheme!
//        var fakeColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = RecentItemTableViewCell.newInstance()
//            
//            fakeViewModel = FakeRecentItemTableViewCellViewModel()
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
//                fakeViewModel.titleText = NSAttributedString(string: "fakeTitle")
//                
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("view styling") {
//                describe("cellBackgroundView") {
//                    describe("backgroundColor") {
//                        it("calls the color's get method with the right MavenColor") {
//                            let actual = fakeColors.getCapturedColorParam[0]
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
//                        
//                        describe("shadow properties") {
//                            it("sets the right color") {
//                                let actual = subject.cellBackgroundView.layer.shadowColor
//                                let expected = UIColor.shadowGray2.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right radius") {
//                                let actual = subject.cellBackgroundView.layer.shadowRadius
//                                let expected: CGFloat = 6
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right opacity") {
//                                let actual = subject.cellBackgroundView.layer.shadowOpacity
//                                let expected: Float = 1
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//                
//                describe("radioButtonBorderView") {
//                    it("sets the right background color") {
//                        let actual = subject.radioButtonBorderView.backgroundColor?.cgColor
//                        let expected = UIColor.clear.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right border width") {
//                        let actual = subject.radioButtonBorderView.layer.borderWidth
//                        let expected: CGFloat = 2
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("borderColor") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeColors.getCapturedColorParam[1]
//                            let expected = MavenColor.labelSecondary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.radioButtonBorderView.layer.borderColor
//                            let expected = fakeColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    it("sets the right corner radius") {
//                        let actual = subject.radioButtonBorderView.layer.cornerRadius
//                        let expected = subject.radioButtonBorderView.frame.height / 2
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("radioButtonFillerView") {
//                    describe("backgroundColor") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeColors.getCapturedColorParam[2]
//                            let expected = MavenColor.labelPrimary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.radioButtonFillerView.backgroundColor?.cgColor
//                            let expected = fakeColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    it("sets the right corner radius") {
//                        let actual = subject.radioButtonFillerView.layer.cornerRadius
//                        let expected = subject.radioButtonFillerView.frame.height / 2
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("separatorView") {
//                    describe("backgroundColor") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeColors.getCapturedColorParam[3]
//                            let expected = MavenColor.separator
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.separatorView.backgroundColor?.cgColor
//                            let expected = fakeColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//            
//            describe("setCellUI") {
//                describe("cellBackgroundView") {
//                    describe("viewModel's maskedCorners property") {
//                        context("top") {
//                            beforeEach {
//                                fakeViewModel.maskedCorners = .top
//                                
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("masks the right corners") {
//                                let actual = subject.cellBackgroundView.layer.maskedCorners
//                                let expected = MaskedCorners.top.rawValue
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right corner radius") {
//                                let actual = subject.cellBackgroundView.layer.cornerRadius
//                                let expected: CGFloat = MavenConstants.cornerRadiusDefault
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right value on the cellBackgroundViewTopConstraint's constant") {
//                                let actual = subject.cellBackgroundViewTopConstraint.constant
//                                let expected: CGFloat = 6
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right value on the cellBackgroundViewBottomConstraint's constant") {
//                                let actual = subject.cellBackgroundViewBottomConstraint.constant
//                                let expected: CGFloat = 0
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        context("bottom") {
//                            beforeEach {
//                                fakeViewModel.maskedCorners = .bottom
//                                
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("masks the right corners") {
//                                let actual = subject.cellBackgroundView.layer.maskedCorners
//                                let expected = MaskedCorners.bottom.rawValue
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right corner radius") {
//                                let actual = subject.cellBackgroundView.layer.cornerRadius
//                                let expected: CGFloat = MavenConstants.cornerRadiusDefault
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right value on the cellBackgroundViewTopConstraint's constant") {
//                                let actual = subject.cellBackgroundViewTopConstraint.constant
//                                let expected: CGFloat = 0
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right value on the cellBackgroundViewBottomConstraint's constant") {
//                                let actual = subject.cellBackgroundViewBottomConstraint.constant
//                                let expected: CGFloat = 6
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        context("all") {
//                            beforeEach {
//                                fakeViewModel.maskedCorners = .all
//                                
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("masks the right corners") {
//                                let actual = subject.cellBackgroundView.layer.maskedCorners
//                                let expected = MaskedCorners.all.rawValue
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right corner radius") {
//                                let actual = subject.cellBackgroundView.layer.cornerRadius
//                                let expected: CGFloat = MavenConstants.cornerRadiusDefault
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right value on the cellBackgroundViewTopConstraint's constant") {
//                                let actual = subject.cellBackgroundViewTopConstraint.constant
//                                let expected: CGFloat = 6
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right value on the cellBackgroundViewBottomConstraint's constant") {
//                                let actual = subject.cellBackgroundViewBottomConstraint.constant
//                                let expected: CGFloat = 6
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//                
//                describe("titleLabel") {
//                    it("sets the right attributed text") {
//                        let actual = subject.titleLabel.attributedText
//                        let expected = fakeViewModel.titleText
//                        
//                        expect(actual?.isEqual(to: expected)).to(beTrue())
//                    }
//                }
//                
//                describe("close button") {
//                    describe("image for state") {
//                        context("normal") {
//                            it("calls mavenImage's fromFile method with the right case") {
//                                let actual = fakeMavenImage.fromFileCapturedImageNamedParam[0]
//                                let expected = ImageName.closeBlueGray
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right image") {
//                                let actual = subject.removeButton.image(for: .normal)?.pngData()
//                                let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        context("highlighted") {
//                            it("calls mavenImage's fromFile method with the right case") {
//                                let actual = fakeMavenImage.fromFileCapturedImageNamedParam[1]
//                                let expected = ImageName.closeHighlighted
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right image") {
//                                let actual = subject.removeButton.image(for: .normal)?.pngData()
//                                let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//                
//                describe("separator visibility") {
//                    beforeEach {
//                        fakeViewModel.stubHideSeparator = true
//                        
//                        subject.viewModel = fakeViewModel
//                    }
//                    
//                    it("correctly sets the isHidden property") {
//                        let actual = subject.separatorView.isHidden
//                        let expected = fakeViewModel.hideSeparator
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("setupRadioButtonViewForFillState") {
//                    describe("viewModel's fillRadioButton property value") {
//                        context("true") {
//                            beforeEach {
//                                fakeColors.getCapturedColorParam = []
//                                fakeViewModel.stubFillRadioButton = true
//                                
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right constant on the radioButtonFillerViewWdithConstraint") {
//                                let actual = subject.radioButtonFillerViewWdithConstraint.constant
//                                let expected: CGFloat = 7
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            describe("borderColor") {
//                                it("calls the MavenColors' get method with the right case") {
//                                    let actual = fakeColors.getCapturedColorParam[4]
//                                    let expected = MavenColor.labelPrimary
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right color") {
//                                    let actual = subject.radioButtonBorderView.layer.borderColor
//                                    let expected = fakeColors.getStubReturn?.cgColor
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                        
//                        context("false") {
//                            beforeEach {
//                                fakeColors.getCapturedColorParam = []
//                                fakeViewModel.stubFillRadioButton = false
//                                
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right constant on the radioButtonFillerViewWdithConstraint") {
//                                let actual = subject.radioButtonFillerViewWdithConstraint.constant
//                                let expected: CGFloat = 0
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            describe("borderColor") {
//                                it("calls the MavenColors' get method with the right case") {
//                                    let actual = fakeColors.getCapturedColorParam[4]
//                                    let expected = MavenColor.labelSecondary
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right color") {
//                                    let actual = subject.radioButtonBorderView.layer.borderColor
//                                    let expected = fakeColors.getStubReturn?.cgColor
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                }
//            }
//        }
//        
//        describe("Callbacks") {
//            describe("removeButtonTapped(_:)") {
//                beforeEach {
//                    subject.viewModel = fakeViewModel
//                    
//                    subject.removeButtonTapped(Any.self)
//                }
//                
//                it("calls the view model's removeButtonTapped method") {
//                    let actual = fakeViewModel.removeButtonTappedCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//    }
//}
//
//class FakeRecentItemTableViewCellViewModel: RecentItemTableViewCellViewModelProtocol {
//    var titleText: NSAttributedString = NSAttributedString(string: "")
//    
//    var stubFillRadioButton: Bool?
//
//    var fillRadioButton: Bool {
//        stubFillRadioButton ?? false
//    }
//    
//    var maskedCorners: MaskedCorners?
//    
//    var stubHideSeparator: Bool?
//
//    var hideSeparator: Bool {
//        stubHideSeparator ?? false
//    }
//    
//    var delegate: RecentItemTableViewCellViewModelDelegate?
//    
//    var removeButtonTappedCalled = false
//
//    func removeButtonTapped() {
//        removeButtonTappedCalled = true
//    }
//}
