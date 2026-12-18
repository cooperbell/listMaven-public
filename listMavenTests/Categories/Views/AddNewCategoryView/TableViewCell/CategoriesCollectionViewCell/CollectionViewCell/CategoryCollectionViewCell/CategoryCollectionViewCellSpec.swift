//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CategoryCollectionViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: CategoryCollectionViewCell!
//        var fakeViewModel: FakeCategoryCollectionViewCellViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = CategoryCollectionViewCell.newInstance()
//            fakeViewModel = FakeCategoryCollectionViewCellViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//        }
//        
//        describe("viewModel didSet") {
//            beforeEach {
//                fakeViewModel.stubImage = ImageFactory.fakeImage
//                subject.viewModel = fakeViewModel
//            }
//            
//            it("sets the right image on the categoryImageView") {
//                let actual = subject.categoryImageView.image?.pngData()
//                let expected = fakeViewModel.image?.pngData()
//                
//                expect(actual) == expected
//            }
//            
//            describe("setupImageBackgroundView") {
//                describe("viewModel's showBackgroundView property value") {
//                    context("true") {
//                        beforeEach {
//                            fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                            fakeViewModel.showBackgroundView = true
//                            subject.viewModel = fakeViewModel
//                        }
//                        
//                        it("shows the view") {
//                            let actual = subject.imageBackgroundView.isHidden
//                            
//                            expect(actual).to(beFalse())
//                        }
//                        
//                        it("applies the right corner radius") {
//                            let actual = subject.imageBackgroundView.layer.cornerRadius
//                            let expected: CGFloat = 20
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        describe("background color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[0]
//                                let expected = MavenColor.backgroundSecondary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.imageBackgroundView.backgroundColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                    
//                    context("false") {
//                        beforeEach {
//                            fakeViewModel.showBackgroundView = false
//                            subject.viewModel = fakeViewModel
//                        }
//                        
//                        it("does not show the view") {
//                            let actual = subject.imageBackgroundView.isHidden
//                            
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeCategoryCollectionViewCellViewModel: CategoryCollectionViewCellViewModelProtocol {
//    var stubImage: UIImage?
//
//    var image: UIImage? {
//        stubImage
//    }
//    
//    var showBackgroundView: Bool = false
//    
//    var mavenImage: MavenImageProtocol = FakeMavenImage()
//}
