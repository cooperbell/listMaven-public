//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CategoriesViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: CategoriesViewController!
//        var fakeViewModel: FakeCategoriesViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "CategoriesView",
//                bundle: nil)
//            
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "CategoriesView")
//                as? CategoriesViewController
//            
//            fakeViewModel = FakeCategoriesViewModel()
//            fakeControllerPresenter = FakeControllerPresenter()
//            fakeMavenImage = FakeMavenImage()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.viewModel = fakeViewModel
//            subject.controllerPresenter = fakeControllerPresenter
//            subject.mavenImage = fakeMavenImage
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//            
//            subject.loadViewIfNeeded()
//            
//            let window = UIWindow()
//            window.addSubview(subject.view)
//        }
//        
//        // MARK: - viewDidLoad
//        
//        describe("viewDidLoad") {
//            beforeEach {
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
//                    it("calls the MavenColors' get method with the right case") {
//                        let actual = fakeMavenColors.getCapturedColorParam[0]
//                        let expected = MavenColor.backgroundPrimary
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right background color on the view") {
//                        let actual = subject.view.backgroundColor?.cgColor
//                        let expected = fakeMavenColors.getStubReturn?.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("subview setup") {
//                    describe("table view") {
//                        it("sets the right diffable data source on the table view") {
//                            let actual = subject.tableView.dataSource
//                            let expected = CustomUITableViewDiffableDataSource<CategoriesViewTableViewSection, CategoriesViewRowData>.self
//                            
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//                        
//                        it("assigns the delegate to the subject") {
//                            let actual = subject.tableView.delegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right background color") {
//                            let actual = subject.tableView.backgroundColor?.cgColor
//                            let expected = UIColor.clear.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("registers the CategoryViewTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "CategoryViewTableViewCell" }
//                            
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                }
//            }
//        }
//
//        // MARK: - UITableViewDelegate
//        
//        describe("UITableViewDelegate") {
//            describe("tableView(:trailingSwipeActionsConfigurationForRowAt)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                var returnedUISwipeActionsConfiguration: UISwipeActionsConfiguration?
//
//                beforeEach {
//                    fakeMavenColors.getCapturedColorParam = []
//                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                    fakeMavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                    returnedUISwipeActionsConfiguration = subject.tableView(
//                        subject.tableView,
//                        trailingSwipeActionsConfigurationForRowAt: indexPath)
//                }
//                
//                it("returns the right number of UIContextualActions") {
//                    let actual = returnedUISwipeActionsConfiguration?.actions.count
//                    let expected = 2
//                    
//                    expect(actual) == expected
//                }
//                
//                describe("first action") {
//                    var firstAction: UIContextualAction!
//                    
//                    beforeEach {
//                        firstAction = returnedUISwipeActionsConfiguration?.actions[0]
//                    }
//                    
//                    it("has the right style") {
//                        let actual = firstAction.style
//                        let expected = UIContextualAction.Style.destructive
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("image") {
//                        it("calls MavenImage's fromFile method with the right case") {
//                            let actual = fakeMavenImage.fromFileCapturedImageNamedParam[0]
//                            let expected = ImageName.trash
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right image") {
//                            let actual = firstAction.image?.pngData()
//                            let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//                            
//                            expect(actual) == expected
//                        }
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
//                            let actual = firstAction.backgroundColor.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    it("does not have a title") {
//                        let actual = firstAction.title
//                        
//                        expect(actual).to(beNil())
//                    }
//                }
//                
//                describe("second action") {
//                    var secondAction: UIContextualAction!
//                    
//                    beforeEach {
//                        secondAction = returnedUISwipeActionsConfiguration?.actions[1]
//                    }
//                    
//                    it("has the right style") {
//                        let actual = secondAction?.style
//                        let expected = UIContextualAction.Style.normal
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("image") {
//                        it("calls MavenImage's fromFile method with the right case") {
//                            let actual = fakeMavenImage.fromFileCapturedImageNamedParam[1]
//                            let expected = ImageName.edit
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right image") {
//                            let actual = secondAction.image?.pngData()
//                            let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//                            
//                            expect(actual) == expected
//                        }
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
//                            let actual = secondAction?.backgroundColor.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    it("does not have a title") {
//                        let actual = secondAction?.title
//                        
//                        expect(actual).to(beNil())
//                    }
//                }
//            }
//        }
//        
//        // MARK: - CategoriesViewModelViewControllerDelegate
//        
//        describe("CategoriesViewModelViewControllerDelegate") {
//            describe("categoriesViewModel(:updateDiffableDataWithData:)") {
//                let fakeDataSource = [
//                    CategoriesViewRowData(category: CategoryFactory.stubCategory(), maskedCorners: .top),
//                    CategoriesViewRowData(category: CategoryFactory.stubCategory(), maskedCorners: .bottom)
//                ]
//                beforeEach {
//                    fakeViewModel.dataSource = fakeDataSource
//                    subject.categoriesViewModelUpdateTableViewDataSource(FakeCategoriesViewModel())
//                }
//                
//                it("sets the right number of sections on the table view") {
//                    let actual = subject.tableView.numberOfSections
//                    let expected = 1
//                    
//                    expect(actual) == expected
//                }
//                
//                it("sets the right number of rows on the table view") {
//                    let actual = subject.tableView.numberOfRows(inSection: 0)
//                    let expected = fakeViewModel.dataSource.count
//                    
//                    expect(actual) == expected
//                }
//                
//                it("does not show the empty state view") {
//                    let actual = subject.tableView.backgroundView
//                    
//                    expect(actual).to(beNil())
//                }
//            }
//            
//            describe("categoriesViewModelPresentNewCategoryView(_:withViewModel:)") {
//                let fakeAddNewCategoryViewModel = AddNewCategoryViewModel()
//                
//                beforeEach {
//                    subject.categoriesViewModelPresentNewCategoryView(FakeCategoriesViewModel(), withViewModel: fakeAddNewCategoryViewModel)
//                }
//                
//                it("presents a view of the right type") {
//                    let actual = fakeControllerPresenter.capturedPresentedController
//                    let expected = AddNewCategoryViewController.self
//                    
//                    expect(actual).to(beAKindOf(expected))
//                }
//                
//                it("gives the view controller the right view model") {
//                    let actual = (fakeControllerPresenter.capturedPresentedController as? AddNewCategoryViewController)?.viewModel
//                    let expected = fakeAddNewCategoryViewModel
//                    
//                    expect(actual) === expected
//                }
//            }
//            
//            // TODO: remove? See what can be taken first
////            describe("categoriesViewModelShowTextfieldAlert(_:title:message:defaultText:completionHandler:") {
////                let fakeTitle = "fakeTitle"
////                let fakeMessage = "fakeMessage"
////                let fakeDefaultText = "fakeDefaultText"
////                var capturedAlert: UIAlertController?
////                var capturedCompletionValue: String?
////
////                beforeEach {
////                    subject.categoriesViewModelShowTextfieldAlert(
////                        FakeCategoriesViewModel(),
////                        title: fakeTitle,
////                        message: fakeMessage,
////                        defaultText: fakeDefaultText) { capturedCompletionValue = $0 }
////
////                    capturedAlert = fakeControllerPresenter.capturedPresentedController as? UIAlertController
////                }
////
////                it("presents an alert") {
////                    let actual = capturedAlert
////
////                    expect(actual).toNot(beNil())
////                }
////
////                it("gives the alert the right title") {
////                    let actual = capturedAlert?.title
////                    let expected = fakeTitle
////
////                    expect(actual) == expected
////                }
////
////                it("gives the alert the right message") {
////                    let actual = capturedAlert?.message
////                    let expected = fakeMessage
////
////                    expect(actual) == expected
////                }
////
////                describe("textfield properties") {
////                    it("sets the right returnKeyType") {
////                        let actual = capturedAlert?.textFields?[0].returnKeyType
////                        let expected = UIReturnKeyType.done
////
////                        expect(actual) == expected
////                    }
////
////                    it("sets the right autocorrectionType") {
////                        let actual = capturedAlert?.textFields?[0].autocorrectionType
////                        let expected = UITextAutocorrectionType.default
////
////                        expect(actual) == expected
////                    }
////
////                    it("sets the right boolean for enablesReturnKeyAutomatically") {
////                        let actual = capturedAlert?.textFields?[0].enablesReturnKeyAutomatically
////
////                        expect(actual).to(beTrue())
////                    }
////
////                    it("sets the right autocapitalizationType") {
////                        let actual = capturedAlert?.textFields?[0].autocapitalizationType
////                        let expected = UITextAutocapitalizationType.words
////
////                        expect(actual) == expected
////                    }
////
////                    it("sets the right text") {
////                        let actual = capturedAlert?.textFields?[0].text
////                        let expected = fakeDefaultText
////
////                        expect(actual) == expected
////                    }
////                }
////
////                context("user taps done") {
////                    beforeEach {
////                        capturedAlert?.tapButton(title: "Done")
////                    }
////
////                    it("propagates back the right value") {
////                        let actual = capturedCompletionValue
////                        let expected = fakeDefaultText
////
////                        expect(actual) == expected
////                    }
////                }
////
//////                context("user taps cancel") {
//////                    beforeEach {
//////                        capturedAlert?.tapButton(title: "Cancel")
//////                    }
//////
//////                    it("does not propagate back a value") {
//////                        let actual = capturedCompletionValue
//////
//////                        expect(actual).to(beNil())
//////                    }
//////                }
////            }
//        }
//    }
//}
//
//class FakeCategoriesViewModel: CategoriesViewModelProtocol {
//    var emptyStateTitleText: NSAttributedString = NSAttributedStringFactory.stub()
//    
//    var emptyStateImageName: listMaven.ImageName = .testImage
//    
//    var getLargeTitleTableViewHeaderViewModelStubReturn: FakeLargeTitleTableViewHeaderViewModel?
//
//    func getLargeTitleTableViewHeaderViewModel(
//        for section: Int
//    ) -> LargeTitleTableViewHeaderViewModelProtocol {
//        return getLargeTitleTableViewHeaderViewModelStubReturn ?? FakeLargeTitleTableViewHeaderViewModel()
//    }
//    
//    var dataSource: [CategoriesViewRowData] = []
//    
//    var delegate: CategoriesViewModelDelegate?
//    
//    var stubTitleText: String?
//
//    var titleText: String {
//        stubTitleText ?? ""
//    }
//    
//    var viewControllerDelegate: CategoriesViewModelViewControllerDelegate?
//    
//    var heightForRowCapturedIndexPathParam: IndexPath?
//    var heightForRowStubReturn: CGFloat?
//
//    func heightForRow(at indexPath: IndexPath) -> CGFloat {
//        heightForRowCapturedIndexPathParam = indexPath
//        return heightForRowStubReturn ?? 0.0
//    }
//
//    var editTrailingSwipeActionTappedCapturedIndexPathParam: IndexPath?
//    var editTrailingSwipeActionTappedStubCompletion: Bool?
//
//    func editTrailingSwipeActionTapped(
//        at indexPath: IndexPath,
//        completion: @escaping (Bool) -> Void
//    ) {
//        editTrailingSwipeActionTappedCapturedIndexPathParam = indexPath
//        completion(editTrailingSwipeActionTappedStubCompletion ?? false)
//    }
//    
//    var removeTrailingSwipeActionTappedCapturedIndexPathParam: IndexPath?
//    var removeTrailingSwipeActionTappedStubCompletion: Bool?
//
//    func removeTrailingSwipeActionTapped(
//        at indexPath: IndexPath,
//        completion: @escaping (Bool) -> Void
//    ) {
//        removeTrailingSwipeActionTappedCapturedIndexPathParam = indexPath
//        completion(removeTrailingSwipeActionTappedStubCompletion ?? false)
//    }
//    
//    var getCategoryViewTableViewCellViewModelCapturedIndexPathParam: IndexPath?
//    var getCategoryViewTableViewCellViewModelStubReturn: CategoryViewTableViewCellViewModelProtocol?
//
//    func getCategoryViewTableViewCellViewModel(
//        at indexPath: IndexPath
//    ) -> CategoryViewTableViewCellViewModelProtocol? {
//        getCategoryViewTableViewCellViewModelCapturedIndexPathParam = indexPath
//        return getCategoryViewTableViewCellViewModelStubReturn
//    }
//    
//    var customUITableViewDiffableDataSourceCapturedIndexPathParam: IndexPath?
//    var customUITableViewDiffableDataSourceStubReturn: Bool?
//
//    func customUITableViewDiffableDataSource(
//        canEditRowAt indexPath: IndexPath
//    ) -> Bool {
//        customUITableViewDiffableDataSourceCapturedIndexPathParam = indexPath
//        return customUITableViewDiffableDataSourceStubReturn ?? false
//    }
//}
