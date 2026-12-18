//import Quick
//import Nimble
//
//@testable import listMaven
//
//class AddNewCategoryViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: AddNewCategoryViewController!
//        var fakeViewModel: FakeAddNewCategoryViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeMavenColors: FakeMavenColors!
//        var fakeMavenTheme: FakeMavenTheme!
//        
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "AddNewCategoryView",
//                bundle: nil)
//            
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "AddNewCategoryView")
//                as? AddNewCategoryViewController
//            
//            fakeViewModel = FakeAddNewCategoryViewModel()
//            fakeControllerPresenter = FakeControllerPresenter()
//            fakeMavenImage = FakeMavenImage()
//            fakeMavenColors = FakeMavenColors()
//            fakeMavenTheme = FakeMavenTheme()
//            
//            subject.viewModel = fakeViewModel
//            subject.controllerPresenter = fakeControllerPresenter
//            subject.mavenImage = fakeMavenImage
//            subject.colors = fakeMavenColors
//            subject.theme = fakeMavenTheme
//            
//            subject.loadViewIfNeeded()
//            
//            let window = UIWindow()
//            window.addSubview(subject.view)
//        }
//        
//        describe("viewDidLoad") {
//            beforeEach {
//                fakeMavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeViewModel.stubTitleText = "fakeTitleText"
//                subject.viewDidLoad()
//            }
//            
//            describe("setup") {
//                it("assigns the view model's view controller delegate to itself") {
//                    let actual = fakeViewModel.viewControllerDelegate
//                    let expected = subject
//                    
//                    expect(actual) === expected
//                }
//                
//                describe("view styling") {
//                    describe("dimmer view") {
//                        describe("background color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[0]
//                                let expected = MavenColor.dimmerView
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.dimmerView.backgroundColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//
//                    describe("card view") {
//                        describe("background color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[1]
//                                let expected = MavenColor.cardBackgroundView
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.cardView.backgroundColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("sets the right clipsToBounds") {
//                            let actual = subject.cardView.clipsToBounds
//                            
//                            expect(actual).to(beTrue())
//                        }
//                        
//                        it("sets the right cornerRadius") {
//                            let actual = subject.cardView.layer.cornerRadius
//                            let expected: CGFloat = 18
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        describe("shadow properties") {
//                            describe("theme") {
//                                context("light") {
//                                    beforeEach {
//                                        fakeMavenTheme.theme = .light
//                                        subject.viewDidLoad()
//                                    }
//                                    
//                                    it("sets the right color") {
//                                        let actual = subject.cardView.layer.shadowColor
//                                        let expected = UIColor.listActionsViewShadow.cgColor
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    
//                                    it("sets the right offset") {
//                                        let actual = subject.cardView.layer.shadowOffset
//                                        let expected = CGSize(width: 0, height: 10)
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    
//                                    it("sets the right radius") {
//                                        let actual = subject.cardView.layer.shadowRadius
//                                        let expected: CGFloat = 33
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    
//                                    it("sets the right opacity") {
//                                        let actual = subject.cardView.layer.shadowOpacity
//                                        let expected: Float = 0.25
//                                        
//                                        expect(actual) == expected
//                                    }
//                                }
//                                
//                                context("dark") {
//                                    beforeEach {
//                                        fakeMavenTheme.theme = .dark
//                                        subject.viewDidLoad()
//                                    }
//                                    
//                                    it("sets the right opacity") {
//                                        let actual = subject.cardView.layer.shadowOpacity
//                                        let expected: Float = 0
//                                        
//                                        expect(actual) == expected
//                                    }
//                                }
//                            }
//                        }
//                    }
//                }
//                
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
//                            let actual = fakeMavenColors.getCapturedColorParam[2]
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
//                                let actual = subject.closeButton.image(for: .normal)?.pngData()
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
//                                let actual = subject.closeButton.image(for: .normal)?.pngData()
//                                let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//                
//                describe("dimmer view tap gesture") {
//                    it("adds a tap gesture recognizer to the dimmer view") {
//                        let actual = subject
//                            .dimmerView
//                            .gestureRecognizers?
//                            .contains { $0.isKind(of: UITapGestureRecognizer.self) }
//                        
//                        expect(actual).to(beTrue())
//                    }
//                }
//                
//                describe("table view") {
//                    it("sets the right diffable data source on the table view") {
//                        let actual = subject.tableView.dataSource
//                        let expected = subject
//                        
//                        expect(actual) === expected
//                    }
//                    
//                    it("assigns the delegate to the subject") {
//                        let actual = subject.tableView.delegate
//                        let expected = subject
//                        
//                        expect(actual) === expected
//                    }
//                    
//                    it("sets the right background color") {
//                        let actual = subject.tableView.backgroundColor?.cgColor
//                        let expected = UIColor.clear.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right separator style") {
//                        let actual = subject.tableView.separatorStyle
//                        let expected = UITableViewCell.SeparatorStyle.none
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right boolean for isScrollEnabled") {
//                        let actual = subject.tableView.isScrollEnabled
//                        
//                        expect(actual).to(beFalse())
//                    }
//
//                    it("registers the CategoriesCollectionViewTableViewCell nib") {
//                        let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                        let actual = registeredNibs?.contains { $0.key == "CategoriesCollectionViewTableViewCell" }
//                        
//                        expect(actual).to(beTrue())
//                    }
//                    
//                    it("registers the ActionButtonTableViewCell nib") {
//                        let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                        let actual = registeredNibs?.contains { $0.key == "ActionButtonTableViewCell" }
//                        
//                        expect(actual).to(beTrue())
//                    }
//                }
//            }
//        }
//        
//        describe("UITableViewDataSource") {
//            describe("tableView(_:numberOfRowsInSection:)") {
//                let fakeSection = 4
//                var returnedValue: Int!
//                
//                beforeEach {
//                    fakeViewModel.numberOfRowsInSectionStubReturn = 12
//                    
//                    returnedValue = subject.tableView(subject.tableView, numberOfRowsInSection: fakeSection)
//                }
//                
//                it("calls the view model's numberOfRowsInSection method with the right section") {
//                    let actual = fakeViewModel.numberOfRowsInSectionCapturedSectionParam
//                    let expected = fakeSection
//                    
//                    expect(actual) == expected
//                }
//                
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeViewModel.numberOfRowsInSectionStubReturn
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("tableView(_:cellForRowAt:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                var returnedCell: UITableViewCell!
//                
//                beforeEach {
//                    fakeViewModel.getCellStubReturn = UITableViewCell()
//                    returnedCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
//                }
//                
//                it("calls the viewModel's getCell method with the right indexPath") {
//                    let actual = fakeViewModel.getCellCapturedIndexPath
//                    let expected = fakeIndexPath
//                    
//                    expect(actual) == expected
//                }
//                
//                it("calls the viewModel's getCell method with the right tableView") {
//                    let actual = fakeViewModel.getCellCapturedTableViewParam
//                    let expected = subject.tableView
//                    
//                    expect(actual) === expected
//                }
//                
//                it("returns the right cell") {
//                    let actual = returnedCell
//                    let expected = fakeViewModel.getCellStubReturn
//                    
//                    expect(actual) === expected
//                }
//            }
//        }
//        
//        describe("UITableViewDelegate") {
//            describe("tableView(_:heightForRowAt:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                var returnedValue: CGFloat!
//                
//                beforeEach {
//                    fakeViewModel.heightForRowStubReturn = 998
//                    returnedValue = subject.tableView(subject.tableView, heightForRowAt: fakeIndexPath)
//                }
//                
//                it("calls the view model's heightForRow method with the right indexPath") {
//                    let actual = fakeViewModel.heightForRowCapturedIndexPath
//                    let expected = fakeIndexPath
//                    
//                    expect(actual) == expected
//                }
//                
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeViewModel.heightForRowStubReturn
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("tableView(_:heightForHeaderInSection:)") {
//                let fakeSection = 0
//                var returnedValue: CGFloat!
//                
//                beforeEach {
//                    fakeViewModel.heightForHeaderStubReturn = 654
//                    returnedValue = subject.tableView(subject.tableView, heightForHeaderInSection: fakeSection)
//                }
//                
//                it("calls the viewModel's heightForHeader method with the right section") {
//                    let actual = fakeViewModel.heightForHeaderCapturedSectionParam
//                    let expected = fakeSection
//                    
//                    expect(actual) == expected
//                }
//
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeViewModel.heightForHeaderStubReturn
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("tableView(_:viewForHeaderInSection:)") {
//                let fakeSection = 0
//                var returnedHeader: UIView?
//                
//                beforeEach {
//                    fakeViewModel.getHeaderStubReturn = UITableViewHeaderFooterView()
//                    returnedHeader = subject.tableView(subject.tableView, viewForHeaderInSection: fakeSection)
//                }
//            
//                it("calls the viewModel's getHeader method with the right section") {
//                    let actual = fakeViewModel.getHeaderCapturedSectionParam
//                    let expected = fakeSection
//                    
//                    expect(actual) == expected
//                }
//                
//                it("calls the viewModel's getHeader method with the right tableView") {
//                    let actual = fakeViewModel.getHeaderCapturedTableViewParam
//                    let expected = subject.tableView
//                    
//                    expect(actual) === expected
//                }
//                
//                it("returns the right header") {
//                    let actual = returnedHeader
//                    let expected = fakeViewModel.getHeaderStubReturn
//                    
//                    expect(actual) === expected
//                }
//            }
//        }
//    }
//}
//
//class FakeAddNewCategoryViewModel: AddNewCategoryViewModelProtocol {
//    var stubTitleText: String?
//
//    var titleText: String {
//        stubTitleText ?? ""
//    }
//    
//    var stubNumberOfSections: Int?
//
//    var numberOfSections: Int {
//        stubNumberOfSections ?? 0
//    }
//    
//    var stubCardHeight: CGFloat?
//
//    var cardHeight: CGFloat {
//        stubCardHeight ?? 0
//    }
//    
//    var delegate: AddNewCategoryViewModelDelegate?
//    
//    var viewControllerDelegate: AddNewCategoryViewModelViewControllerDelegate?
//    
//    var categoriesCollectionViewDelegate: CategoriesCollectionViewDelegate?
//    
//    var numberOfRowsInSectionCapturedSectionParam: Int?
//    var numberOfRowsInSectionStubReturn: Int?
//
//    func numberOfRowsInSection(_ section: Int) -> Int {
//        numberOfRowsInSectionCapturedSectionParam = section
//        return numberOfRowsInSectionStubReturn ?? 0
//    }
//    
//    var getHeaderCapturedSectionParam: Int?
//    var getHeaderCapturedTableViewParam: UITableView?
//    var getHeaderStubReturn: UITableViewHeaderFooterView?
//
//    func getHeader(
//        forSection section: Int,
//        tableView: UITableView
//    ) -> UITableViewHeaderFooterView? {
//        getHeaderCapturedSectionParam = section
//        getHeaderCapturedTableViewParam = tableView
//        return getHeaderStubReturn
//    }
//    
//    var getCellCapturedIndexPath: IndexPath?
//    var getCellCapturedTableViewParam: UITableView?
//    var getCellStubReturn: UITableViewCell?
//
//    func getCell(
//        at indexPath: IndexPath,
//        tableView: UITableView
//    ) -> UITableViewCell {
//        getCellCapturedIndexPath = indexPath
//        getCellCapturedTableViewParam = tableView
//        return getCellStubReturn ?? UITableViewCell()
//    }
//    
//    var heightForHeaderCapturedSectionParam: Int?
//    var heightForHeaderStubReturn: CGFloat?
//
//    func heightForHeader(
//        inSection section: Int
//    ) -> CGFloat {
//        heightForHeaderCapturedSectionParam = section
//        return heightForHeaderStubReturn ?? 0
//    }
//    
//    var heightForRowCapturedIndexPath: IndexPath?
//    var heightForRowStubReturn: CGFloat?
//
//    func heightForRow(at indexPath: IndexPath) -> CGFloat {
//        heightForRowCapturedIndexPath = indexPath
//        return heightForRowStubReturn ?? 0
//    }
//}
//
////class FakeMavenAnimator: MavenAnimatorProtocol {
////    func animateOnUIView(
////        withDuration duration: Double,
////        animations: @escaping () -> Void
////    ) {
////        <#code#>
////    }
////
////    func animateOnUIView(
////        withDuration duration: TimeInterval,
////        delay: TimeInterval,
////        usingSpringWithDamping dampingRatio: CGFloat,
////        initialSpringVelocity velocity: CGFloat,
////        options: UIView.AnimationOptions,
////        animations: @escaping () -> Void,
////        completion: ((Bool) -> Void)?
////    ) {
////        <#code#>
////    }
////}
