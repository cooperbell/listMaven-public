//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CategoryViewTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: CategoryViewTableViewCell!
//        var fakeViewModel: FakeCategoryViewTableViewCellViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = CategoryViewTableViewCell.newInstance()
//            fakeViewModel = FakeCategoryViewTableViewCellViewModel()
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
//        describe("viewModel didSet") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeViewModel.categoryNameText = "fakeCategoryText"
//                fakeViewModel.stubImage = ImageFactory.fakeImage
//                
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("view styling") {
//                describe("cell background view") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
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
//                                it("sets the right offset") {
//                                    let actual = subject.cellBackgroundView.layer.shadowOffset
//                                    let expected = CGSize(width: 0, height: 6)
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
//                describe("nameLabel") {
//                    it("sets the right text") {
//                        let actual = subject.nameLabel.text
//                        let expected = fakeViewModel.categoryNameText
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
//                            let actual = subject.nameLabel.textColor.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("categoryImageView") {
//                    it("sets the right image") {
//                        let actual = subject.categoryImageView.image?.pngData()
//                        let expected = fakeViewModel.stubImage?.pngData()
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeCategoryViewTableViewCellViewModel: CategoryViewTableViewCellViewModelProtocol {
//    var maskedCorners: listMaven.MaskedCorners?
//    
//    var hideSeparator: Bool = false
//    
//    var categoryNameText = "fakeCategoryText"
//    
//    var stubImage: UIImage?
//
//    var image: UIImage? {
//        stubImage
//    }
//}
