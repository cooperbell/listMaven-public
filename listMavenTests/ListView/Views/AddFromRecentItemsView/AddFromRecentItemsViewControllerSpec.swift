//import Quick
//import Nimble
//
//@testable import listMaven
//import CoreGraphics
//
//class AddFromRecentItemsViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: AddFromRecentItemsViewController!
//        var fakeViewModel: FakeAddFromRecentItemsViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        var fakeMavenSelectionFeedbackGenerator: FakeMavenSelectionFeedbackGenerator!
//        var fakeMavenAlertController: FakeMavenAlertController!
//
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "AddFromRecentItemsView",
//                bundle: nil)
//
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "AddFromRecentItemsView")
//            as? AddFromRecentItemsViewController
//
//            fakeViewModel = FakeAddFromRecentItemsViewModel()
//            fakeControllerPresenter = FakeControllerPresenter()
//            fakeMavenImage = FakeMavenImage()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            fakeMavenSelectionFeedbackGenerator = FakeMavenSelectionFeedbackGenerator()
//            fakeMavenAlertController = FakeMavenAlertController()
//
//            subject.viewModel = fakeViewModel
//            subject.controllerPresenter = fakeControllerPresenter
//            subject.mavenImage = fakeMavenImage
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//            subject.selectionFeedbackGenerator = fakeMavenSelectionFeedbackGenerator
//            subject.mavenAlertController = fakeMavenAlertController
//
//            subject.loadViewIfNeeded()
//        }
//
//        describe("viewDidLoad") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeMavenColors.getCapturedColorParam = []
//                fakeViewModel.stubActionButtonTitle = "fakeActionButtonTitle"
//                subject.viewDidLoad()
//            }
//            it("assigns the view model's viewControllerDelegate property to the subject") {
//                let actual = fakeViewModel.viewControllerDelegate
//                let expected = subject
//
//                expect(actual) === expected
//            }
//
//            describe("view styling") {
//                describe("dimmer view") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.dimmerView
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right color") {
//                            let actual = subject.dimmerView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//
//                describe("card view") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[1]
//                            let expected = MavenColor.cardBackgroundView
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right color") {
//                            let actual = subject.cardView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    it("sets the right clipsToBounds") {
//                        let actual = subject.cardView.clipsToBounds
//
//                        expect(actual).to(beTrue())
//                    }
//
//                    it("sets the right masked corners") {
//                        let actual = subject.cardView.layer.maskedCorners
//                        let expected = MaskedCorners.top.rawValue
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right cornerRadius") {
//                        let actual = subject.cardView.layer.cornerRadius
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
//                                    subject.viewDidLoad()
//                                }
//
//                                it("sets the right color") {
//                                    let actual = subject.cardView.layer.shadowColor
//                                    let expected = UIColor.listActionsViewShadow.cgColor
//
//                                    expect(actual) == expected
//                                }
//
//                                it("sets the right offset") {
//                                    let actual = subject.cardView.layer.shadowOffset
//                                    let expected = CGSize(width: 0, height: 10)
//
//                                    expect(actual) == expected
//                                }
//
//                                it("sets the right radius") {
//                                    let actual = subject.cardView.layer.shadowRadius
//                                    let expected: CGFloat = 33
//
//                                    expect(actual) == expected
//                                }
//
//                                it("sets the right opacity") {
//                                    let actual = subject.cardView.layer.shadowOpacity
//                                    let expected: Float = 0.25
//
//                                    expect(actual) == expected
//                                }
//                            }
//
//                            context("dark") {
//                                beforeEach {
//                                    fakeMavenTheme.theme = .dark
//                                    subject.viewDidLoad()
//                                }
//
//                                it("sets the right opacity") {
//                                    let actual = subject.cardView.layer.shadowOpacity
//                                    let expected: Float = 0
//
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                }
//
//                describe("cardHandleView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[2]
//                            let expected = MavenColor.backgroundSecondary
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right color") {
//                            let actual = subject.cardHandleView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//
//                describe("action button") {
////                    it("sets the right background color") {
////                        let actual = subject.actionButton.backgroundColor?.cgColor
////                        let expected = UIColor.mavenGreen.cgColor
////
////                        expect(actual) == expected
////                    }
//
//                    it("sets the right title") {
//                        let actual = subject.actionButton.title(for: .normal)
//                        let expected = fakeViewModel.actionButtonTitle
//
//                        expect(actual) == expected
//                    }
//
//                    describe("title color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[3]
//                            let expected = MavenColor.labelPrimaryReversed
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right color") {
//                            let actual = subject.actionButton.titleColor(for: .normal)?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    it("sets the right corner radius") {
//                        let actual = subject.actionButton.layer.cornerRadius
//                        let expected: CGFloat = 15
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right font on the title label") {
//                        let actual = subject.actionButton.titleLabel?.font
//                        let expected = UIFont(
//                            name: MavenFonts.latoSemiBold.rawValue,
//                            size: 16)
//
//                        expect(actual) == expected
//                    }
//                }
//            }
//
//            describe("subivew setup") {
//                describe("titleLabel") {
//                    it("sets the right text") {
//                        let actual = subject.titleLabel.text
//                        let expected = fakeViewModel.titleText
//
//                        expect(actual) == expected
//                    }
//
//                    describe("title color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[4]
//                            let expected = MavenColor.labelPrimary
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right color") {
//                            let actual = subject.actionButton.titleColor(for: .normal)?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//
//            describe("table view") {
////                it("sets the right dataSource") {
////                    let actual = subject.tableView.dataSource
////                    let expected = subject
////
////                    expect(actual) === expected
////                }
//
//                it("sets the right delegate") {
//                    let actual = subject.tableView.delegate
//                    let expected = subject
//
//                    expect(actual) === expected
//                }
//
//                it("sets the right separatorStyle") {
//                    let actual = subject.tableView.separatorStyle
//                    let expected = UITableViewCell.SeparatorStyle.none
//
//                    expect(actual) == expected
//                }
//
//                it("sets the right boolean on alwaysBounceVertical") {
//                    let actual = subject.tableView.alwaysBounceVertical
//
//                    expect(actual).to(beFalse())
//                }
//
//                it("sets the right background color") {
//                    let actual = subject.tableView.backgroundColor?.cgColor
//                    let expected = UIColor.clear.cgColor
//
//                    expect(actual) == expected
//                }
//
//                it("sets the right boolean on showsVerticalScrollIndicator") {
//                    let actual = subject.tableView.showsVerticalScrollIndicator
//
//                    expect(actual).to(beFalse())
//                }
//
//                it("registers the RecentItemTableViewCell nib") {
//                    let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                    let actual = registeredNibs?.contains { $0.key == "RecentItemTableViewCell" }
//
//                    expect(actual).to(beTrue())
//                }
//            }
//
//            describe("actionButton") {
//                it("sets the right title") {
//                    let actual = subject.actionButton.title(for: .normal)
//                    let expected = fakeViewModel.actionButtonTitle
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("dimmer view tap gesture") {
//                it("adds a tap gesture recognizer to the dimmer view") {
//                    let actual = subject
//                        .dimmerView
//                        .gestureRecognizers?
//                        .contains { $0.isKind(of: UITapGestureRecognizer.self) }
//
//                    expect(actual).to(beTrue())
//                }
//            }
//
//            describe("pan gesture") {
//                it("adds a pan gesture recognizer to the view") {
//                    let actual = subject
//                        .view
//                        .gestureRecognizers?
//                        .contains { $0.isKind(of: UIPanGestureRecognizer.self) }
//
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//
//        // MARK: - UITableViewDataSource
//
////        describe("UITableViewDataSource") {
////            describe("numberOfSections(in:)") {
////                beforeEach {
////                    fakeViewModel.stubNumberOfSections = 77
////                }
////
////                it("returns the right value") {
////                    let actual = subject.numberOfSections(in: subject.tableView)
////                    let expected = fakeViewModel.stubNumberOfSections
////
////                    expect(actual) == expected
////                }
////            }
////
////            describe("tableView(_:numberOfRowsInSection:)") {
////                let fakeSection = 4
////                var returnedValue: Int!
////
////                beforeEach {
////                    fakeViewModel.numberOfRowsInSectionStubReturn = 12
////
////                    returnedValue = subject.tableView(subject.tableView, numberOfRowsInSection: fakeSection)
////                }
////
////                it("calls the view model's numberOfRowsInSection method with the right section") {
////                    let actual = fakeViewModel.numberOfRowsInSectionCapturedSectionParam
////                    let expected = fakeSection
////
////                    expect(actual) == expected
////                }
////
////                it("returns the right value") {
////                    let actual = returnedValue
////                    let expected = fakeViewModel.numberOfRowsInSectionStubReturn
////
////                    expect(actual) == expected
////                }
////            }
////
////            describe("tableView(_:cellForRowAt:)") {
////                let fakeIndexPath = IndexPath(row: 0, section: 0)
////                var returnedCell: UITableViewCell!
////
////                beforeEach {
////                    fakeViewModel.getRecentItemTableViewCellViewModelStubReturn = FakeRecentItemTableViewCellViewModel()
////                    returnedCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
////                }
////
////                it("calls the view model's getRecentItemTableViewCellViewModel method with the right indexPath") {
////                    let actual = fakeViewModel.getRecentItemTableViewCellViewModelCapturedIndexPathParam
////                    let expected = fakeIndexPath
////
////                    expect(actual) == expected
////                }
////
////                it("returns a cell of the right type") {
////                    let actual = returnedCell
////                    let expected = RecentItemTableViewCell.self
////
////                    expect(actual).to(beAKindOf(expected))
////                }
////
////                it("sets the right view model on the cell") {
////                    let actual = (returnedCell as? RecentItemTableViewCell)?.viewModel
////                    let expected = fakeViewModel.getRecentItemTableViewCellViewModelStubReturn
////
////                    expect(actual) === expected
////                }
////            }
////        }
//
//        // MARK: - UITableViewDelegate
//
//        describe("UITableViewDelegate") {
//            describe("tableView(_:heightForRowAt:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                var returnedValue: CGFloat!
//
//                beforeEach {
//                    fakeViewModel.heightForRowStubReturn = 998
//
//                    returnedValue = subject.tableView(subject.tableView, heightForRowAt: fakeIndexPath)
//                }
//
//                it("calls the view model's heightForRow method with the right indexPath") {
//                    let actual = fakeViewModel.heightForRowCapturedIndexPathParam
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
//                it("returns the right value") {
//                    let actual = subject.tableView(subject.tableView, heightForHeaderInSection: 0)
//                    let expected: CGFloat = 70
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("tableView(_:didSelectRowAt:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                beforeEach {
//                    subject.tableView(subject.tableView, didSelectRowAt: fakeIndexPath)
//                }
//
//                it("calls the MavenSelectionFeedbackGenerator selectionChanged method") {
//                    let actual = fakeMavenSelectionFeedbackGenerator.selectionChangedCalled
//
//                    expect(actual).to(beTrue())
//                }
//
//                it("calls the view model's rowSelected method with the right indexPath") {
//                    let actual = fakeViewModel.rowSelectedCapturedIndexPathParam
//                    let expected = fakeIndexPath
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("tableView(_:viewForHeaderInSection:)") {
//                var returnedHeader: UIView?
//
//                beforeEach {
//                    fakeViewModel.getSearchBarTableviewCellViewModelStubReturn = FakeSearchBarTableViewHeaderViewModel()
//                    returnedHeader = subject.tableView(subject.tableView, viewForHeaderInSection: 0)
//                }
//
//                it("calls the view model's getSearchBarTableviewCellViewModel method") {
//                    let actual = fakeViewModel.getSearchBarTableviewCellViewModelCalled
//
//                    expect(actual).to(beTrue())
//                }
//
//                it("returns a header of the right type") {
//                    let actual = returnedHeader
//                    let expected = SearchBarTableViewHeader.self
//
//                    expect(actual).to(beAKindOf(expected))
//                }
//
//                it("sets the right view model on the header") {
//                    let actual = (returnedHeader as? SearchBarTableViewHeader)?.viewModel
//                    let expected = fakeViewModel.getSearchBarTableviewCellViewModelStubReturn
//
//                    expect(actual) === expected
//                }
//            }
//        }
//
//        // MARK: - AddFromRecentItemsViewModelViewControllerDelegate
//
//        describe("AddFromRecentItemsViewModelViewControllerDelegate") {
//            describe("addFromRecentItemsViewModelShowConfirmCancelAlert(_:title:message:completion:)") {
//                let fakeTitle = "fakeTitle"
//                let fakeMessage = "fakeMessage"
//                beforeEach {
//                    fakeMavenAlertController.showConfirmCancelAlertStubCompletion = true
//                }
//
//                it("does the right stuff") {
//                    waitUntil { done in
//                        subject.addFromRecentItemsViewModelShowConfirmCancelAlert(
//                            FakeAddFromRecentItemsViewModel(),
//                            title: fakeTitle,
//                            message: fakeMessage) { actualBool in
//
//                                expect(fakeMavenAlertController.showConfirmCancelAlertCapturedFromParam) === subject
//
//                                expect(fakeMavenAlertController.showConfirmCancelAlertCapturedTitleParam) == fakeTitle
//
//                                expect(fakeMavenAlertController.showConfirmCancelAlertCapturedMessageParam) == fakeMessage
//
//                                expect(actualBool) == fakeMavenAlertController.showConfirmCancelAlertStubCompletion
//
//                                done()
//                            }
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeAddFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol {
//    var dataSource: [RecentItemRowData] = []
//
//    var stubNumberOfSections: Int?
//
//    var numberOfSections: Int {
//        stubNumberOfSections ?? 0
//    }
//
//    var stubTitleText: String?
//
//    var titleText: String {
//        stubTitleText ?? ""
//    }
//
//    var stubActionButtonTitle: String?
//
//    var actionButtonTitle: String {
//        stubActionButtonTitle ?? ""
//    }
//
//    var stubEnableActionButton: Bool?
//
//    var enableActionButton: Bool {
//        stubEnableActionButton ?? false
//    }
//
//    var delegate: AddFromRecentItemViewModelDelegate?
//
//    var viewControllerDelegate: AddFromRecentItemsViewModelViewControllerDelegate?
//
//    var numberOfRowsInSectionCapturedSectionParam: Int?
//    var numberOfRowsInSectionStubReturn: Int?
//
//    func numberOfRowsInSection(_ section: Int) -> Int {
//        numberOfRowsInSectionCapturedSectionParam = section
//        return numberOfRowsInSectionStubReturn ?? 0
//    }
//
//    var heightForRowCapturedIndexPathParam: IndexPath?
//    var heightForRowStubReturn: CGFloat?
//
//    func heightForRow(at indexPath: IndexPath) -> CGFloat {
//        heightForRowCapturedIndexPathParam = indexPath
//        return heightForRowStubReturn ?? 0
//    }
//
//    var rowSelectedCapturedIndexPathParam: IndexPath?
//
//    func rowSelected(at indexPath: IndexPath) {
//        rowSelectedCapturedIndexPathParam = indexPath
//    }
//
//    var actionButtonTappedCalled = false
//    func actionButtonTapped() {
//        actionButtonTappedCalled = true
//    }
//
//    var getSearchBarTableviewCellViewModelCalled = false
//    var getSearchBarTableviewCellViewModelStubReturn: FakeSearchBarTableViewHeaderViewModel?
//
//    func getSearchBarTableviewCellViewModel() -> SearchBarTableViewHeaderViewModelProtocol {
//        getSearchBarTableviewCellViewModelCalled = true
//        return
//            getSearchBarTableviewCellViewModelStubReturn ??
//            FakeSearchBarTableViewHeaderViewModel()
//    }
//
//    var getRecentItemTableViewCellViewModelCapturedIndexPathParam: IndexPath?
//    var getRecentItemTableViewCellViewModelStubReturn: RecentItemTableViewCellViewModelProtocol?
//
//    func getRecentItemTableViewCellViewModel(at indexPath: IndexPath) -> RecentItemTableViewCellViewModelProtocol? {
//        getRecentItemTableViewCellViewModelCapturedIndexPathParam = indexPath
//        return
//            getRecentItemTableViewCellViewModelStubReturn ??
//            FakeRecentItemTableViewCellViewModel()
//    }
//}
