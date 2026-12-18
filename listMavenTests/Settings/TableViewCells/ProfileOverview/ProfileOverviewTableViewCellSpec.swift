//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ProfileOverviewTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: ProfileOverviewTableViewCell!
//        var fakeViewModel: FakeProfileOverviewTableViewCellViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = ProfileOverviewTableViewCell.newInstance()
//            fakeViewModel = FakeProfileOverviewTableViewCellViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//        }
//        
//        describe("Lifecycle methods") {
//            describe("awakeFromNib()") {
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
//                fakeViewModel.stubTitleText = NSAttributedString(string: "fakeString")
//                subject.viewModel = fakeViewModel
//            }
//            describe("view styling") {
//                describe("contentBackgroundView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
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
//                                    let expected: CGFloat = 6
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right opacity") {
//                                    let actual = subject.contentBackgroundView.layer.shadowOpacity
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
//                                    let actual = subject.contentBackgroundView.layer.shadowOpacity
//                                    let expected: Float = 0
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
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
//            }
//            
//            describe("setup") {
//                describe("titleLabel") {
//                    it("sets the right attributedText") {
//                        let actual = subject.titleLabel.attributedText
//                        let expected = fakeViewModel.stubTitleText
//                        
//                        expect(actual?.isEqual(to: expected!)).to(beTrue())
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeProfileOverviewTableViewCellViewModel: ProfileOverviewTableViewCellViewModelProtocol {
//    var stubTitleText: NSAttributedString?
//
//    var titleText: NSAttributedString? {
//        stubTitleText
//    }
//}
