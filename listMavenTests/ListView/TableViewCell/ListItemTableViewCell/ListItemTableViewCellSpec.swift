//import Quick
//import Nimble
//
//@testable import listMaven
//import Foundation
//
//class ListItemTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: ListItemTableViewCell!
//        var fakeViewModel: FakeListItemViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = ListItemTableViewCell.newInstance()
//            
//            fakeViewModel = FakeListItemViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//        }
//        
//        describe("awakeFromNib") {
//            it("sets the correct selection style") {
//                let actual = subject.selectionStyle
//                let expected = UITableViewCell.SelectionStyle.none
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("setting the view model") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeViewModel.stubListItemNameText = NSAttributedString(string: "fakeText")
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("cell styling") {
//                it("sets the right background color on the content view") {
//                    let actual = subject.contentView.backgroundColor?.cgColor
//                    let expected = UIColor.clear.cgColor
//                    
//                    expect(actual) == expected
//                }
//                
//                describe("itemBackgroundView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.backgroundSecondary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.itemBackgroundView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("shadow properties") {
//                        it("sets the right color") {
//                            let actual = subject.itemBackgroundView.layer.shadowColor
//                            let expected = UIColor.shadowGray2.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right radius") {
//                            let actual = subject.itemBackgroundView.layer.shadowRadius
//                            let expected: CGFloat = 3
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right opacity") {
//                            let actual = subject.itemBackgroundView.layer.shadowOpacity
//                            let expected: Float = 0.25
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("separator view") {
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
//            }
//            
//            describe("setCellUI") {
//                describe("itemNameLabel") {
////                    it("sets the right attributedText") {
////                        let actual = subject.itemNameLabel.attributedText
////                        let expected = fakeViewModel.stubListItemNameText
////
////                        expect(actual?.isEqual(to: expected!)).to(beTrue())
////                    }
//                    
//                    describe("text color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[2]
//                            let expected = MavenColor.labelSecondary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.itemNameLabel.textColor.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("itemNameLabelCenterYConstraint") {
//                        describe("viewModel's subtitleTextExists property") {
//                            context("true") {
//                                beforeEach {
//                                    fakeViewModel.stubSubtitleTextExists = true
//                                    subject.viewModel = fakeViewModel
//                                }
//                                
//                                it("sets the right value for the constant property") {
//                                    let actual = subject.itemNameLabelCenterYConstraint.constant
//                                    let expected: CGFloat = -5.5
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                            
//                            context("false") {
//                                beforeEach {
//                                    fakeViewModel.stubSubtitleTextExists = false
//                                    subject.viewModel = fakeViewModel
//                                }
//                                
//                                it("sets the right value for the constant property") {
//                                    let actual = subject.itemNameLabelCenterYConstraint.constant
//                                    let expected: CGFloat = 0
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                }
//                
//                describe("quantityNoteLabel") {
//                    beforeEach {
//                        fakeMavenColors.getCapturedColorParam = []
//                        fakeViewModel.stubSubtitleText = "fakeSubtitleText"
//                        subject.viewModel = fakeViewModel
//                    }
//                    
//                    it("sets the right text") {
//                        let actual = subject.quantityNoteLabel.text
//                        let expected = fakeViewModel.subtitleText
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("text color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[2]
//                            let expected = MavenColor.labelSecondary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.quantityNoteLabel.textColor.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("separator view visibility") {
//                    describe("view model's hideSeparator property") {
//                        context("true") {
//                            beforeEach {
//                                fakeViewModel.hideSeparator = true
//                                
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("hides the separator") {
//                                let actual = subject.separatorView.isHidden
//                                
//                                expect(actual).to(beTrue())
//                            }
//                        }
//                    }
//                    
//                    context("false") {
//                        beforeEach {
//                            fakeViewModel.hideSeparator = false
//                            
//                            subject.viewModel = fakeViewModel
//                        }
//                        
//                        it("hides the separator") {
//                            let actual = subject.separatorView.isHidden
//                            
//                            expect(actual).to(beFalse())
//                        }
//                    }
//                }
//                
//                describe("corner masking") {
//                    describe("itemBackgroundView") {
//                        context("top") {
//                            beforeEach {
//                                fakeViewModel.maskedCorners = .top
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right corner radius") {
//                                let actual = subject.itemBackgroundView.layer.cornerRadius
//                                let expected: CGFloat = MavenConstants.cornerRadiusDefault
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("masks the right corners") {
//                                let actual = subject.itemBackgroundView.layer.maskedCorners
//                                let expected = MaskedCorners.top.rawValue
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right constant value on the itemBackgroundViewTopConstraint") {
//                                let actual = subject.itemBackgroundViewTopConstraint.constant
//                                let expected: CGFloat = 7.5
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right constant value on the itemBackgroundViewBottomConstraint") {
//                                let actual = subject.itemBackgroundViewBottomConstraint.constant
//                                let expected: CGFloat = 0
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        context("bottom") {
//                            beforeEach {
//                                fakeViewModel.maskedCorners = .bottom
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right corner radius") {
//                                let actual = subject.itemBackgroundView.layer.cornerRadius
//                                let expected: CGFloat = MavenConstants.cornerRadiusDefault
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("masks the right corners") {
//                                let actual = subject.itemBackgroundView.layer.maskedCorners
//                                let expected = MaskedCorners.bottom.rawValue
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right constant value on the itemBackgroundViewTopConstraint") {
//                                let actual = subject.itemBackgroundViewTopConstraint.constant
//                                let expected: CGFloat = 0
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right constant value on the itemBackgroundViewBottomConstraint") {
//                                let actual = subject.itemBackgroundViewBottomConstraint.constant
//                                let expected: CGFloat = 7.5
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        context("all") {
//                            beforeEach {
//                                fakeViewModel.maskedCorners = .all
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right corner radius") {
//                                let actual = subject.itemBackgroundView.layer.cornerRadius
//                                let expected: CGFloat = MavenConstants.cornerRadiusDefault
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("masks the right corners") {
//                                let actual = subject.itemBackgroundView.layer.maskedCorners
//                                let expected = MaskedCorners.all.rawValue
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right constant value on the itemBackgroundViewTopConstraint") {
//                                let actual = subject.itemBackgroundViewTopConstraint.constant
//                                let expected: CGFloat = 7.5
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right constant value on the itemBackgroundViewBottomConstraint") {
//                                let actual = subject.itemBackgroundViewBottomConstraint.constant
//                                let expected: CGFloat = 7.5
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        context("nil") {
//                            beforeEach {
//                                fakeViewModel.maskedCorners = nil
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right corner radius") {
//                                let actual = subject.itemBackgroundView.layer.cornerRadius
//                                let expected: CGFloat = 0
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("masks the right corners") {
//                                let actual = subject.itemBackgroundView.layer.maskedCorners
//                                let expected = CACornerMask(rawValue: 15) // corner radius of 0
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right constant value on the itemBackgroundViewTopConstraint") {
//                                let actual = subject.itemBackgroundViewTopConstraint.constant
//                                let expected: CGFloat = 0
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right constant value on the itemBackgroundViewBottomConstraint") {
//                                let actual = subject.itemBackgroundViewBottomConstraint.constant
//                                let expected: CGFloat = 0
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeListItemViewModel: ListItemViewModelProtocol {
//    var checkCircleImage: UIImage?
//
//    var stubListItemNameText: NSAttributedString?
//
//    var listItemNameText: NSAttributedString {
//        stubListItemNameText ?? NSAttributedString(string: "")
//    }
//    
//    var listItemNameTextColor: UIColor = .black
//    
//    var stubSubtitleTextExists: Bool?
//    var subtitleTextExists: Bool {
//        stubSubtitleTextExists ?? false
//    }
//    
//    var stubSubtitleText: String?
//    var subtitleText: String {
//        stubSubtitleText ?? ""
//    }
//
//    var maskedCorners: MaskedCorners?
//    
//    var hideSeparator: Bool = true
//
//    var delegate: listMaven.ListItemViewModelDelegate?
//
//    func checkedCircleButtonTapped() { }
//}
