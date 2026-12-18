//import Quick
//import Nimble
//
//@testable import listMaven
//
//class LeftJustifiedTextTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: LeftJustifiedTextTableViewCell!
//        var fakeViewModel: FakeLeftJustifiedTextTableViewCellViewModel!
//        var fakeMavenTheme: MavenThemeProtocol!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = LeftJustifiedTextTableViewCell.newInstance()
//            fakeViewModel = FakeLeftJustifiedTextTableViewCellViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//        }
//        
//        describe("lifecycle methods") {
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
//        describe("setting the view model") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeViewModel.titleText = "fakeTitleText"
//                fakeViewModel.textColor = .red
//                fakeViewModel.font = FontFactory.stubFont()
//                fakeViewModel.titleLeadingOffset = 234
//                fakeViewModel.centerYOffset = 765
//                fakeViewModel.stubShowBackgroundView = false // this doesn't work. why?
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("view styling") {
//                it("sets the right background color on the context view") {
//                    let actual = subject.contentView.backgroundColor?.cgColor
//                    let expected = UIColor.clear.cgColor
//                    
//                    expect(actual) == expected
//                }
//                
//                describe("supporting button") {
//                    it("sets the right font on the title label") {
//                        let actual = subject.supportingButton.titleLabel?.font
//                        let expected = MavenFonts.latoSemiBold.withSize(17)
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("title color") {
//                        context("normal state") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[0]
//                                let expected = MavenColor.green
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.titleLabel.textColor.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        context("highlighted state") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[1]
//                                let expected = MavenColor.greenHighlighted
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.titleLabel.textColor.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//            }
//            
//            describe("setCellUI") {
//                describe("title label setup") {
//                    it("sets the right text") {
//                        let actual = subject.titleLabel.text
//                        let expected = fakeViewModel.titleText
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("text color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[4]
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
//                    
//                    it("sets the right font") {
//                        let actual = subject.titleLabel.font
//                        let expected = fakeViewModel.font
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right value for the titleLabelLeadingConstraint constant property") {
//                        let actual = subject.titleLabelLeadingConstraint.constant
//                        let expected = fakeViewModel.titleLeadingOffset
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right value for the titleLabelCenterYConstraint constant property") {
//                        let actual = subject.titleLabelCenterYConstraint.constant
//                        let expected = fakeViewModel.centerYOffset
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("view background view styling") {
//                    describe("horizontal constraints") {
//                        context("view model's horizConstraint property exists") {
//                            let fakeHorizConstraint: CGFloat = 20
//                            beforeEach {
//                                fakeViewModel.horizConstraint = fakeHorizConstraint
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right value for the backgroundViewLeadingConstraint's constant property") {
//                                let actual = subject.backgroundViewLeadingConstraint.constant
//                                let expected = fakeHorizConstraint
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right value for the backgroundViewTrailingConstraint's constant property") {
//                                let actual = subject.backgroundViewTrailingConstraint.constant
//                                let expected = fakeHorizConstraint
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//
//                    describe("view model's showBackground property value") {
//                        context("true") {
//                            describe("background color") {
//                                it("calls the MavenColors' get method with the right case") {
//                                    let actual = fakeMavenColors.getCapturedColorParam[3]
//                                    let expected = MavenColor.backgroundSecondary
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right color") {
//                                    let actual = subject.cellBackgroundView.backgroundColor?.cgColor
//                                    let expected = fakeMavenColors.getStubReturn?.cgColor
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                            
//                            it("sets the right corner radius") {
//                                let actual = subject.cellBackgroundView.layer.cornerRadius
//                                let expected: CGFloat = MavenConstants.cornerRadiusDefault
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            describe("shadow properties") {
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
//                        
//    //                    context("false") {
//    //                        it("sets the right background color") {
//    //                            let actual = subject.cellBackgroundView.backgroundColor?.cgColor
//    //                            let expected = UIColor.clear.cgColor
//    //
//    //                            expect(actual) == expected
//    //                        }
//    //                    }
//                    }
//                }
//                
//                describe("supporting button setup") {
//                    describe("view model's supportingButtonTitle property existence") {
//                        context("does exist") {
//                            beforeEach {
//                                fakeViewModel.supportingButtonTitle = "fakeTitle"
//                                fakeViewModel.supportingButtonTrailingOffset = 33
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("shows the supportingButton") {
//                                let actual = subject.supportingButton.isHidden
//                                
//                                expect(actual).to(beFalse())
//                            }
//                            
//                            it("sets the right title") {
//                                let actual = subject.supportingButton.title(for: .normal)
//                                let expected = fakeViewModel.supportingButtonTitle
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right value on the supportingButtonTrailingConstraint's  constant property") {
//                                let actual = subject.supportingButtonTrailingConstraint.constant
//                                let expected = fakeViewModel.supportingButtonTrailingOffset
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        context("does not exist") {
//                            beforeEach {
//                                fakeViewModel.supportingButtonTitle = nil
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("hides the supportingButton") {
//                                let actual = subject.supportingButton.isHidden
//                                
//                                expect(actual).to(beTrue())
//                            }
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeLeftJustifiedTextTableViewCellViewModel: LeftJustifiedTextTableViewCellViewModelProtocol {
//    var maskedCorners: listMaven.MaskedCorners?
//    
//    var hideSeparator: Bool = false
//    
//    var titleText: String = "fakeTitleText"
//    
//    var textColor: UIColor = .blue
//    
//    var font: UIFont?
//
//    var horizConstraint: CGFloat = 0.0
//
//    var centerYOffset: CGFloat?
//
//    var titleLeadingOffset: CGFloat?
//    
//    var supportingButtonTitle: String?
//    
//    var supportingButtonTrailingOffset: CGFloat?
//    
//    var delegate: LeftJustifiedTextTableViewCellViewModelDelegate?
//    
//    var supportingButtonTappedCalled = false
//
//    func supportingButtonTapped() {
//        supportingButtonTappedCalled = true
//    }
//    
//    var stubShowBackgroundView: Bool?
//
//    var showBackgroundView: Bool = true
//}
