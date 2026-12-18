//import Quick
//import Nimble
//
//@testable import listMaven
//
//class TitleSubtitleTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: TitleSubtitleTableViewCell!
//        var fakeViewModel: FakeTitleSubtitleTableViewCellViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = TitleSubtitleTableViewCell.newInstance()
//            fakeViewModel = FakeTitleSubtitleTableViewCellViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//        }
//        
//        
//        describe("Lifecycle methods") {
//            describe("awakeFromNib") {
//                it("sets the right selection style") {
//                    let actual = subject.selectionStyle
//                    let expected = UITableViewCell.SelectionStyle.none
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("setCellUI") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeViewModel.maskedCorners = .top // throwing things off
//                fakeViewModel.titleText = "fakeTitleText"
//                fakeViewModel.subtitleText = "fakeSubtitleText"
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("subview styling") {
//                describe("cellBackgroundView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.backgroundSecondary
//                            
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right background color") {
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
//                            
//                            context("light") {
//                                beforeEach {
//                                    fakeMavenTheme.theme = .light
//                                    subject.viewModel = fakeViewModel
//                                }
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
//                        }
//                    }
//                }
//            }
//            
//            describe("subview setup") {
//                describe("labels") {
//                    describe("titleLabel") {
//                        it("sets the right text") {
//                            let actual = subject.titleLabel.text
//                            let expected = fakeViewModel.titleText
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[1]
//                                let expected = MavenColor.labelPrimary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right textColor") {
//                                let actual = subject.titleLabel.textColor.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("sets the right font") {
//                            let actual = subject.titleLabel.font
//                            let expected = UIFont(name: MavenFonts.latoMedium.rawValue, size: 15)
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("subtitleLabel") {
//                        it("sets the right text") {
//                            let actual = subject.subtitleLabel.text
//                            let expected = fakeViewModel.subtitleText
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[2]
//                                let expected = MavenColor.labelSecondary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right textColor") {
//                                let actual = subject.subtitleLabel.textColor.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("sets the right font") {
//                            let actual = subject.subtitleLabel.font
//                            let expected = UIFont(name: MavenFonts.latoMedium.rawValue, size: 14)
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
////                describe("background view") {
////                    describe("masked corners") {
////                        context("top") {
////                            beforeEach {
////                                fakeViewModel.maskedCorners = .top
////                                subject.viewModel = fakeViewModel
////                            }
////
////                            it("sets the right corner radius") {
////                                let actual = subject.cellBackgroundView.layer.cornerRadius
////                                let expected: CGFloat = 18
////
////                                expect(actual) == expected
////                            }
////
////                            it("masks the right corners") {
////                                let actual = subject.cellBackgroundView.layer.maskedCorners
////                                let expected: CACornerMask = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right cellBackgroundViewBottomConstraint") {
////                                let actual = subject.cellBackgroundViewBottomConstraint.constant
////                                let expected: CGFloat = 0
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right cellBackgroundViewTopConstraint") {
////                                let actual = subject.cellBackgroundViewTopConstraint.constant
////                                let expected: CGFloat = 6
////
////                                expect(actual) == expected
////                            }
////                        }
////
////                        context("bottom") {
////                            beforeEach {
////                                fakeViewModel.maskedCorners = .bottom
////                                subject.viewModel = fakeViewModel
////                            }
////
////                            it("sets the right corner radius") {
////                                let actual = subject.cellBackgroundView.layer.cornerRadius
////                                let expected: CGFloat = 18
////
////                                expect(actual) == expected
////                            }
////
////                            it("masks the right corners") {
////                                let actual = subject.cellBackgroundView.layer.maskedCorners
////                                let expected: CACornerMask = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right cellBackgroundViewBottomConstraint") {
////                                let actual = subject.cellBackgroundViewBottomConstraint.constant
////                                let expected: CGFloat = 6
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right cellBackgroundViewTopConstraint") {
////                                let actual = subject.cellBackgroundViewTopConstraint.constant
////                                let expected: CGFloat = 0
////
////                                expect(actual) == expected
////                            }
////                        }
////
////                        context("all") {
////                            beforeEach {
////                                fakeViewModel.maskedCorners = .all
////                                subject.viewModel = fakeViewModel
////                            }
////
////                            it("sets the right corner radius") {
////                                let actual = subject.cellBackgroundView.layer.cornerRadius
////                                let expected: CGFloat = 18
////
////                                expect(actual) == expected
////                            }
////
////                            it("masks the right corners") {
////                                let actual = subject.cellBackgroundView.layer.maskedCorners
////                                let expected: CACornerMask =
////                                    [
////                                        .layerMinXMinYCorner,
////                                        .layerMaxXMinYCorner,
////                                        .layerMinXMaxYCorner,
////                                        .layerMaxXMaxYCorner
////                                    ]
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right cellBackgroundViewBottomConstraint") {
////                                let actual = subject.cellBackgroundViewBottomConstraint.constant
////                                let expected: CGFloat = 6
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right cellBackgroundViewTopConstraint") {
////                                let actual = subject.cellBackgroundViewTopConstraint.constant
////                                let expected: CGFloat = 6
////
////                                expect(actual) == expected
////                            }
////                        }
////
////                        context("none") {
////                            beforeEach {
////                                fakeViewModel.maskedCorners = nil
////                                subject.viewModel = fakeViewModel
////                            }
////
////                            it("sets the right corner radius") {
////                                let actual = subject.cellBackgroundView.layer.cornerRadius
////                                let expected: CGFloat = 18
////
////                                expect(actual) == expected
////                            }
////
////                            it("doesn't mask any corners") {
////                                let actual = subject.cellBackgroundView.layer.maskedCorners
////                                let expected: CACornerMask = []
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right cellBackgroundViewBottomConstraint") {
////                                let actual = subject.cellBackgroundViewBottomConstraint.constant
////                                let expected: CGFloat = 0
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right cellBackgroundViewTopConstraint") {
////                                let actual = subject.cellBackgroundViewTopConstraint.constant
////                                let expected: CGFloat = 0
////
////                                expect(actual) == expected
////                            }
////
////                        }
////                    }
////                }
//                
//                describe("bottomSeparatorView") {
//                    context("showBottomSeparator is true") {
//                        let showBottomSeparator = true
//                        beforeEach {
//                            fakeViewModel.showBottomSeparator = showBottomSeparator
//                            subject.viewModel = fakeViewModel
//                        }
//                        it("does not hide the view") {
//                            let actual = subject.separatorView.isHidden
//                            let expected = !showBottomSeparator
//                            
//                            expect(actual) == expected
//                        }
//                        describe("background color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[3]
//                                let expected = MavenColor.separator
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color on the view") {
//                                let actual = subject.separatorView.backgroundColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        
//                    }
//                    
//                    context("showBottomSeparator is false") {
//                        let showBottomSeparator = false
//                        beforeEach {
//                            fakeViewModel.showBottomSeparator = showBottomSeparator
//                            subject.viewModel = fakeViewModel
//                        }
//                        it("hides the view") {
//                            let actual = subject.separatorView.isHidden
//                            let expected = !showBottomSeparator
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeTitleSubtitleTableViewCellViewModel: TitleSubtitleTableViewCellViewModelProtocol {
//    var titleText: String = "fakeTitleText"
//    
//    var subtitleText: String?
//    
//    var maskedCorners: MaskedCorners?
//    
//    var showBottomSeparator: Bool = false
//}
