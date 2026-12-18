//import Quick
//import Nimble
//
//@testable import listMaven
//import CoreGraphics
//
//class SettingsViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: SettingsViewController!
//        var fakeViewModel: FakeSettingsViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "SettingsView",
//                bundle: nil)
//
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "SettingsView")
//                as? SettingsViewController
//
//            fakeViewModel = FakeSettingsViewModel()
//            fakeControllerPresenter = FakeControllerPresenter()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//
//            subject.viewModel = fakeViewModel
//            subject.controllerPresenter = fakeControllerPresenter
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//
//            subject.loadViewIfNeeded()
//        }
//
//        // MARK: - viewDidLoad
//
//        describe("viewDidLoad") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                subject.viewDidLoad()
//            }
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
//                        it("registers the ProfileNameTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "ProfileNameTableViewCell" }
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
//                        it("registers the TitleSubtitleTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "TitleSubtitleTableViewCell" }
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
//
//                    describe("view tap recognizer") {
//                        it("adds a UITapGestureRecognizer to the dinmer view") {
//                            let actual = subject.view.gestureRecognizers?[0]
//                            let expected = UITapGestureRecognizer.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//                    }
//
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
//            describe("tableView(:heightForRowAt:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                var returnedValue: CGFloat?
//
//                beforeEach {
//                    fakeViewModel.getHeightForRowStubReturn = 77
//                    returnedValue = subject.tableView(subject.tableView, heightForRowAt: fakeIndexPath)
//                }
//
//                it("calls the view model's heightForRowAt method with the right row") {
//                    let actual = fakeViewModel.getHeightForRowCapturedIndexPathParam
//                    let expected = fakeIndexPath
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
//            describe("tableView(:cellForRowAt:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                context("header row type") {
//                    context("profile") {
//                        var returnedCell: UITableViewCell!
//                        beforeEach {
//                            fakeViewModel.getRowTypeStubReturn = .header(.profile)
//                            fakeViewModel.getSectionTitleStubReturn = "fakeSectionTitle"
//                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
//                        }
//
//                        it("returns a cell of the right type") {
//                            let actual = returnedCell
//                            let expected = SettingsTableViewHeaderCell.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//
//                        it("calls the view model's getSectionTitle method with the right indexPath") {
//                            let actual = fakeViewModel.getSectionTitleCapturedIndexPath
//                            let expected = fakeIndexPath
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the titleText on the cell correctly") {
//                            let actual = (returnedCell as? SettingsTableViewHeaderCell)?.titleText
//                            let expected = fakeViewModel.getSectionTitleStubReturn
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//
//                context("profile section row type") {
//                    context("profile overview") {
//                        var returnedCell: UITableViewCell!
//                        beforeEach {
//                            fakeViewModel.getRowTypeStubReturn = .profile(.profileOverview)
//                            fakeViewModel.getProfileOverviewCellViewModelStubReturn = FakeProfileOverviewTableViewCellViewModel()
//                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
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
//                    context("manageAccount") {
//                        var returnedCell: UITableViewCell!
//                        beforeEach {
//                            fakeViewModel.getRowTypeStubReturn = .profile(.manageAccount)
//                            fakeViewModel.getManageAccountCellViewModelStubReturn = FakeTitleButtonTableViewCellViewModel()
//                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
//                        }
//
//                        it("returns a cell of the right type") {
//                            let actual = returnedCell
//                            let expected = TitleButtonTableViewCell.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//
//                        it("calls the view model's getSetupAccountCellViewModel method") {
//                            let actual = fakeViewModel.getManageAccountCellViewModelCalled
//
//                            expect(actual).to(beTrue())
//                        }
//
//                        it("sets the right view model on the cell") {
//                            let actual = (returnedCell as? TitleButtonTableViewCell)?.viewModel
//                            let expected = fakeViewModel.getManageAccountCellViewModelStubReturn
//
//                            expect(actual) === expected
//                        }
//                    }
//
//                    context("setupAccount") {
//                        var returnedCell: UITableViewCell!
//                        beforeEach {
//                            fakeViewModel.getRowTypeStubReturn = .profile(.setupAccount)
//                            fakeViewModel.getSetupAccountCellViewModelStubReturnValue = FakeTitleSubtitleTableViewCellViewModel()
//                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
//                        }
//
//                        it("returns a cell of the right type") {
//                            let actual = returnedCell
//                            let expected = TitleSubtitleTableViewCell.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//
//                        it("calls the view model's getSetupAccountCellViewModel method") {
//                            let actual = fakeViewModel.getSetupAccountCellViewModelCalled
//
//                            expect(actual).to(beTrue())
//                        }
//
//                        it("sets the right view model on the cell") {
//                            let actual = (returnedCell as? TitleSubtitleTableViewCell)?.viewModel
//                            let expected = fakeViewModel.getSetupAccountCellViewModelStubReturnValue
//
//                            expect(actual) === expected
//                        }
//                    }
//
//                    context("name") {
//                        var returnedCell: UITableViewCell!
//                        beforeEach {
//                            fakeViewModel.getRowTypeStubReturn = .profile(.name)
//                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
//                        }
//
//                        it("returns a cell of the right type") {
//                            let actual = returnedCell
//                            let expected = ProfileNameTableViewCell.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//                    }
//                }
//
////                context("dataManagement section row type") {
////                    context("deleteSavedAllItemsHistory") {
////                        var returnedCell: UITableViewCell!
////                        beforeEach {
////                            fakeViewModel.getRowTypeStubReturn = .dataManagement(.deleteAllListData)
////                            fakeViewModel.getDataManagementTableViewCellModelStubReturnValue = FakeTitleButtonTableViewCellViewModel()
////                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
////                        }
////
////                        it("returns a cell of the right type") {
////                            let actual = returnedCell
////                            let expected = TitleButtonTableViewCell.self
////
////                            expect(actual).to(beAnInstanceOf(expected))
////                        }
////
////                        it("assigns the cell's delegate to the subject's viewModel") {
////                            let actual = (returnedCell as? TitleButtonTableViewCell)?.delegate
////                            let expected = subject.viewModel
////
////                            expect(actual) === expected
////                        }
////
////                        it("calls the view model's getDataManagementTableViewCellModel method wtih the right row param value") {
////                            let actual = fakeViewModel.getDataManagementTableViewCellModelCapturedForRowParam
////                            let expected = fakeIndexPath.row
////
////                            expect(actual) == expected
////                        }
////
////                        it("sets the right view model on the cell") {
////                            let actual = (returnedCell as? TitleButtonTableViewCell)?.viewModel
////                            let expected = fakeViewModel.getDataManagementTableViewCellModelStubReturnValue
////
////                            expect(actual) === expected
////                        }
////                    }
////
////                    context("deleteAllListData") {
////                        var returnedCell: UITableViewCell!
////                        beforeEach {
////                            fakeViewModel.getRowTypeStubReturn = .dataManagement(.deleteAllListData)
////                            fakeViewModel.getDataManagementTableViewCellModelStubReturnValue = FakeTitleButtonTableViewCellViewModel()
////                            returnedCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
////                        }
////
////                        it("returns a cell of the right type") {
////                            let actual = returnedCell
////                            let expected = TitleButtonTableViewCell.self
////
////                            expect(actual).to(beAnInstanceOf(expected))
////                        }
////
////                        it("assigns the cell's delegate to the subject's viewModel") {
////                            let actual = (returnedCell as? TitleButtonTableViewCell)?.delegate
////                            let expected = subject.viewModel
////
////                            expect(actual) === expected
////                        }
////
////                        it("calls the view model's getDataManagementTableViewCellModel method wtih the right row param value") {
////                            let actual = fakeViewModel.getDataManagementTableViewCellModelCapturedForRowParam
////                            let expected = fakeIndexPath.row
////
////                            expect(actual) == expected
////                        }
////
////                        it("sets the right view model on the cell") {
////                            let actual = (returnedCell as? TitleButtonTableViewCell)?.viewModel
////                            let expected = fakeViewModel.getDataManagementTableViewCellModelStubReturnValue
////
////                            expect(actual) === expected
////                        }
////                    }
////                }
//            }
//        }
//
//        // MARK: - UITableViewDelegate
//
//        describe("UITableViewDelegate") {
//            describe("tableView(_:viewForHeaderInSection:)") {
//                let section = 0
//                beforeEach {
//                    _ = subject.tableView(subject.tableView, viewForHeaderInSection: section)
//                }
//
//                it("calls the view model's getLargeTitleTableViewHeaderViewModel method with the right section") {
//                    let actual = fakeViewModel?.getLargeTitleTableViewHeaderViewModelCapturedSectionParam
//                    let expected = section
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("tableView(_:heightForHeaderInSection:)") {
//                var returnedHeight: CGFloat?
//                beforeEach {
//                    returnedHeight = subject.tableView(subject.tableView, heightForHeaderInSection: 0)
//                }
//
//                it("calls the view model's getLargeTitleTableViewHeaderViewModel method with the right section") {
//                    let actual = returnedHeight
//                    let expected: CGFloat = 70
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("tableView(_:didSelectRowAt:)") {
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
//        }
//
//        // MARK: - SettingsViewModelViewControllerDelegate
//
//        describe("SettingsViewModelViewControllerDelegate") {
//            describe("settingsViewModelDisplayVerifyDeleteAlert") {
//                let fakeTitle = "fakeTitle"
//                let fakeMessage = "fakeMessage"
//                beforeEach {
//                    subject.settingsViewModelDisplayVerifyDeleteAlert(fakeViewModel, withTitle: fakeTitle, withMessage: fakeMessage) { actualBool in }
//                }
//
//                it("displays an alert") {
//                    let actual = fakeControllerPresenter.capturedPresentedController
//                    let expected = UIAlertController.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//
//                it("displays the right title on the alert") {
//                    let actual = (fakeControllerPresenter.capturedPresentedController as? UIAlertController)?.title
//                    let expected = fakeTitle
//
//                    expect(actual) == expected
//                }
//
//                it("displays the right message on the alert") {
//                    let actual = (fakeControllerPresenter.capturedPresentedController as? UIAlertController)?.message
//                    let expected = fakeMessage
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("settingsViewModelDisplayAlert") {
//                let fakeTitle = "fakeTitle"
//                let fakeMessage = "fakeMessage"
//                beforeEach {
//                    subject.settingsViewModelDisplayAlert(fakeViewModel, withTitle: fakeTitle, withMessage: fakeMessage)
//                }
//
//                it("displays an alert") {
//                    let actual = fakeControllerPresenter.capturedPresentedController
//                    let expected = UIAlertController.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//
//                it("displays the right title on the alert") {
//                    let actual = (fakeControllerPresenter.capturedPresentedController as? UIAlertController)?.title
//                    let expected = fakeTitle
//
//                    expect(actual) == expected
//                }
//
//                it("displays the right message on the alert") {
//                    let actual = (fakeControllerPresenter.capturedPresentedController as? UIAlertController)?.message
//                    let expected = fakeMessage
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("settingsViewModelShowUIActivityViewController") {
//                let fakeItems: [Any] = ["hello"]
//                beforeEach {
//                    subject.settingsViewModelShowUIActivityViewController(fakeViewModel, withItems: fakeItems)
//                }
//
//                it("presents the right view controller type") {
//                    let actual = fakeControllerPresenter.capturedPresentedController
//                    let expected = UIActivityViewController.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//        }
//    }
//}
//
//class FakeSettingsViewModel: SettingsViewModelProtocol {
//    var categoriesViewModelDelegate: listMaven.SettingsViewModelCategoriesViewModelDelegate?
//
//    func getGeneralSectionTableViewCellViewModel(at indexPath: IndexPath) -> listMaven.TitleButtonTableViewCellViewModelProtocol? {
//        nil
//    }
//
//    func getMoreSectionTableViewCellViewModel(at indexPath: IndexPath) -> listMaven.TitleButtonTableViewCellViewModelProtocol? {
//        nil
//    }
//
//    func getAppInfoTableViewCellViewModel() -> listMaven.AppInfoTableViewCellViewModelProtocol {
//        AppInfoTableViewCellViewModel()
//    }
//
//    var dataSource: [SettingsRowType] = []
//
//    var sessionManager: SessionManagerProtocol?
//
//    var mavenImage: MavenImageProtocol = FakeMavenImage()
//
//    var colors: MavenColorsProtocol = FakeMavenColors()
//
//    var delegate: SettingsViewModelDelegate?
//
//    var viewControllerDelegate: SettingsViewModelViewControllerDelegate?
//
//    var manageAccountViewDelegate: SettingsViewModelManageAccountViewDelegate?
//
//    var numberOfRowsInSectionCapturedSectionParam: Int?
//    var numberOfRowsInSectionStubReturn: Int?
//
//    func numberOfRowsInSection(_ section: Int) -> Int {
//        numberOfRowsInSectionCapturedSectionParam = section
//        return numberOfRowsInSectionStubReturn ?? 0
//    }
//
//    var getHeightForRowCapturedIndexPathParam: IndexPath?
//    var getHeightForRowStubReturn: CGFloat?
//
//    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
//        getHeightForRowCapturedIndexPathParam = indexPath
//        return getHeightForRowStubReturn ?? 0
//    }
//
//    var rowTappedCapturedIndexPath: IndexPath?
//
//    func rowTapped(indexPath: IndexPath) {
//        rowTappedCapturedIndexPath = indexPath
//    }
//
//    var getRowTypeCapturedIndexPath: IndexPath?
//    var getRowTypeStubReturn: SettingsRowType?
//
//    func getRowType(at indexPath: IndexPath) -> SettingsRowType {
//        getRowTypeCapturedIndexPath = indexPath
//        return getRowTypeStubReturn ?? .header(.profile)
//    }
//
//    var getLargeTitleTableViewHeaderViewModelCapturedSectionParam: Int?
//    var getLargeTitleTableViewHeaderViewModelStubReturn: FakeLargeTitleTableViewHeaderViewModel?
//
//    func getLargeTitleTableViewHeaderViewModel(
//        for section: Int
//    ) -> LargeTitleTableViewHeaderViewModelProtocol {
//        getLargeTitleTableViewHeaderViewModelCapturedSectionParam = section
//        return getLargeTitleTableViewHeaderViewModelStubReturn ?? FakeLargeTitleTableViewHeaderViewModel()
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
//    var getManageAccountCellViewModelCalled = false
//    var getManageAccountCellViewModelStubReturn: TitleButtonTableViewCellViewModelProtocol?
//
//    func getManageAccountCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
//        getManageAccountCellViewModelCalled = true
//        return
//            getManageAccountCellViewModelStubReturn ??
//            FakeTitleButtonTableViewCellViewModel()
//    }
//
//    var getSetupAccountCellViewModelCalled = false
//    var getSetupAccountCellViewModelStubReturnValue: TitleSubtitleTableViewCellViewModelProtocol?
//
//    func getSetupAccountCellViewModel() -> TitleSubtitleTableViewCellViewModelProtocol {
//        getSetupAccountCellViewModelCalled = true
//        return
//            getSetupAccountCellViewModelStubReturnValue ??
//            FakeTitleSubtitleTableViewCellViewModel()
//    }
//
//    var getProfileNameTableViewCellViewModelCalled = false
//    var getProfileNameTableViewCellViewModelStubReturnValue: ProfileNameTableViewCellViewModelProtocol?
//
//    func getProfileNameTableViewCellViewModel(
//    ) -> ProfileNameTableViewCellViewModelProtocol {
//        getProfileNameTableViewCellViewModelCalled = true
//        return
//            getProfileNameTableViewCellViewModelStubReturnValue ??
//            FakeProfileNameTableViewCellViewModel()
//    }
//
//    var getAppearanceTableViewCellViewModelCapturedIndexPath: IndexPath?
//    var getAppearanceTableViewCellViewModelStubReturn: TitleSubtitleTableViewCellViewModelProtocol?
//
//    func getAppearanceTableViewCellViewModel(
//        at indexPath: IndexPath
//    ) -> TitleSubtitleTableViewCellViewModelProtocol {
//        getAppearanceTableViewCellViewModelCapturedIndexPath = indexPath
//        return
//            getAppearanceTableViewCellViewModelStubReturn ??
//            FakeTitleSubtitleTableViewCellViewModel()
//    }
//
//    var getListsTableViewCellViewModelCapturedIndexPath: IndexPath?
//    var getListsTableViewCellViewModelStubReturn: TitleButtonTableViewCellViewModelProtocol?
//
//    func getListsTableViewCellViewModel(
//        at indexPath: IndexPath
//    ) -> TitleButtonTableViewCellViewModelProtocol {
//        getListsTableViewCellViewModelCapturedIndexPath = indexPath
//        return getListsTableViewCellViewModelStubReturn ?? FakeTitleButtonTableViewCellViewModel()
//    }
//
//    var getDataManagementTableViewCellModelCalled = false
//    var getDataManagementTableViewCellModelStubReturn: TitleButtonTableViewCellViewModelProtocol?
//
//    func getDataManagementTableViewCellModel() -> TitleButtonTableViewCellViewModelProtocol {
//        getDataManagementTableViewCellModelCalled = true
//        return getDataManagementTableViewCellModelStubReturn ?? FakeTitleButtonTableViewCellViewModel()
//    }
//
//    var getListSettingsViewModelCalled = false
//    var getListSettingsViewModelStubReturn: ListSettingsViewModelProtocol?
//
//    func getListSettingsViewModel() -> ListSettingsViewModelProtocol {
//        getListSettingsViewModelCalled = true
//        return getListSettingsViewModelStubReturn ?? FakeListSettingsViewModel()
//    }
//
//    var getAdvancedSettingsViewModelCalled = false
//    var getAdvancedSettingsViewModelStubReturn: AdvancedSettingsViewModelProtocol?
//
//    func getAdvancedSettingsViewModel() -> AdvancedSettingsViewModelProtocol {
//        getAdvancedSettingsViewModelCalled = true
//        return getAdvancedSettingsViewModelStubReturn ?? FakeAdvancedSettingsViewModel()
//    }
//
//    var getActionButtonTableViewCellViewModelCalled = false
//    var getActionButtonTableViewCellViewModelStubReturn: ActionButtonTableViewCellViewModelProtocol?
//
//    func getActionButtonTableViewCellViewModel() -> ActionButtonTableViewCellViewModelProtocol {
//        getActionButtonTableViewCellViewModelCalled = true
//        return
//            getActionButtonTableViewCellViewModelStubReturn ??
//            FakeActionButtonTableViewCellViewModel()
//    }
//
//    var getSpecialMessageSectionTableViewCellViewModelCalled = false
//    var getSpecialMessageSectionTableViewCellViewModelStubReturn: CenterTitleTableViewCellViewModelProtocol?
//
//    func getSpecialMessageSectionTableViewCellViewModel() -> CenterTitleTableViewCellViewModelProtocol {
//        getSpecialMessageSectionTableViewCellViewModelCalled = true
//        return
//            getSpecialMessageSectionTableViewCellViewModelStubReturn ??
//            FakeCenterTitleTableViewCellViewModel()
//    }
//
//    var getSectionTitleCapturedIndexPath: IndexPath?
//    var getSectionTitleStubReturn: String?
//
//    func getSectionTitle(at indexPath: IndexPath) -> String? {
//        getSectionTitleCapturedIndexPath = indexPath
//        return getSectionTitleStubReturn
//    }
//
//    var profileNameTableViewCellViewModelUpdateUserNameCapturedWithNameParam: String?
//
//    func profileNameTableViewCellViewModelUpdateUserName(
//        _ profileNameTableViewViewModelCell: ProfileNameTableViewCellViewModelProtocol,
//        withName name: String
//    ) {
//        profileNameTableViewCellViewModelUpdateUserNameCapturedWithNameParam = name
//    }
//
//    var manageItemCategoriesViewModelGetAllItemGategoriesCalled = false
//    var manageItemCategoriesViewModelGetAllItemGategoriesStubCompletion: [String]?
//
//    func manageItemCategoriesViewModelGetAllItemGategories(
//        _ manageItemCategoriesViewModel: CategoriesViewModelProtocol,
//        completion: @escaping ([String]) -> Void
//    ) {
//        manageItemCategoriesViewModelGetAllItemGategoriesCalled = true
//        completion(manageItemCategoriesViewModelGetAllItemGategoriesStubCompletion ?? [])
//    }
//
//    var addNewItemCategoryCapturedNameParam: String?
//    var addNewItemCategoryStubCompletion: Error?
//
//    func manageItemCategoriesViewModel(
//        _ manageItemCategoriesViewModel: CategoriesViewModelProtocol,
//        addNewItemCategory name: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        addNewItemCategoryCapturedNameParam = name
//        completion(addNewItemCategoryStubCompletion)
//    }
//
//    var removeCategoryCapturedCategory: String?
//    var removeCategoryStubCompletion: Error?
//
//    func manageItemCategoriesViewModel(
//        _ manageItemCategoriesViewModel: CategoriesViewModelProtocol,
//        removeCategory category: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        removeCategoryCapturedCategory = category
//        completion(removeCategoryStubCompletion)
//    }
//
//    var updateCategoryCapturedExistingCategoryParam: String?
//    var updateCategoryCapturedNewCategoryParam: String?
//    var updateCategoryStubCompletion: Error?
//
//    func manageItemCategoriesViewModel(
//        _ manageItemCategoriesViewModel: CategoriesViewModelProtocol,
//        updateCategory existingCategory: String,
//        to newCategory: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        updateCategoryCapturedExistingCategoryParam = existingCategory
//        updateCategoryCapturedNewCategoryParam = newCategory
//        completion(updateCategoryStubCompletion)
//    }
//
//    var leftJustifiedTitleTableViewCellRightButtonTappedCalled = false
//
//    func leftJustifiedTitleTableViewCellRightButtonTapped(
//        _ leftJustifiedTitleTableViewCell: TitleButtonTableViewCell
//    ) {
//        leftJustifiedTitleTableViewCellRightButtonTappedCalled = true
//    }
//
//    var actionButtonTableViewCellButtonTappedCalled = false
//    var actionButtonTableViewCellButtonTappedCapturedTagParam: Int?
//
//    func actionButtonTableViewCellViewModelActionButtonTapped(
//        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
//        withTag tag: Int?
//    ) {
//        actionButtonTableViewCellButtonTappedCalled = true
//        actionButtonTableViewCellButtonTappedCapturedTagParam = tag
//    }
//}
//
//// TODO: MOVE
//
//class FakeListSettingsViewModel: ListSettingsViewModelProtocol {
//    func getLargeTitleTableViewHeaderViewModel(for section: Int) -> listMaven.LargeTitleTableViewHeaderViewModelProtocol {
//        FakeLargeTitleTableViewHeaderViewModel()
//    }
//
//    var stubTitleText: String?
//
//    var titleText: String {
//        stubTitleText ?? ""
//    }
//
//    var colors: MavenColorsProtocol = FakeMavenColors()
//
//    var delegate: ListSettingsViewModelDelegate?
//
//    var viewControllerDelegate: ListSettingsViewModelViewControllerDelegate?
//
//    var numberOfRowsInSectionCapturedSectionParam: Int?
//    var numberOfRowsInSectionStubReturn: Int?
//
//    func numberOfRowsInSection(_ section: Int) -> Int {
//        numberOfRowsInSectionCapturedSectionParam = section
//        return numberOfRowsInSectionStubReturn ?? 0
//    }
//
//    var getRowTypeCapturedIndexPathParam: IndexPath?
//    var getRowTypeStubReturn: ListSettingsViewModel.RowType?
//
//    func getRowType(
//        at indexPath: IndexPath
//    ) -> ListSettingsViewModel.RowType {
//        getRowTypeCapturedIndexPathParam = indexPath
//        return getRowTypeStubReturn ?? .categorySorting
//    }
//
//    var getHeightForRowCapturedIndexPathParam: IndexPath?
//    var getHeightForRowStubReturn: CGFloat?
//
//    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
//        getHeightForRowCapturedIndexPathParam = indexPath
//        return getHeightForRowStubReturn ?? 0
//    }
//
//    var rowTappedCapturedIndexPathParam: IndexPath?
//
//    func rowTapped(at indexPath: IndexPath) {
//        rowTappedCapturedIndexPathParam = indexPath
//    }
//
//    var getSectionTitleCapturedIndexPathParam: IndexPath?
//    var getSectionTitleStubReturn: String?
//
//    func getSectionTitle(at indexPath: IndexPath) -> String {
//        getSectionTitleCapturedIndexPathParam = indexPath
//        return getSectionTitleStubReturn ?? ""
//    }
//
//    var getItemSortingCellViewModelStubReturn: TitleSubtitleTableViewCellViewModelProtocol?
//
//    func getItemSortingCellViewModel() -> TitleSubtitleTableViewCellViewModelProtocol {
//        getItemSortingCellViewModelStubReturn ?? FakeTitleSubtitleTableViewCellViewModel()
//    }
//
//    var getCategorySortingCellViewModelStubReturn: TitleSubtitleTableViewCellViewModelProtocol?
//
//    func getCategorySortingCellViewModel() -> TitleSubtitleTableViewCellViewModelProtocol {
//        getCategorySortingCellViewModelStubReturn ?? FakeTitleSubtitleTableViewCellViewModel()
//    }
//}
//
//class FakeAdvancedSettingsViewModel: AdvancedSettingsViewModelProtocol {
//    func getLargeTitleTableViewHeaderViewModel(for section: Int) -> listMaven.LargeTitleTableViewHeaderViewModelProtocol {
//        FakeLargeTitleTableViewHeaderViewModel()
//    }
//
//    func getLocalDataMergeCellViewModel() -> LeftJustifiedTextTableViewCellViewModelProtocol {
//        FakeLeftJustifiedTextTableViewCellViewModel()
//    }
//
//    var stubTitleText: String?
//
//    var titleText: String {
//        stubTitleText ?? ""
//    }
//
//    var colors: MavenColorsProtocol = FakeMavenColors()
//
//    var mavenImage: MavenImageProtocol = FakeMavenImage()
//
//    var delegate: AdvancedSettingsViewModelDelegate?
//
//    var viewControllerDelegate: AdvancedSettingsViewModelViewControllerDelegate?
//
//    var numberOfRowsInSectionCapturedSectionParam: Int?
//    var numberOfRowsInSectionStubReturn: Int?
//
//    func numberOfRowsInSection(_ section: Int) -> Int {
//        numberOfRowsInSectionCapturedSectionParam = section
//        return numberOfRowsInSectionStubReturn ?? 0
//    }
//
//    var getRowTypeCapturedIndexPathParam: IndexPath?
//    var getRowTypeStubReturn: AdvancedSettingsViewModel.RowType?
//
//    func getRowType(
//        at indexPath: IndexPath
//    ) -> AdvancedSettingsViewModel.RowType {
//        getRowTypeCapturedIndexPathParam = indexPath
//        return getRowTypeStubReturn ?? .deleteAllListData
//    }
//
//    var getHeightForRowCapturedIndexPathParam: IndexPath?
//    var getHeightForRowStubReturn: CGFloat?
//
//    func getHeightForRow(at indexPath: IndexPath) -> CGFloat {
//        getHeightForRowCapturedIndexPathParam = indexPath
//        return getHeightForRowStubReturn ?? 0
//    }
//
//    var rowTappedCapturedIndexPathParam: IndexPath?
//
//    func rowTapped(at indexPath: IndexPath) {
//        rowTappedCapturedIndexPathParam = indexPath
//    }
//
//    var getSectionTitleCapturedIndexPathParam: IndexPath?
//    var getSectionTitleStubReturn: String?
//
//    func getSectionTitle(at indexPath: IndexPath) -> String {
//        getSectionTitleCapturedIndexPathParam = indexPath
//        return getSectionTitleStubReturn ?? ""
//    }
//
//    var getDataManagementTableViewCellModelCapturedIndexPathParam: IndexPath?
//    var getDataManagementTableViewCellModelStubReturn: TitleButtonTableViewCellViewModelProtocol?
//
//    func getDataManagementTableViewCellModel(at indexPath: IndexPath) -> TitleButtonTableViewCellViewModelProtocol? {
//        getDataManagementTableViewCellModelCapturedIndexPathParam = indexPath
//        return getDataManagementTableViewCellModelStubReturn
//    }
//
//    var leftJustifiedTitleTableViewCellRightButtonTappedCalled = false
//
//    func leftJustifiedTitleTableViewCellRightButtonTapped(_ leftJustifiedTitleTableViewCell: TitleButtonTableViewCell) {
//        leftJustifiedTitleTableViewCellRightButtonTappedCalled = true
//    }
//
//    var getClientIDTableViewCellViewModelCaled = false
//    var getClientIDTableViewCellViewModelStubReturn: TitleButtonTableViewCellViewModelProtocol?
//
//    func getClientIDTableViewCellViewModel() -> TitleButtonTableViewCellViewModelProtocol {
//        getClientIDTableViewCellViewModelCaled = true
//        return getClientIDTableViewCellViewModelStubReturn ?? FakeTitleButtonTableViewCellViewModel()
//    }
//}
