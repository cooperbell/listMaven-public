//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ManageAccountViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: ManageAccountViewController!
//        var fakeViewModel: FakeManageAccountViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        var fakeMavenUIImage: FakeMavenUIImage!
//        var fakeAlertController: FakeMavenAlertController!
//
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "ManageAccountView",
//                bundle: nil)
//
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "ManageAccountView")
//                as? ManageAccountViewController
//
//            fakeViewModel = FakeManageAccountViewModel()
//            fakeControllerPresenter = FakeControllerPresenter()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            fakeMavenUIImage = FakeMavenUIImage()
//            fakeAlertController = FakeMavenAlertController()
//
//            subject.viewModel = fakeViewModel
//            subject.controllerPresenter = fakeControllerPresenter
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//            subject.mavenUIImage = fakeMavenUIImage
//            subject.mavenAlertController = fakeAlertController
//
//            subject.loadViewIfNeeded()
//        }
//
//        describe("viewDidLoad") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeMavenUIImage.fromFileStubReturn = ImageFactory.fakeImage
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
//                    describe("titleLabel") {
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[1]
//                                let expected = MavenColor.labelPrimary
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
//
//                    describe("back button") {
//                        describe("states") {
//                            context("normal") {
//                                describe("theme") {
//                                    context("light") {
//                                        beforeEach {
//                                            fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                            fakeMavenTheme.stubIsLight = true
//                                            subject.viewDidLoad()
//                                        }
//                                        it("calls MavenUIImage's fromFile method with the right image name") {
//                                            let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[0]
//                                            let expected = MavenUIImage.ImageName.arrowLeftDark
//
//                                            expect(actual) == expected
//                                        }
//
//                                        it("sets the right image") {
//                                            let actual = subject.backButton.image(for: .normal)?.pngData()
//                                            let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//
//                                            expect(actual) == expected
//                                        }
//                                    }
//
//                                    context("dark") {
//                                        beforeEach {
//                                            fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                            fakeMavenTheme.stubIsLight = false
//                                            subject.viewDidLoad()
//                                        }
//                                        it("calls MavenUIImage's fromFile method with the right image name") {
//                                            let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[0]
//                                            let expected = MavenUIImage.ImageName.arrowLeftWhite
//
//                                            expect(actual) == expected
//                                        }
//
//                                        it("sets the right image") {
//                                            let actual = subject.backButton.image(for: .normal)?.pngData()
//                                            let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//
//                                            expect(actual) == expected
//                                        }
//                                    }
//                                }
//                            }
//
//                            context("highlighted") {
//                                it("sets the right image") {
//                                    let actual = subject.backButton.image(for: .highlighted)?.pngData()
//                                    let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//
//                                    expect(actual) == expected
//                                }
//
//                                it("calls MavenUIImage's fromFile method with the right image name") {
//                                    let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[1]
//                                    let expected = MavenUIImage.ImageName.arrowLeftHighlighted
//
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                }
//
//                describe("subview setup") {
//                    describe("table view setup") {
//                        it("assigns the table view's data source to itself") {
//                            let actual = subject.tableView.dataSource
//                            let expected = subject
//
//                            expect(actual) === expected
//                        }
//
//                        it("sets the right delegate") {
//                            let actual = subject.tableView.delegate
//                            let expected = subject
//
//                            expect(actual) === expected
//                        }
//
//                        it("sets the right value for rowHeight") {
//                            let actual = subject.tableView.rowHeight
//                            let expected = UITableView.automaticDimension
//
//                            expect(actual) === expected
//                        }
//
//                        it("sets the right alwaysBounceVertical") {
//                            let actual = subject.tableView.alwaysBounceVertical
//
//                            expect(actual).to(beFalse())
//                        }
//
//                        it("sets the right showsVerticalScrollIndicator style") {
//                            let actual = subject.tableView.showsVerticalScrollIndicator
//
//                            expect(actual).to(beFalse())
//                        }
//
//                        it("sets the right separator style") {
//                            let actual = subject.tableView.separatorStyle
//                            let expected = UITableViewCell.SeparatorStyle.none
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right background color") {
//                            let actual = subject.tableView.backgroundColor?.cgColor
//                            let expected = UIColor.clear.cgColor
//
//                            expect(actual) == expected
//                        }
//
//                        it("registers the ProfileOverviewTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "ProfileOverviewTableViewCell" }
//
//                            expect(actual).to(beTrue())
//                        }
//
//                        it("registers the TitleButtonTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "TitleButtonTableViewCell" }
//
//                            expect(actual).to(beTrue())
//                        }
//
//                        it("registers the SettingsTableViewHeaderCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "SettingsTableViewHeaderCell" }
//
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                }
//            }
//        }
//
//        // MARK: - UITableViewDataSource
//
//        describe("UITableViewDataSource") {
//            describe("tableView(:numberOfRowsInSection:)") {
//                var returnedValue: Int!
//
//                beforeEach {
//                    fakeViewModel.numberOfRowsInSectionStubReturn = 2
//                    returnedValue = subject.tableView(subject.tableView, numberOfRowsInSection: 0)
//                }
//
//                it("calls the view model's numberOfRowsInSection method with right right section param value") {
//                    let actual = fakeViewModel.numberOfRowsInSectionCapturedSectionParam
//                    let expected = 0
//
//                    expect(actual) == expected
//                }
//
//                it("returns the right number") {
//                    let actual = returnedValue
//                    let expected = fakeViewModel.numberOfRowsInSectionStubReturn
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("tableView(:cellForRowAt:)") {
//                describe("row type") {
//                    context("profile overview") {
//                        let indexPath = IndexPath(row: 0, section: 0)
//                        var returnedCell: UITableViewCell!
//                        beforeEach {
//                            fakeViewModel.getRowTypeStubReturn = .profileOverview
//                            fakeViewModel.getProfileOverviewCellViewModelStubReturn = FakeProfileOverviewTableViewCellViewModel()
//                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: indexPath)
//                        }
//
//                        it("returns a cell of the right type") {
//                            let actual = returnedCell
//                            let expected = ProfileOverviewTableViewCell.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//
//                        it("calls the view model's getProfileOverviewCellViewModel method") {
//                            let actual = fakeViewModel.getProfileOverviewCellViewModelCalled
//
//                            expect(actual).to(beTrue())
//                        }
//
//                        it("sets the right view model on the cell") {
//                            let actual = (returnedCell as? ProfileOverviewTableViewCell)?.viewModel
//                            let expected = fakeViewModel.getProfileOverviewCellViewModelStubReturn
//
//                            expect(actual) === expected
//                        }
//                    }
//
//                    context("logout") {
//                        let indexPath = IndexPath(row: 0, section: 0)
//                        var returnedCell: UITableViewCell!
//                        beforeEach {
//                            fakeViewModel.getRowTypeStubReturn = .logout
//                            fakeViewModel.getLogoutViewModelStubReturn = FakeTitleButtonTableViewCellViewModel()
//                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: indexPath)
//                        }
//
//                        it("returns a cell of the right type") {
//                            let actual = returnedCell
//                            let expected = TitleButtonTableViewCell.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//
//                        it("calls the view model's getLogoutViewModel method") {
//                            let actual = fakeViewModel.getLogoutViewModelCalled
//
//                            expect(actual).to(beTrue())
//                        }
//
//                        it("sets the right view model on the cell") {
//                            let actual = (returnedCell as? TitleButtonTableViewCell)?.viewModel
//                            let expected = fakeViewModel.getLogoutViewModelStubReturn
//
//                            expect(actual) === expected
//                        }
//                    }
//
//                    context("updateUserName") {
//                        let indexPath = IndexPath(row: 0, section: 0)
//                        var returnedCell: UITableViewCell!
//                        beforeEach {
//                            fakeViewModel.getRowTypeStubReturn = .updateUserName
//                            fakeViewModel.getUpdateUserNameCellViewModelStubReturn = FakeTitleButtonTableViewCellViewModel()
//                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: indexPath)
//                        }
//
//                        it("returns a cell of the right type") {
//                            let actual = returnedCell
//                            let expected = TitleButtonTableViewCell.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//
//                        it("calls the view model's getUpdateUserNameCellViewModel method") {
//                            let actual = fakeViewModel.getUpdateUserNameCellViewModelCalled
//
//                            expect(actual).to(beTrue())
//                        }
//
//                        it("sets the right view model on the cell") {
//                            let actual = (returnedCell as? TitleButtonTableViewCell)?.viewModel
//                            let expected = fakeViewModel.getUpdateUserNameCellViewModelStubReturn
//
//                            expect(actual) === expected
//                        }
//                    }
//
//                    context("removeAccount") {
//                        let indexPath = IndexPath(row: 0, section: 0)
//                        var returnedCell: UITableViewCell!
//                        beforeEach {
//                            fakeViewModel.getRowTypeStubReturn = .removeAccount
//                            fakeViewModel.getRemoveAccountCellViewModelStubReturn = FakeTitleButtonTableViewCellViewModel()
//                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: indexPath)
//                        }
//
//                        it("returns a cell of the right type") {
//                            let actual = returnedCell
//                            let expected = TitleButtonTableViewCell.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//
//                        it("calls the view model's getRemoveAccountCellViewModel method") {
//                            let actual = fakeViewModel.getRemoveAccountCellViewModelCalled
//
//                            expect(actual).to(beTrue())
//                        }
//
//                        it("sets the right view model on the cell") {
//                            let actual = (returnedCell as? TitleButtonTableViewCell)?.viewModel
//                            let expected = fakeViewModel.getRemoveAccountCellViewModelStubReturn
//
//                            expect(actual) === expected
//                        }
//                    }
//                }
//            }
//        }
//
//        // MARK: - UITableViewDelegate
//
//        describe("UITableViewDelegate") {
//            describe("tableView(:estimatedHeightForRowAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                var returnedValue: CGFloat?
//
//                beforeEach {
//                    fakeViewModel.getHeightForRowStubReturn = 77
//                    returnedValue = subject.tableView(subject.tableView, estimatedHeightForRowAt: indexPath)
//                }
//
//                it("calls the view model's heightForRow method with the right row") {
//                    let actual = fakeViewModel.getHeightForRowCapturedIndexPath
//                    let expected = indexPath
//
//                    expect(actual) == expected
//                }
//
//                it("returns the right number") {
//                    let actual = returnedValue
//                    let expected = fakeViewModel.getHeightForRowStubReturn
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("tableView(:didSelectRowAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                beforeEach {
//                    subject.tableView(subject.tableView, didSelectRowAt: indexPath)
//                }
//
//                it("calls the viewModel's rowTapped with the right indexPath") {
//                    let actual = fakeViewModel.rowTappedCapturedIndexPath
//                    let expected = indexPath
//
//                    expect(actual) == expected
//                }
//            }
//
////            describe("tableView(:didHighlightRowAt:)") {
////                let indexPath = IndexPath(row: 0, section: 0)
////                beforeEach {
////                    fakeMavenColors.getCapturedColorParam = []
////                    subject.tableView(subject.tableView, didHighlightRowAt: indexPath)
////                }
////
////                it("calls the viewModel's rowTapped with the right indexPath") {
////                    let actual = fakeMavenColors.getCapturedColorParam[0]
////                    let expected = MavenColor.highlightedPrimary
////
////                    expect(actual) == expected
////                }
////            }
//        }
//
//        // MARK: - ManageAccountViewModelViewControllerDelegate
//
//        describe("ManageAccountViewModelViewControllerDelegate") {
//            describe("manageAccountViewModelShowTextfieldAlert(_:)") {
//                let fakeTitle = "fakeTitle"
//                let fakeMessage = "fakeMessage"
//                let fakeDefaultText = "fakeDefaultText"
//                var capturedCompletion: String?
//
//                beforeEach {
//                    fakeAlertController.showTextfieldAlertStubCompletion = "fakeCompletionValue"
//
//                    subject.manageAccountViewModelShowTextfieldAlert(
//                        fakeViewModel,
//                        title: fakeTitle,
//                        message: fakeMessage,
//                        defaultText: fakeDefaultText) { capturedCompletion = $0 }
//                }
//
//                it("calls the MavenAlertController's ShowTextfieldAlert method with the right View Controller param") {
//                    let actual = fakeAlertController.showTextfieldAlertCapturedFromParam
//                    let expected = subject
//
//                    expect(actual) === expected
//                }
//
//                it("calls the MavenAlertController's ShowTextfieldAlert method with the right title param") {
//                    let actual = fakeAlertController.showTextfieldAlertCapturedTitleParam
//                    let expected = fakeTitle
//
//                    expect(actual) == expected
//                }
//
//                it("calls the MavenAlertController's ShowTextfieldAlert method with the right message param") {
//                    let actual = fakeAlertController.showTextfieldAlertCapturedMessageParam
//                    let expected = fakeMessage
//
//                    expect(actual) == expected
//                }
//
//                it("calls the MavenAlertController's ShowTextfieldAlert method with the right message param") {
//                    let actual = fakeAlertController.showTextfieldAlertCapturedDefaultTextParam
//                    let expected = fakeDefaultText
//
//                    expect(actual) == expected
//                }
//
//                it("propagates back the right value") {
//                    let actual = capturedCompletion
//                    let expected = fakeAlertController.showTextfieldAlertStubCompletion
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("manageAccountViewModelPresentBottomCardModalView(_:withViewModel:)") {
//                var fakeBottomCardViewModel: FakeBottomCardModalViewModel!
//                beforeEach {
//                    fakeBottomCardViewModel = FakeBottomCardModalViewModel()
//                    subject.manageAccountViewModelPresentBottomCardModalView(fakeViewModel, withViewModel: fakeBottomCardViewModel)
//                }
//
//                it("presents a view of the right type") {
//                    let actual = fakeControllerPresenter.capturedPresentedController
//                    let expected = BottomCardModalViewController.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//
//                it("gives the view controller the right view model") {
//                    let actual = (fakeControllerPresenter.capturedPresentedController as? BottomCardModalViewController)?.viewModel
//                    let expected = fakeBottomCardViewModel
//
//                    expect(actual) === expected
//                }
//
//                it("assigns the view controller the right value for modalPresentationStyle") {
//                    let actual = fakeControllerPresenter.capturedPresentedController?.modalPresentationStyle
//                    let expected = UIModalPresentationStyle.overFullScreen
//
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeManageAccountViewModel: ManageAccountViewModelProtocol {
//    func getLargeTitleTableViewHeaderViewModel(
//        for section: Int
//    ) -> listMaven.LargeTitleTableViewHeaderViewModelProtocol {
//        FakeLargeTitleTableViewHeaderViewModel()
//    }
//
//    var stubTitleText: String?
//
//    var titleText: String {
//        stubTitleText ?? ""
//    }
//
//    var environmentText: String?
//
//    var sessionManager: SessionManagerProtocol?
//
//    var colors: MavenColorsProtocol = FakeMavenColors()
//
//    var delegate: ManageAccountViewModelDelegate?
//
//    var viewControllerDelegate: ManageAccountViewModelViewControllerDelegate?
//
//    var numberOfRowsInSectionCapturedSectionParam: Int?
//    var numberOfRowsInSectionStubReturn: Int?
//
//    func numberOfRowsInSection(_ section: Int) -> Int {
//        numberOfRowsInSectionCapturedSectionParam = section
//        return numberOfRowsInSectionStubReturn ?? 0
//    }
//
//    var getRowTypeCapturedIndexPath: IndexPath?
//    var getRowTypeStubReturn: ManageAccountViewRowType?
//
//    func getRowType(at indexPath: IndexPath) -> ManageAccountViewRowType {
//        getRowTypeCapturedIndexPath = indexPath
//        return getRowTypeStubReturn ?? .profileOverview
//
//    }
//
//    var getHeightForRowCapturedIndexPath: IndexPath?
//    var getHeightForRowStubReturn: CGFloat?
//
//    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
//        getHeightForRowCapturedIndexPath = indexPath
//        return getHeightForRowStubReturn ?? 0
//    }
//
//    var rowTappedCapturedIndexPath: IndexPath?
//
//    func rowTapped(at indexPath: IndexPath) {
//        rowTappedCapturedIndexPath = indexPath
//    }
//
//    var getSectionTitleCapturedIndexPath: IndexPath?
//    var getSectionTitleStubReturn: String?
//
//    func getSectionTitle(at indexPath: IndexPath) -> String {
//        getSectionTitleCapturedIndexPath = indexPath
//        return getSectionTitleStubReturn ?? ""
//    }
//
//    var getProfileOverviewCellViewModelCalled = false
//    var getProfileOverviewCellViewModelStubReturn: ProfileOverviewTableViewCellViewModelProtocol?
//
//    func getProfileOverviewCellViewModel() -> ProfileOverviewTableViewCellViewModelProtocol {
//        getProfileOverviewCellViewModelCalled = true
//        return
//            getProfileOverviewCellViewModelStubReturn ??
//            FakeProfileOverviewTableViewCellViewModel()
//    }
//
//    var getLogoutViewModelCalled = false
//    var getLogoutViewModelStubReturn: TitleButtonTableViewCellViewModelProtocol?
//
//    func getLogoutViewModel() -> TitleButtonTableViewCellViewModelProtocol {
//        getLogoutViewModelCalled = true
//        return getLogoutViewModelStubReturn ?? FakeTitleButtonTableViewCellViewModel()
//    }
//
//    var getUpdateUserNameCellViewModelCalled = false
//    var getUpdateUserNameCellViewModelStubReturn: TitleButtonTableViewCellViewModelProtocol?
//
//    func getUpdateUserNameCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
//        getUpdateUserNameCellViewModelCalled = true
//        return
//            getUpdateUserNameCellViewModelStubReturn ??
//            FakeTitleButtonTableViewCellViewModel()
//    }
//
//    var getChangePasswordCellViewModelCalled = false
//    var getChangePasswordCellViewModelStubReturn: TitleButtonTableViewCellViewModelProtocol?
//
//    func getChangePasswordCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
//        getChangePasswordCellViewModelCalled = true
//        return
//            getChangePasswordCellViewModelStubReturn ??
//            FakeTitleButtonTableViewCellViewModel()
//    }
//
//    var getRemoveAccountCellViewModelCalled = false
//    var getRemoveAccountCellViewModelStubReturn: TitleButtonTableViewCellViewModelProtocol?
//
//    func getRemoveAccountCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
//        getRemoveAccountCellViewModelCalled = true
//        return
//            getRemoveAccountCellViewModelStubReturn ??
//            FakeTitleButtonTableViewCellViewModel()
//    }
//}
