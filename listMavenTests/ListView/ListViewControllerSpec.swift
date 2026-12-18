//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: ListViewController!
//        var fakeViewModel: FakeListViewControllerViewModel!
//        var fakeMavenUIImage: FakeMavenUIImage!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeAlertController: FakeMavenAlertController!
//        var fakeMavenImpactFeedbackGenerator: FakeMavenImpactFeedbackGenerator!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "ListView",
//                bundle: nil)
//            
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "ListView")
//                as? ListViewController
//            
//            fakeViewModel = FakeListViewControllerViewModel()
//            fakeMavenUIImage = FakeMavenUIImage()
//            fakeControllerPresenter = FakeControllerPresenter()
//            fakeAlertController = FakeMavenAlertController()
//            fakeMavenImpactFeedbackGenerator = FakeMavenImpactFeedbackGenerator()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.viewModel = fakeViewModel
//            subject.mavenUIImage = fakeMavenUIImage
//            subject.controllerPresenter = fakeControllerPresenter
//            subject.alertController = fakeAlertController
//            subject.impactFeedbackGenerator = fakeMavenImpactFeedbackGenerator
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//            
//            subject.loadViewIfNeeded()
//            
//            let window = UIWindow()
//            window.addSubview(subject.view)
//        }
//        
//        describe("viewDidLoad") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeViewModel.stubTextfieldPlaceholder = "fakeTextfieldPlaceholder"
////                fakeViewModel.stubRowHeight = 899 // TODO: replace with stubbing method
//                fakeMavenUIImage.fromFileStubReturn = ImageFactory.fakeImage
//
//                subject.viewDidLoad()
//            }
//
//            describe("setup") {
//                it("assigns the view model's viewControllerDelegate to the subject") {
//                    let actual = fakeViewModel.viewControllerDelegate
//                    let expected = subject
//                    
//                    expect(actual) === expected
//                }
//                
//                it("sets the right value for screenTimeoutMinutes") {
//                    let actual = subject.screenTimeoutMinutes
//                    let expected: Double = 15
//                    
//                    expect(actual) == expected
//                }
//                
//                describe("view styling") {
//                    describe("view background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.backgroundPrimary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right background color on the view") {
//                            let actual = subject.view.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("listNameTextField") {
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[1]
//                                let expected = MavenColor.labelPrimary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.listNameTextField.textColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("sets the right corner radius") {
//                            let actual = subject.listNameTextField.layer.cornerRadius
//                            let expected: CGFloat = 9
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("listProgressBar") {
//                        describe("progressTintColor") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[2]
//                                let expected = MavenColor.disabled
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.listProgressBar.progressTintColor?.cgColor
//                                let expected = UIColor.mavenGreen.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("sets the right trackTintColor") {
//                            let actual = subject.listProgressBar.trackTintColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                        
////                        it("sets the right corner radius") {
////                            let actual = subject.listProgressBar.layer.cornerRadius
////                            let expected = subject.listProgressBar.frame.height / 2
////                            
////                            expect(actual) == expected
////                        }
//                    }
//                    
//                    describe("buttons") {
//                        describe("addItemButton") {
//                            describe("image") {
//                                context("normal state") {
//                                    it("sets the right image") {
//                                        let actual = subject.addItemButton.image(for: .normal)?.pngData()
//                                        let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    describe("theme") {
//                                        context("light") {
//                                            beforeEach {
//                                                fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                                fakeMavenTheme.stubIsLight = true
//                                                subject.viewDidLoad()
//                                            }
//                                            it("calls MavenUIImage's fromFile method with the right case") {
//                                                let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[0]
//                                                let expected = MavenUIImage.ImageName.plusOffBlack
//                                                
//                                                expect(actual) == expected
//                                            }
//                                        }
//                                        
//                                        context("dark") {
//                                            beforeEach {
//                                                fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                                fakeMavenTheme.stubIsLight = false
//                                                subject.viewDidLoad()
//                                            }
//                                            it("calls MavenUIImage's fromFile method with the right case") {
//                                                let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[0]
//                                                let expected = MavenUIImage.ImageName.plusOffWhite
//                                                
//                                                expect(actual) == expected
//                                            }
//                                        }
//                                    }
//                                }
//                                
//                                context("highlighted state") {
//                                    it("calls MavenUIImage's fromFile method with the right case") {
//                                        let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[1]
//                                        let expected = MavenUIImage.ImageName.plusHighlighted
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    it("sets the right image") {
//                                        let actual = subject.addItemButton.image(for: .highlighted)?.pngData()
//                                        let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//                                        
//                                        expect(actual) == expected
//                                    }
//                                }
//                            }
//                        }
//                        
//                        describe("back") {
//                            describe("states") {
//                                context("normal") {
//                                    describe("theme") {
//                                        context("light") {
//                                            beforeEach {
//                                                fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                                fakeMavenTheme.stubIsLight = true
//                                                subject.viewDidLoad()
//                                            }
//                                            it("calls MavenUIImage's fromFile method with the right image name") {
//                                                let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[2]
//                                                let expected = MavenUIImage.ImageName.arrowLeftDark
//                                                
//                                                expect(actual) == expected
//                                            }
//                                            
//                                            it("sets the right image") {
//                                                let actual = subject.backButton.image(for: .normal)?.pngData()
//                                                let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//                                                
//                                                expect(actual) == expected
//                                            }
//                                        }
//                                        
//                                        context("dark") {
//                                            beforeEach {
//                                                fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                                fakeMavenTheme.stubIsLight = false
//                                                subject.viewDidLoad()
//                                            }
//                                            it("calls MavenUIImage's fromFile method with the right image name") {
//                                                let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[2]
//                                                let expected = MavenUIImage.ImageName.arrowLeftWhite
//                                                
//                                                expect(actual) == expected
//                                            }
//                                            
//                                            it("sets the right image") {
//                                                let actual = subject.backButton.image(for: .normal)?.pngData()
//                                                let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//                                                
//                                                expect(actual) == expected
//                                            }
//                                        }
//                                    }
//                                }
//                                
//                                context("highlighted") {
//                                    it("sets the right image") {
//                                        let actual = subject.optionsButton.image(for: .highlighted)?.pngData()
//                                        let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    
//                                    it("calls MavenUIImage's fromFile method with the right image name") {
//                                        let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[3]
//                                        let expected = MavenUIImage.ImageName.arrowLeftHighlighted
//                                        
//                                        expect(actual) == expected
//                                    }
//                                }
//                            }
//                        }
//                        
//                        describe("option") {
//                            describe("states") {
//                                context("normal") {
//                                    it("sets the right image") {
//                                        let actual = subject.optionsButton.image(for: .normal)?.pngData()
//                                        let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    
//                                    describe("theme") {
//                                        context("light") {
//                                            beforeEach {
//                                                fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                                fakeMavenTheme.stubIsLight = true
//                                                subject.viewDidLoad()
//                                            }
//                                            
//                                            it("calls MavenUIImage's fromFile method with the right image name") {
//                                                let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[4]
//                                                let expected = MavenUIImage.ImageName.moreHorizontalBlack
//                                                
//                                                expect(actual) == expected
//                                            }
//                                        }
//                                        
//                                        context("dark") {
//                                            beforeEach {
//                                                fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                                fakeMavenTheme.stubIsLight = false
//                                                subject.viewDidLoad()
//                                            }
//                                            
//                                            it("calls MavenUIImage's fromFile method with the right image name") {
//                                                let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[4]
//                                                let expected = MavenUIImage.ImageName.moreHorizontalWhite
//                                                
//                                                expect(actual) == expected
//                                            }
//                                        }
//                                    }
//                                }
//                                
//                                context("highlighted") {
//                                    it("sets the right image") {
//                                        let actual = subject.optionsButton.image(for: .highlighted)?.pngData()
//                                        let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    
//                                    it("calls MavenUIImage's fromFile method with the right image name") {
//                                        let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[5]
//                                        let expected = MavenUIImage.ImageName.moreHorizontalHighlighted
//                                        
//                                        expect(actual) == expected
//                                    }
//                                }
//                            }
//                        }
//                    }
//                }
//                
//                describe("subview setup") {
//                    describe("table view") {
//                        it("sets the right delegate") {
//                            let actual = subject.tableView.delegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("enables dragInteraction") {
//                            let actual = subject.tableView.dragInteractionEnabled
//                            
//                            expect(actual).to(beTrue())
//                        }
//                        
//                        it("sets the right drag delegate") {
//                            let actual = subject.tableView.dragDelegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right drop delegate") {
//                            let actual = subject.tableView.dropDelegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right separatorStyle") {
//                            let actual = subject.tableView.separatorStyle
//                            let expected = UITableViewCell.SeparatorStyle.none
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("registers the ListItemTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "ListItemTableViewCell" }
//                            
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                    
//                    describe("ListNameTextfield") {
//                        it("sets the right text") {
//                            let actual = subject.listNameTextField.text
//                            let expected = fakeViewModel.listNameText
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("assigns the delegate to the subject") {
//                            let actual = subject.listNameTextField.delegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right value for autocapitalizationType") {
//                            let actual = subject.listNameTextField.autocapitalizationType
//                            let expected = UITextAutocapitalizationType.words
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right value for autocorrectionType") {
//                            let actual = subject.listNameTextField.autocorrectionType
//                            let expected = UITextAutocorrectionType.default
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right value for enablesReturnKeyAutomatically") {
//                            let actual = subject.listNameTextField.enablesReturnKeyAutomatically
//                            
//                            expect(actual).to(beTrue())
//                        }
//                        
//                        it("sets the right attributed text for the placeholder") {
//                            let actualString = subject.listNameTextField.attributedPlaceholder
//                            let expectedString = NSAttributedString(
//                                string: fakeViewModel.textfieldPlaceholder,
//                                attributes: [.foregroundColor: UIColor.white.withAlphaComponent(0.8)])
//                            
//                            let actual = actualString?.isEqual(to: expectedString)
//                            
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                    
////                    describe("ListProgressBar") {
////
////                    }
//                    
//                    describe("ViewTapGestureRecognizer") {
//                        it("adds a tap gesture recognizer to the dimmer view") {
//                            let actual = subject
//                                .view
//                                .gestureRecognizers?
//                                .contains { $0.isKind(of: UITapGestureRecognizer.self) }
//                            
//                            expect(actual).to(beTrue())
//                        }
//                        
//                        it("sets the right value for cancelTouchesInView") {
//                            let actual = subject.view.gestureRecognizers?[0].cancelsTouchesInView
//                            
//                            expect(actual).to(beFalse())
//                        }
//                    }
//                    
////                    describe("Keyboard Observers") {
////
////                    }
//                }
//                
//                it("calls the viewModel's getDataSource()") {
//                    let actual = fakeViewModel.getDataSourceCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//        
//        // MARK: - Callbacks
//        
//        describe("Callbacks") {
//            describe("addButtonTapped(_:)") {
//                beforeEach {
//                    subject.addButtonTapped(Any.self)
//                }
//                
//                it("calls the view model's addButtonTapped method") {
//                    let actual = fakeViewModel.addButtonTappedCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//            
//            describe("optionsButtonTapped(_:)") {
//                beforeEach {
//                    fakeViewModel.getListOptionsViewModelStubReturn = FakeListOptionsViewModel()
//                    subject.optionsButtonTapped(Any.self)
//                }
//                
//                it("calls the viewModel's optionsButtonTapped method") {
//                    let actual = fakeViewModel.optionsButtonTappedCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//        
//        // MARK: - UITableViewDelegate
//        
//        describe("UITableViewDelegate") {
//            describe("tableView(_:heightForHeaderInSection:") {
//                let fakeSection = 2
//                var returnedValue: CGFloat!
//                
//                beforeEach {
//                    fakeViewModel.getHeightForHeaderInSectionStubReturn = 5
//                    
//                    returnedValue = subject.tableView(subject.tableView, heightForHeaderInSection: fakeSection)
//                }
//                
//                it("calls the view model's getHeightForHeaderInSection method with the right section param") {
//                    let actual = fakeViewModel.getHeightForHeaderInSectionCapturedSectionParam
//                    let expected = fakeSection
//                    
//                    expect(actual) == expected
//                }
//                
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeViewModel.getHeightForHeaderInSectionStubReturn
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("tableView(_:viewForHeaderInSection:)") {
//                let fakeSection = 2
//
//                context("view model's showHeaderForSection returns true") {
//                    var returnedView: UIView?
//                    beforeEach {
//                        fakeViewModel.showHeaderForSectionStubReturn = true
//                        fakeViewModel.getListTableViewSectionHeaderViewModelStubReturn = FakeListTableViewSectionHeaderViewModel()
//                        
//                        returnedView = subject.tableView(subject.tableView, viewForHeaderInSection: fakeSection)
//                    }
//                    
//                    it("calls the view model's showHeaderForSection method with the right section") {
//                        let actual = fakeViewModel.showHeaderForSectionCapturedSectionParam
//                        let expected = fakeSection
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the view model's getListTableViewSectionHeaderViewModel method with the right section") {
//                        let actual = fakeViewModel.getListTableViewSectionHeaderViewModelCapturedSectionParam
//                        let expected = fakeSection
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("gives the view the right view model") {
//                        let actual = (returnedView as? ListTableViewSectionHeader)?.viewModel
//                        let expected = fakeViewModel.getListTableViewSectionHeaderViewModelStubReturn
//                        
//                        expect(actual) === expected
//                    }
//                    
//                    it("returns a view of the right type") {
//                        let actual = returnedView
//                        let expected = ListTableViewSectionHeader.self
//                        
//                        expect(actual).to(beAKindOf(expected))
//                    }
//                }
//                
//                context("view model's showHeaderForSection returns false") {
//                    var returnedView: UIView?
//                    
//                    beforeEach {
//                        fakeViewModel.showHeaderForSectionStubReturn = false
//                        
//                        returnedView = subject.tableView(subject.tableView, viewForHeaderInSection: fakeSection)
//                    }
//                    
//                    it("calls the view model's showHeaderForSection method with the right section") {
//                        let actual = fakeViewModel.showHeaderForSectionCapturedSectionParam
//                        let expected = fakeSection
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("does not return a view") {
//                        let actual = returnedView
//                        
//                        expect(actual).to(beNil())
//                    }
//                }
//            }
//            
//            describe("tableView(_:heightForRowAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                var returnedValue: CGFloat!
//                
//                beforeEach {
//                    fakeViewModel.getRowHeightStubReturn = 33
//                    
//                    returnedValue = subject.tableView(subject.tableView, heightForRowAt: indexPath)
//                }
//                
//                it("calls the view model's getRowHeight indexPath param") {
//                    let actual = fakeViewModel.getRowHeightCapturedIndexPath
//                    let expected = indexPath
//                    
//                    expect(actual) == expected
//                }
//                
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeViewModel.getRowHeightStubReturn
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("") {
//                
//            }
//            
//            describe("") {
//                
//            }
//        }
//        
//        // MARK: - UITableViewDragDropDelegate
//        
//        describe("UITableViewDragDropDelegate") {
//            
//        }
//        
//        // MARK: - ListViewModelViewControllerDelegate
//        
//        describe("ListViewModelViewControllerDelegate") {
//            describe("listViewModelShowConfirmCancelAlert(_:title:message:completion:)") {
//                let fakeTitle = "fakeTitle"
//                let fakeMessage = "fakeMessage"
//                var capturedAlert: UIAlertController?
//                var capturedCompletionValue: Bool?
//                
//                beforeEach {
//                    subject.listViewModelShowConfirmCancelAlert(
//                        FakeListViewControllerViewModel(),
//                        title: fakeTitle,
//                        message: fakeMessage) { capturedCompletionValue = $0 }
//                    
//                    capturedAlert = fakeControllerPresenter.capturedPresentedController as? UIAlertController
//                    
//                }
//                
//                it("calls the alertController's showConfirmCancelAlert method with the right view controller") {
//                    let actual = fakeAlertController.showConfirmCancelAlertCapturedFromParam
//                    let expected = subject
//                    
//                    expect(actual) == expected
//                }
//            }
//            
////            describe("listViewModelPresentItemView(_:withViewModel:)") {
////                var fakeConfigureItemViewModel: ConfigureItemViewModelProtocol!
////                
////                beforeEach {
////                    fakeConfigureItemViewModel = FakeConfigureItemViewModel()
////                    subject.listViewModelPresentItemView(fakeViewModel, withViewModel: fakeConfigureItemViewModel)
////                }
////                it("presents a view of the right type") {
////                    let actual = fakeControllerPresenter.capturedPresentedController
////                    let expected = ConfigureItemViewController.self
////
////                    expect(actual).to(beAKindOf(expected))
////                }
////
////                it("gives the view controller the right view model") {
////                    let actual = (fakeControllerPresenter.capturedPresentedController as? ConfigureItemViewController)?.viewModel
////                    let expected = fakeConfigureItemViewModel
////
////                    expect(actual) === expected
////                }
////
////                it("assigns the view controller the right value for modalPresentationStyle") {
////                    let actual = fakeControllerPresenter.capturedPresentedController?.modalPresentationStyle
////                    let expected = UIModalPresentationStyle.overFullScreen
////
////                    expect(actual) == expected
////                }
////            }
//        }
//    }
//}
//
//class FakeListViewControllerViewModel: ListViewModelProtocol {
//    var optionsButtonMenu: UIMenu = UIMenu()
//    
//    var emptyStateImageName: listMaven.MavenUIImage.ImageName = .testImage
//    
//    var dataSourceRef: ListViewModelDataSourceProtocol = FakeListViewControllerViewModelDataSource()
//    
//    var getListTableViewSectionHeaderViewModelCapturedSectionParam: Int?
//    var getListTableViewSectionHeaderViewModelStubReturn: ListTableViewSectionHeaderViewModelProtocol?
//
//    func getListTableViewSectionHeaderViewModel(for section: Int) -> ListTableViewSectionHeaderViewModelProtocol {
//        getListTableViewSectionHeaderViewModelCapturedSectionParam = section
//        return getListTableViewSectionHeaderViewModelStubReturn ?? FakeListTableViewSectionHeaderViewModel()
//    }
//    
//    var stubListNameText: String?
//
//    var listNameText: String {
//        stubListNameText ?? ""
//    }
//    
//    var stubProgressBarValue: Float?
//
//    var progressBarValue: Float {
//        stubProgressBarValue ?? 0.0
//    }
//
//    var stubTopRightIconImage: UIImage?
//
//    var topRightIconImage: UIImage? {
//        stubTopRightIconImage
//    }
//    
//    var stubTextfieldPlaceholder: String?
//
//    var textfieldPlaceholder: String {
//        stubTextfieldPlaceholder ?? ""
//    }
//    
//    var isNewList: Bool = false
//    
//    var stubEmptyStateTitleText: NSAttributedString?
//
//    var emptyStateTitleText: NSAttributedString {
//        stubEmptyStateTitleText ?? NSAttributedString(string: "")
//    }
//    
//    var delegate: ListViewModelDelegate?
//    
//    var viewControllerDelegate: ListViewModelViewControllerDelegate?
//    
//    var categorySortStyleViewDelegate: ListViewModelCategorySortStyleViewDelegate?
//    
//    var itemSortStyleViewDelegate: ListViewModelItemSortStyleViewDelegate?
//    
//    var getDataSourceCalled = false
//    var getDataSourceStubReturn: [ListViewGroup]?
//
//    func getDataSource() -> [ListViewGroup] {
//        getDataSourceCalled = true
//        return getDataSourceStubReturn ?? []
//    }
//
//    var getRowTypeCapturedIndexPath: IndexPath?
//    var getRowTypeStubReturn: ListViewRowType?
//
//    func getRowType(at indexPath: IndexPath) -> ListViewRowType? {
//        getRowTypeCapturedIndexPath = indexPath
//        return getRowTypeStubReturn
//    }
//
//    var getHeightForHeaderInSectionCapturedSectionParam: Int?
//    var getHeightForHeaderInSectionStubReturn: CGFloat?
//
//    func getHeightForHeaderInSection(_ section: Int) -> CGFloat {
//        getHeightForHeaderInSectionCapturedSectionParam = section
//        return getHeightForHeaderInSectionStubReturn ?? 0
//    }
//    
//    var showHeaderForSectionCapturedSectionParam: Int?
//    var showHeaderForSectionStubReturn: Bool?
//
//    func showHeaderForSection(_ section: Int) -> Bool {
//        showHeaderForSectionCapturedSectionParam = section
//        return showHeaderForSectionStubReturn ?? true
//    }
//    
//    var getRowHeightCapturedIndexPath: IndexPath?
//    var getRowHeightStubReturn: CGFloat?
//
//    func getRowHeight(at indexPath: IndexPath) -> CGFloat {
//        getRowHeightCapturedIndexPath = indexPath
//        return getRowHeightStubReturn ?? 0
//    }
//
//    var rowSelectedCapturedIndexPath: IndexPath?
//
//    func rowSelected(at indexPath: IndexPath) {
//        rowSelectedCapturedIndexPath = indexPath
//    }
//
//    var listNameTextFieldUpdatedCapturedTextParam: String?
//
//    func listNameTextFieldUpdated(_ text: String?) {
//        listNameTextFieldUpdatedCapturedTextParam = text
//    }
//    
//    var getListItemNameCapturedIndexPathParam: IndexPath?
//    var getListItemNameStubReturn: String?
//
//    func getListItemName(at indexPath: IndexPath) -> String? {
//        getListItemNameCapturedIndexPathParam = indexPath
//        return getListItemNameStubReturn
//    }
//    
//    var addButtonTappedCalled = false
//    
//    func addButtonTapped() {
//        addButtonTappedCalled = true
//    }
//
//    var optionsButtonTappedCalled = false
//
//    func optionsButtonTapped() {
//        optionsButtonTappedCalled = true
//    }
//
//    var removeListItemCapturedIndexPathParam: IndexPath?
//
//    func removeListItem(at indexPath: IndexPath, completion: @escaping () -> Void) {
//        removeListItemCapturedIndexPathParam = indexPath
//        completion()
//    }
//    
//    func removeListButtonTapped(completion: @escaping (Bool, Error?) -> Void) { }
//    
//    func toggleCheckedState(at indexPath: IndexPath) { }
//    
//    var getSendListActivityItemsCalled = false
//    var getSendListActivityItemsStubCompletion: ([Any]?, Error?)?
//
//    func getSendListActivityItems(completion: @escaping ([Any]?, Error?) -> Void) {
//        getSendListActivityItemsCalled = true
//        completion(
//            getSendListActivityItemsStubCompletion?.0,
//            getSendListActivityItemsStubCompletion?.1)
//    }
//    
//    var editTrailingSwipeActionTappedCapturedIndexPathParam: IndexPath?
//    
//    func editTrailingSwipeActionTapped(
//        at indexPath: IndexPath
//    ) {
//        editTrailingSwipeActionTappedCapturedIndexPathParam = indexPath
//    }
//    
//    var getListItemViewModelCapturedIndexPathParam: IndexPath?
//    var getListItemViewModelStubReturn: ListItemViewModelProtocol?
//
//    func getListItemViewModel(at indexPath: IndexPath) -> ListItemViewModelProtocol? {
//        getListItemViewModelCapturedIndexPathParam = indexPath
//        return getListItemViewModelStubReturn ?? FakeListItemViewModel()
//    }
//    
//    var getListViewDoneRowTableViewCellViewModelCapturedIndexPathParam: IndexPath?
//    var getListViewDoneRowTableViewCellViewModelStubReturn: ListViewDoneRowTableViewCellViewModelProtocol?
//    
//    func getListViewDoneRowTableViewCellViewModel(at indexPath: IndexPath) -> ListViewDoneRowTableViewCellViewModelProtocol? {
//        getListViewDoneRowTableViewCellViewModelCapturedIndexPathParam = indexPath
//        return getListViewDoneRowTableViewCellViewModelStubReturn ?? FakeListViewDoneRowTableViewCellViewModel()
//    }
//    
//    var getListOptionsViewModelCalled = false
//    var getListOptionsViewModelStubReturn: ListOptionsViewModelProtocol?
//
//    func getListOptionsViewModel() -> ListOptionsViewModelProtocol {
//        getListOptionsViewModelCalled = true
//        return getListOptionsViewModelStubReturn ?? FakeListOptionsViewModel()
//    }
//
//    var getListDetailsViewModelCalled = false
//    var getListDetailsViewModelStubReturn: ListDetailsViewModelProtocol?
//
//    func getListDetailsViewModel() -> ListDetailsViewModelProtocol {
//        getListDetailsViewModelCalled = true
//        return getListDetailsViewModelStubReturn ?? FakeListDetailsViewModel()
//    }
//    
//    var getCategorySortStyleViewModelCalled = false
//    var getCategorySortStyleViewModelStubReturn: CategorySortStyleViewModelProtocol?
//
//    func getCategorySortStyleViewModel() -> CategorySortStyleViewModelProtocol {
//        getCategorySortStyleViewModelCalled = true
//        return getCategorySortStyleViewModelStubReturn ?? FakeCategorySortStyleViewModel()
//    }
//    
//    var getItemSortStyleViewModelCalled = false
//    var getItemSortStyleViewModelStubReturn: ItemSortStyleViewModelProtocol?
//    
//    func getItemSortStyleViewModel() -> ItemSortStyleViewModelProtocol {
//        getItemSortStyleViewModelCalled = true
//        return getItemSortStyleViewModelStubReturn ?? FakeItemSortStyleViewModel()
//    }
//    
//    var getAddFromRecentItemsViewModelCalled = false
//    var getAddFromRecentItemsViewModelStubReturn: FakeAddFromRecentItemsViewModel?
//
//    func getAddFromRecentItemsViewModel() -> AddFromRecentItemsViewModelProtocol {
//        getAddFromRecentItemsViewModelCalled = true
//        return getAddFromRecentItemsViewModelStubReturn ?? FakeAddFromRecentItemsViewModel()
//    }
//    
//    func itemRowMoved(from sourceIndexPath: IndexPath, to destIndexPath: IndexPath) { }
//    
//    func configureItemViewModel(_ configureItemViewModel: ConfigureItemViewModelProtocol, getItemNamesForQuery query: String, completion: @escaping ([String]) -> Void) { }
//    
//    func configureItemViewModelGetApplicableCategories(_ configureItemViewModel: ConfigureItemViewModel, completion: @escaping ([listMaven.Category]) -> Void) { }
//    
//    func configureItemViewModelAddNewItem(_ configureItemViewModel: ConfigureItemViewModel, withProperties properties: (name: String, category: listMaven.Category?, notes: String?, quantity: Int?)) { }
//    
//    func configureItemViewModelUpdateItem(_ configureItemViewModel: ConfigureItemViewModel, item: ListItem?, withProperties properties: (name: String, category: listMaven.Category?, notes: String?, quantity: Int?)) { }
//    
//    func configureItemViewModel(_ configureItemViewModel: ConfigureItemViewModelProtocol, removeHistoryItem item: String, completion: @escaping (Error?) -> Void) { }
//    
//    func configureItemViewModel(_ configureItemViewModel: ConfigureItemViewModelProtocol, listItemMoveButtonPressed listItem: ListItem?) { }
//    
//    func configureItemViewModelAddRecentItemsButtonTapped(_ configureItemViewModel: ConfigureItemViewModelProtocol) { }
//    
//    func configureItemViewModelGetRecentItemCount(_ configureItemViewModel: ConfigureItemViewModelProtocol) -> Int {
//        return 0
//    }
//}
//
//class FakeListViewControllerViewModelDataSource: ListViewModelDataSourceProtocol {
//    var dataSource: DataSource = []
//    
//    var updateCapturedListParam: List?
//
//    func update(list: List) {
//        updateCapturedListParam = list
//    }
//    
//    var removeCapturedIndexPathParam: IndexPath?
//
//    func remove(at indexPath: IndexPath) {
//        removeCapturedIndexPathParam = indexPath
//    }
//    
//    var insertCapturedListViewRowParam: ListViewRow?
//    var insertCapturedIndexPathParam: IndexPath?
//
//    func insert(_ listViewRow: ListViewRow, at indexPath: IndexPath) {
//        insertCapturedListViewRowParam = listViewRow
//        insertCapturedIndexPathParam = indexPath
//    }
//    
//    var getIndexPathOfListItemCapturedListItem: ListItem?
//    var getIndexPathOfListItemStubReturn: IndexPath?
//
//    func getIndexPathOfListItem(_ listItem: ListItem) -> IndexPath? {
//        getIndexPathOfListItemCapturedListItem = listItem
//        return getIndexPathOfListItemStubReturn ?? IndexPath(row: 0, section: 0)
//    }
//    
//    var getListViewGroupCapturedIndexPathParam: IndexPath?
//    var getListViewGroupStubReturn: ListViewGroup?
//    
//    func getListViewGroup(at indexPath: IndexPath) -> ListViewGroup {
//        getListViewGroupCapturedIndexPathParam = indexPath
//        return getListViewGroupStubReturn ?? ListViewGroup(
//            sectionData: ListViewSection.init(
//                type: .uncategorized,
//                collapsed: false,
//                doneCollapsed: false),
//            rowData: [])
//    }
//    
//    // Helper methods
//    
//    @discardableResult
//    func addDataSourceElement(
//        _ listViewSectionType: ListViewSectionType,
//        collapsed: Bool = false,
//        items: [ListItem]? = nil,
//        maskedCorners: MaskedCorners? = nil
//    ) -> DataSourceElement {
//        let fakeListItems = items ?? ListItemFactory.stubListItemArray(count: 1)
//        let sectionData = fakeListItems.map { ListViewRowFactory.stubListViewRow(rowType: ListViewRowType.item($0), maskedCorners: maskedCorners) }
//        let section = ListViewSection(type: listViewSectionType, collapsed: collapsed, doneCollapsed: false)
//        let dataSourceElement = ListViewGroup(sectionData: section, rowData: sectionData)
//        self.dataSource.append(dataSourceElement)
//        
//        return dataSourceElement
//    }
//}
