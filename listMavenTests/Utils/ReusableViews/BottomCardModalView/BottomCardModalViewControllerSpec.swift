//import Quick
//import Nimble
//
//@testable import listMaven
//import CoreGraphics
//
//class BottomCardModalViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: BottomCardModalViewController!
//        var fakeViewModel: FakeBottomCardModalViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
////        var fakeMavenAnimator: F
//
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "BottomCardModalView",
//                bundle: nil)
//
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "BottomCardModalView")
//            as? BottomCardModalViewController
//
//            fakeViewModel = FakeBottomCardModalViewModel()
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
//        describe("Lifecylce methods") {
//            describe("viewDidLoad()") {
//                beforeEach {
//                    fakeMavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                    fakeViewModel.titleText = "fakeTitleText"
//                    fakeViewModel.stubScreenTimeoutMinutes = 765
//                    fakeViewModel.stubCellTypes = [RadioButtonOptionTableViewCell.self]
//                    fakeViewModel.stubTableViewTopConstraint = .expanded
//                    subject.viewDidLoad()
//                }
//
//                describe("setup") {
//                    it("assigns the view model's view controller delegate to the subject") {
//                        let actual = subject.viewModel?.viewControllerDelegate
//                        let expected = subject
//
//                        expect(actual) === expected
//                    }
//
//                    it("sets the right value for screenTimeoutMinutes") {
//                        let actual = subject.screenTimeoutMinutes
//                        let expected = fakeViewModel.screenTimeoutMinutes
//
//                        expect(actual) == expected
//                    }
//
//                    describe("subview styling") {
//                        describe("dimmer view") {
//                            describe("background color") {
//                                it("calls the MavenColors' get method with the right case") {
//                                    let actual = fakeMavenColors.getCapturedColorParam[0]
//                                    let expected = MavenColor.dimmerView
//
//                                    expect(actual) == expected
//                                }
//
//                                it("sets the right color") {
//                                    let actual = subject.dimmerView.backgroundColor?.cgColor
//                                    let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                                    expect(actual) == expected
//                                }
//                            }
//
//                            it("it sets the right alpha") {
//                                let actual = subject.dimmerView.alpha
//                                let expected: CGFloat = 0
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("card view") {
//                            describe("background color") {
//                                it("calls the MavenColors' get method with the right case") {
//                                    let actual = fakeMavenColors.getCapturedColorParam[1]
//                                    let expected = MavenColor.cardBackgroundView
//
//                                    expect(actual) == expected
//                                }
//
//                                it("sets the right color") {
//                                    let actual = subject.cardView.backgroundColor?.cgColor
//                                    let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                                    expect(actual) == expected
//                                }
//                            }
//
//                            it("sets the right clipsToBounds") {
//                                let actual = subject.cardView.clipsToBounds
//
//                                expect(actual).to(beTrue())
//                            }
//
//                            it("sets the right masked corners") {
//                                let actual = subject.cardView.layer.maskedCorners
//                                let expected = MaskedCorners.top.rawValue
//
//                                expect(actual) == expected
//                            }
//
//                            it("sets the right cornerRadius") {
//                                let actual = subject.cardView.layer.cornerRadius
//                                let expected: CGFloat = MavenConstants.cornerRadiusDefault
//
//                                expect(actual) == expected
//                            }
//
//                            describe("shadow properties") {
//                                describe("theme") {
//                                    context("light") {
//                                        beforeEach {
//                                            fakeMavenTheme.theme = .light
//                                            subject.viewDidLoad()
//                                        }
//                                        it("sets the right color") {
//                                            let actual = subject.cardView.layer.shadowColor
//                                            let expected = UIColor.listActionsViewShadow.cgColor
//
//                                            expect(actual) == expected
//                                        }
//
//                                        it("sets the right offset") {
//                                            let actual = subject.cardView.layer.shadowOffset
//                                            let expected = CGSize(width: 0, height: 10)
//
//                                            expect(actual) == expected
//                                        }
//
//                                        it("sets the right radius") {
//                                            let actual = subject.cardView.layer.shadowRadius
//                                            let expected: CGFloat = 33
//
//                                            expect(actual) == expected
//                                        }
//
//                                        it("sets the right opacity") {
//                                            let actual = subject.cardView.layer.shadowOpacity
//                                            let expected: Float = 0.25
//
//                                            expect(actual) == expected
//                                        }
//                                    }
//
//                                    context("dark") {
//                                        beforeEach {
//                                            fakeMavenTheme.theme = .dark
//                                            subject.viewDidLoad()
//                                        }
//
//                                        it("sets the right opacity") {
//                                            let actual = subject.cardView.layer.shadowOpacity
//                                            let expected: Float = 0
//
//                                            expect(actual) == expected
//                                        }
//                                    }
//                                }
//                            }
//                        }
//                    }
//
//                    describe("subview setup") {
//                        describe("table view") {
//                            it("sets the right dataSource") {
//                                let actual = subject.tableView.dataSource
//                                let expected = subject
//
//                                expect(actual) === expected
//                            }
//
//                            it("sets the right delegate") {
//                                let actual = subject.tableView.delegate
//                                let expected = subject
//
//                                expect(actual) === expected
//                            }
//
//                            it("sets the right separatorStyle") {
//                                let actual = subject.tableView.separatorStyle
//                                let expected = UITableViewCell.SeparatorStyle.none
//
//                                expect(actual) == expected
//                            }
//
//                            it("sets the right boolean on isScrollEnabled") {
//                                let actual = subject.tableView.isScrollEnabled
//
//                                expect(actual).to(beFalse())
//                            }
//
//                            it("sets the right value for the tableViewTopConstraint constant") {
//                                let actual = subject.tableViewTopConstraint.constant
//                                let expected = fakeViewModel?.tableViewTopConstraint.rawValue
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        describe("dimmer view") {
//                            it("sets user interaction enabled to true on the dimmer view") {
//                                let actual = subject.dimmerView.isUserInteractionEnabled
//
//                                expect(actual).to(beTrue())
//                            }
//
//                            describe("dimmer view tap gesture setup") {
//                                it("adds a tap gesture recognizer to the dimmer view") {
//                                    let actual = subject
//                                        .dimmerView
//                                        .gestureRecognizers?
//                                        .contains { $0.isKind(of: UITapGestureRecognizer.self) }
//
//                                    expect(actual).to(beTrue())
//                                }
//                            }
//                        }
//
//                        describe("close button") {
//                            describe("viewModel's showCloseButton property value") {
//                                context("true") {
//                                    beforeEach {
//                                        fakeViewModel.showCloseButton = true
//                                        subject.viewModel = fakeViewModel
//
//                                        subject.viewDidLoad()
//                                    }
//                                    describe("image") {
//                                        context("normal state") {
//                                            it("calls mavenImage's fromFile method with the right case") {
//                                                let actual = fakeMavenImage.fromFileCapturedImageNamedParam[0]
//                                                let expected = ImageName.closeBlueGray
//
//                                                expect(actual) == expected
//                                            }
//
//                                            it("sets the right image for normal state") {
//                                                let actual = subject.closeButton.image(for: .normal)?.pngData()
//                                                let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//
//                                                expect(actual) == expected
//                                            }
//                                        }
//
//                                        context("highlighted state") {
//                                            it("calls mavenImage's fromFile method with the right case") {
//                                                let actual = fakeMavenImage.fromFileCapturedImageNamedParam[1]
//                                                let expected = ImageName.closeHighlighted
//
//                                                expect(actual) == expected
//                                            }
//
//                                            it("sets the right image for normal state") {
//                                                let actual = subject.closeButton.image(for: .highlighted)?.pngData()
//                                                let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//
//                                                expect(actual) == expected
//                                            }
//                                        }
//                                    }
//                                }
//
//                                context("false") {
//                                    beforeEach {
//                                        fakeViewModel.showCloseButton = false
//                                        subject.viewModel = fakeViewModel
//
//                                        subject.viewDidLoad()
//                                    }
//
//                                    it("hides the close button") {
//                                        let actual = subject.closeButton.isHidden
//
//                                        expect(actual).to(beTrue())
//                                    }
//                                }
//                            }
//                        }
//
//                        describe("titleLabel") {
//                            it("sets the right text") {
//                                let actual = subject.titleLabel.text
//                                let expected = fakeViewModel.titleText
//
//                                expect(actual) == expected
//                            }
//                            describe("text color") {
//                                it("calls the MavenColors' get method with the right case") {
//                                    let actual = fakeMavenColors.getCapturedColorParam[2]
//                                    let expected = MavenColor.labelPrimary
//
//                                    expect(actual) == expected
//                                }
//
//                                it("sets the right color") {
//                                    let actual = subject.titleLabel.textColor.cgColor
//                                    let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                }
//            }
//        }
//
//        // MARK: - UITableViewDataSource
//
//        describe("UITableViewDataSource") {
//            describe("numberOfSections(in:)") {
//                beforeEach {
//                    fakeViewModel.stubNumberOfSections = 45
//                }
//
//                it("returns the right number") {
//                    let actual = subject.numberOfSections(in: subject.tableView)
//                    let expected = fakeViewModel.stubNumberOfSections
//
//                    expect(actual) == expected
//                }
//            }
//            describe("tableView(_:numberOfRowsInSection:)") {
//                beforeEach {
//                    fakeViewModel.numberOfRowsInSectionStubReturn = 99
//                }
//
//                it("returns the right number") {
//                    let actual = subject.tableView(subject.tableView, numberOfRowsInSection: 0)
//                    let expected = fakeViewModel.numberOfRowsInSectionStubReturn
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("tableView(_:cellForRowAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                var fakeCell: UITableViewCell!
//                var returnedCell: UITableViewCell!
//                beforeEach {
//                    fakeCell = UITableViewCell()
//                    fakeViewModel.getCellStubReturn = fakeCell
//
//                    returnedCell = subject.tableView(subject.tableView, cellForRowAt: indexPath)
//                }
//
//                it("calls the view model's getCell method with the right indexPath") {
//                    let actual = fakeViewModel.getCellCapturedIndexPathParam
//                    let expected = indexPath
//
//                    expect(actual) == expected
//                }
//
//                it("calls the view model's getCell method with the right tableView") {
//                    let actual = fakeViewModel.getCellCapturedTableViewParam
//                    let expected = subject.tableView
//
//                    expect(actual) === expected
//                }
//
//                it("returns the right cell") {
//                    let actual = returnedCell
//                    let expected = fakeCell
//
//                    expect(actual) === expected
//                }
//            }
//        }
//
//        // MARK: - UITableViewDelegate
//
//        describe("UITableViewDelegate") {
//            describe("tableView(_:heightForRowAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                var returnedValue: CGFloat!
//                beforeEach {
//                    fakeViewModel.heightForRowStubReturn = 987
//
//                    returnedValue = subject.tableView(subject.tableView, heightForRowAt: indexPath)
//                }
//
//                it("calls the view model's getCell method with the right tableView") {
//                    let actual = fakeViewModel.heightForRowCapturedIndexPathParam
//                    let expected = indexPath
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
//            describe("tableView(_:didSelectRowAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//
//                beforeEach {
//                    subject.tableView(subject.tableView, didSelectRowAt: indexPath)
//                }
//
//                it("calls the view model's rowSelected method with the right indexPath") {
//                    let actual = fakeViewModel.rowSelectedCapturedIndexPathParam
//                    let expected = indexPath
//
//                    expect(actual) == expected
//
//                }
//            }
//
//            describe("tableView(_:didHighlightRowAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//
//                beforeEach {
//                    subject.tableView(subject.tableView, didHighlightRowAt: indexPath)
//                }
//
//                it("calls the view model's rowSelected method with the right indexPath") {
//                    let actual = fakeViewModel.rowHighlightedCapturedIndexPathParam
//                    let expected = indexPath
//
//                    expect(actual) == expected
//
//                }
//            }
//
//            describe("tableView(_:didUnhighlightRowAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//
//                beforeEach {
//                    subject.tableView(subject.tableView, didUnhighlightRowAt: indexPath)
//                }
//
//                it("calls the view model's rowSelected method with the right indexPath") {
//                    let actual = fakeViewModel.rowUnhighlightedCapturedIndexPathParam
//                    let expected = indexPath
//
//                    expect(actual) == expected
//
//                }
//            }
//        }
//    }
//}
//
//class FakeBottomCardModalViewModel: BottomCardModalViewModelProtocol {
//    var titleText: String = ""
//
//    var showCloseButton: Bool = true
//
//    var stubNumberOfSections: Int?
//
//    var numberOfSections: Int {
//        stubNumberOfSections ?? 0
//    }
//
//    var stubScreenTimeoutMinutes: Double?
//
//    var screenTimeoutMinutes: Double {
//        stubScreenTimeoutMinutes ?? 0
//    }
//
//    var stubCellTypes: [UITableViewCell.Type]?
//
//    var cellTypes: [UITableViewCell.Type] {
//        stubCellTypes ?? []
//    }
//
//    var stubContentHeight: CGFloat?
//
//    var contentHeight: CGFloat {
//        stubContentHeight ?? 0
//    }
//
//    var stubTableViewTopConstraint: BottomCardModalViewController.TableViewTopConstraint?
//
//    var tableViewTopConstraint: BottomCardModalViewController.TableViewTopConstraint {
//        stubTableViewTopConstraint ?? .normal
//    }
//
//    var delegate: RadioButtonOptionsViewModelDelegate?
//
//    var viewControllerDelegate: BottomCardModalViewModelViewControllerDelegate?
//
//    var numberOfRowsInSectionCapturedSectionParam: Int?
//    var numberOfRowsInSectionStubReturn: Int?
//
//    func numberOfRowsInSection(_ section: Int) -> Int {
//        numberOfRowsInSectionCapturedSectionParam = section
//        return numberOfRowsInSectionStubReturn ?? 0
//    }
//
//    var getCellCapturedIndexPathParam: IndexPath?
//    var getCellCapturedTableViewParam: UITableView?
//    var getCellStubReturn: UITableViewCell?
//
//    func getCell(at indexPath: IndexPath, tableView: UITableView) -> UITableViewCell {
//        getCellCapturedIndexPathParam = indexPath
//        getCellCapturedTableViewParam = tableView
//        return getCellStubReturn ?? UITableViewCell()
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
//    var rowHighlightedCapturedIndexPathParam: IndexPath?
//
//    func rowHighlighted(at indexPath: IndexPath) {
//        rowHighlightedCapturedIndexPathParam = indexPath
//    }
//
//    var rowUnhighlightedCapturedIndexPathParam: IndexPath?
//
//    func rowUnhighlighted(at indexPath: IndexPath) {
//        rowUnhighlightedCapturedIndexPathParam = indexPath
//    }
//}
