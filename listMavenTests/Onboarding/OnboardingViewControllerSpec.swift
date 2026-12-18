//import Quick
//import Nimble
//
//@testable import listMaven
//
//class OnboardingViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: OnboardingViewController!
//        var fakeViewModel: FakeOnboardingViewModel!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "OnboardingView",
//                bundle: nil)
//            
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "OnboardingView")
//                as? OnboardingViewController
//            
//            fakeViewModel = FakeOnboardingViewModel()
//            fakeMavenImage = FakeMavenImage()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.viewModel = fakeViewModel
//            subject.mavenImage = fakeMavenImage
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//                        
//            subject.loadViewIfNeeded()
//        }
//        
//        describe("viewDidLoad") {
//            beforeEach {
//                let fakeDataSource = [OnboardingPageData(imageName: nil, bodyText: "fakeBodyText", buttonTitle: nil)]
//                fakeViewModel.dataSource = fakeDataSource
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                subject.viewDidLoad()
//            }
//            describe("setup") {
//                describe("scroll view setup") {
//                    it("sets the right frame") {
//                        let actual = subject.scrollView.frame
//                        let expected = CGRect(
//                            x: 0,
//                            y: 0,
//                            width: subject.view.frame.width,
//                            height: subject.view.frame.height)
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right contentSize") {
//                        let actual = subject.scrollView.contentSize
//                        let expected = CGSize(
//                            width: subject.scrollView.frame.size.width * CGFloat(fakeViewModel.dataSource.count),
//                            height: 1)
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("assigns the delegate to the subject") {
//                        let actual = subject.scrollView.delegate
//                        let expected = subject
//                        
//                        expect(actual) === expected
//                    }
//                    
//                    it("sets the right bool for isPagingEnabled") {
//                        let actual = subject.scrollView.isPagingEnabled
//                        
//                        expect(actual).to(beTrue())
//                    }
//                    
//                    it("sets the right bool for showsHorizontalScrollIndicator") {
//                        let actual = subject.scrollView.showsHorizontalScrollIndicator
//                        
//                        expect(actual).to(beFalse())
//                    }
//                    
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.backgroundPrimary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.scrollView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("page control") {
//                    it("sets the right frame") {
//                        let actual = subject.pageControl.frame
//                        let expected = CGRect(
//                            x: 0,
//                            y: subject.view.frame.height - 50,
//                            width: subject.view.frame.width,
//                            height: 50)
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right value for numberOfPages") {
//                        let actual = subject.pageControl.numberOfPages
//                        let expected = fakeViewModel.dataSource.count
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right value for currentPage") {
//                        let actual = subject.pageControl.currentPage
//                        let expected = 0
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("pageIndicatorTintColor") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[1]
//                            let expected = MavenColor.labelSecondary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.pageControl.pageIndicatorTintColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    it("sets the right color for currentPageIndicatorTintColor") {
//                        let actual = subject.pageControl.currentPageIndicatorTintColor?.cgColor
//                        let expected = UIColor.mavenGreen.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("skip button") {
//                    describe("titleColor") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam.last
//                            let expected = MavenColor.labelPrimary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.skipButton.titleColor(for: .normal)?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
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
//class FakeOnboardingViewModel: OnboardingViewModelProtocol {
//    var dataSource: [OnboardingPageData] = []
//    
//    var mavenImage: MavenImageProtocol = FakeMavenImage()
//    
//    var getOnboardingPageDataForIndexCapturedIndexParam: Int?
//    var getOnboardingPageDataForIndexStubReturn: OnboardingPageData?
//
//    func getOnboardingPageDataForIndex(_ index: Int) -> OnboardingPageData {
//        getOnboardingPageDataForIndexCapturedIndexParam = index
//        return
//            getOnboardingPageDataForIndexStubReturn ??
//            OnboardingPageData(imageName: nil, bodyText: "", buttonTitle: nil)
//    }
//    
//    var getOnboardingSubmitInfoViewModelCalled = false
//    var getOnboardingSubmitInfoViewModelStubReturn: OnboardingSubmitInfoViewModelProtocol?
//
//    func getOnboardingSubmitInfoViewModel() -> OnboardingSubmitInfoViewModelProtocol {
//        getOnboardingSubmitInfoViewModelCalled = true
//        return
//            getOnboardingSubmitInfoViewModelStubReturn ??
//            FakeOnboardingSubmitInfoViewModel()
//    }
//}
