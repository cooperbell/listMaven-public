//import Quick
//import Nimble
//
//@testable import listMaven
//
//class SettingsViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: SettingsViewModel!
//        var fakeDelegate: FakeSettingsViewModelDelegate!
//        var fakeSessionManager: FakeSessionManager!
//        var fakeViewControllerDelegate: FakeSettingsViewModelViewControllerDelegate!
//        var fakeMavenUIImage: FakeMavenUIImage!
//        var fakeMavenColors: FakeMavenColors!
//
//        beforeEach {
//            fakeSessionManager = FakeSessionManager()
//            fakeDelegate = FakeSettingsViewModelDelegate()
//            fakeViewControllerDelegate = FakeSettingsViewModelViewControllerDelegate()
//            fakeMavenUIImage = FakeMavenUIImage()
//            fakeMavenColors = FakeMavenColors()
//        }
//
//        // MARK: - Init
//
//        describe("Init") {
//            describe("dataSource") {
//                if FeatureFlags.realmEnabled {
//                    describe("Session type") {
//
//                        context("signedIn") {
//                            beforeEach {
//                                fakeSessionManager.sessionType = .signedIn
//
//                                subject = SettingsViewModel(sessionManager: fakeSessionManager)
//                            }
//
//                            it("sets up the data source correctly") {
//                                let actual = subject.dataSource
//                                let expected: [SettingsRowType] = [
//                                    .profile(.profileOverview),
//                                    .profile(.manageAccount),
//                                    .header(.appearance),
//                                    .appearance(.theme),
//                                    .header(.lists),
//                                    .lists(.listSettings),
//                                    .header(.advanced),
//                                    .advanced(.dataManagement),
//                                    .header(.specialMessage),
//                                    .misc(.button)
//                                ]
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        context("not signedIn") {
//                            beforeEach {
//                                fakeSessionManager.sessionType = .local
//
//                                subject = SettingsViewModel(sessionManager: fakeSessionManager)
//                            }
//
//                            it("sets up the data source correctly") {
//                                let actual = subject.dataSource
//                                let expected: [SettingsRowType] = [
//                                    .profile(.profileOverview),
//                                    .profile(.setupAccount),
//                                    .header(.appearance),
//                                    .appearance(.theme),
//                                    .header(.lists),
//                                    .lists(.listSettings),
//                                    .header(.advanced),
//                                    .advanced(.dataManagement),
//                                    .header(.specialMessage),
//                                    .misc(.button)
//                                ]
//
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                } else {
//                    beforeEach {
//                        subject = SettingsViewModel()
//                    }
//
//                    it("sets up the data source correctly") {
//                        let actual = subject.dataSource
//                        let expected: [SettingsRowType] = [
//                            .header(.profile),
//                            .profile(.name),
//                            .header(.appearance),
//                            .appearance(.theme),
//                            .header(.lists),
//                            .lists(.listSettings),
//                            .header(.advanced),
//                            .advanced(.dataManagement),
//                            .header(.specialMessage),
//                            .misc(.button)
//                        ]
//
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//
//        // MARK: - Public Methods
//
//        describe("Public methods") {
//            describe("numberOfRowsInSection(_:)") {
//                beforeEach {
//                    subject = SettingsViewModel()
//                }
//
//                it("returns the right number") {
//                    let actual = subject.numberOfRowsInSection(0)
//                    let expected = subject.dataSource.count
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("getHeightForRowAt(_:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                beforeEach {
//                    subject = SettingsViewModel()
//                }
//
//                describe("SettingsRowType") {
//                    describe("SettingsSectionType") {
//                        context("profile") {
//                            beforeEach {
//                                subject.dataSource = [.header(.profile)]
//                            }
//                            it("returns the right value") {
//                                let actual = subject.getHeightForRow(at: indexPath)
//                                let expected: CGFloat = 30
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        context("lists") {
//                            beforeEach {
//                                subject.dataSource = [.header(.lists)]
//                            }
//                            it("returns the right value") {
//                                let actual = subject.getHeightForRow(at: indexPath)
//                                let expected: CGFloat = 50
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        context("advanced") {
//                            beforeEach {
//                                subject.dataSource = [.header(.advanced)]
//                            }
//                            it("returns the right value") {
//                                let actual = subject.getHeightForRow(at: indexPath)
//                                let expected: CGFloat = 50
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        context("specialMessage") {
//                            beforeEach {
//                                subject.dataSource = [.header(.specialMessage)]
//                            }
//                            it("returns the right value") {
//                                let actual = subject.getHeightForRow(at: indexPath)
//                                let expected: CGFloat = 70
//
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//
//                    context("profile") {
//                        beforeEach {
//                            subject.dataSource = [.profile(.name)]
//                        }
//                        it("returns the right value") {
//                            let actual = subject.getHeightForRow(at: indexPath)
//                            let expected: CGFloat = 62
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("lists") {
//                        beforeEach {
//                            subject.dataSource = [.lists(.listSettings)]
//                        }
//                        it("returns the right value") {
//                            let actual = subject.getHeightForRow(at: indexPath)
//                            let expected: CGFloat = 62
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("advanced") {
//                        beforeEach {
//                            subject.dataSource = [.advanced(.dataManagement)]
//                        }
//                        it("returns the right value") {
//                            let actual = subject.getHeightForRow(at: indexPath)
//                            let expected: CGFloat = 62
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("misc") {
//                        beforeEach {
//                            subject.dataSource = [.misc(.button)]
//                        }
//
//                        it("returns the right value") {
//                            let actual = subject.getHeightForRow(at: indexPath)
//                            let expected: CGFloat = 70
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//
//            describe("rowTapped") {
//                beforeEach {
//                    subject = SettingsViewModel(sessionManager: fakeSessionManager)
//                }
//
//                context("profile") {
//                    beforeEach {
//                        subject.delegate = fakeDelegate
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                    }
//
//                    context("manageAccount") {
//                        var capturedViewModel: ManageAccountViewModelProtocol!
//
//                        beforeEach {
//                            subject.dataSource = [.profile(.manageAccount)]
//                            subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
//
//                            capturedViewModel = fakeViewControllerDelegate.navigateToManageAccountViewCapturedViewModelParam
//                        }
//
//                        it("sets the right object for the subject's manageAccountViewDelegate") {
//                            let actual = subject.manageAccountViewDelegate
//                            let expected = (capturedViewModel as? ManageAccountViewModel)
//
//                            expect(actual) === expected
//                        }
//
//                        it("sends the right instance of the ManageAccountViewModelProtocol") {
//                            let actual = capturedViewModel
//                            let expected = ManageAccountViewModel.self
//
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//                    }
//
//                    context("setupAccount") {
//                        beforeEach {
//                            subject.dataSource = [.profile(.setupAccount)]
//                            subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
//                        }
//
//                        it("calls the SessionManager's setupforSetupAccountContext method") {
//                            let actual = fakeSessionManager.setupforSetupAccountContextCalled
//
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                }
//
//                // TODO: add in list settings, data management
//
//                // TODO: move
////                context("dataManagement") {
////                    beforeEach {
////                        subject.delegate = fakeDelegate
////                        subject.viewControllerDelegate = fakeViewControllerDelegate
////                    }
////                    context("deleteSavedAllItemsHistory") {
////                        beforeEach {
////                            subject.dataSource = [.dataManagement(.deleteSavedAllItemsHistory)]
////                            subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                        }
////
////                        it("calls the view controller delegate's settingsViewModelDisplayVerifyDeleteAlert with the right title param") {
////                            let actual = fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertCapturedWithTitleParam
////                            let expected = "Are you sure?"
////
////                            expect(actual) == expected
////                        }
////
////                        it("calls the view controller delegate's settingsViewModelDisplayVerifyDeleteAlert with the right message param") {
////                            let actual = fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertCapturedWithMessageParam
////                            let expected = "Are you sure you want to delete all the cached data?"
////
////                            expect(actual) == expected
////                        }
////
////                        describe("alert actions") {
////                            context("delete confirmed") {
////                                beforeEach {
////                                    fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue = true
////                                    subject.dataSource = [.dataManagement(.deleteSavedAllItemsHistory)]
////                                    subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                                }
////                                it("calls the delegate's DeleteAllItemsHistory func") {
////                                    let actual = fakeDelegate.settingsViewModelDeleteAllItemsHistoryCalled
////
////                                    expect(actual).to(beTrue())
////                                }
////                                context("settingsViewModelDeleteAllItemsHistory does not return error") {
////                                    beforeEach {
////                                        fakeDelegate.settingsViewModelDeleteAllItemsHistoryStubCompletionValue = nil
////                                        fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue = true
////                                        subject.dataSource = [.dataManagement(.deleteSavedAllItemsHistory)]
////                                        subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                                    }
////                                    it("calls the view controller delegate's settingsViewModelDisplayAlert with the right title param") {
////                                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithTitleParam
////                                        let expected = "Success"
////
////                                        expect(actual) == expected
////                                    }
////
////                                    it("calls the view controller delegate's settingsViewModelDisplayAlert with the right message param") {
////                                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithMessageParam
////                                        let expected = "Data successfully deleted"
////
////                                        expect(actual) == expected
////                                    }
////                                }
////
////                                context("settingsViewModelDeleteAllItemsHistory returns error") {
////                                    beforeEach {
////                                        fakeDelegate.settingsViewModelDeleteAllItemsHistoryStubCompletionValue = FakeError.fakeError
////                                        fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue = true
////                                        subject.dataSource = [.dataManagement(.deleteSavedAllItemsHistory)]
////                                        subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                                    }
////                                    it("calls the view controller delegate's settingsViewModelDisplayAlert with the right title param") {
////                                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithTitleParam
////                                        let expected = "Error"
////
////                                        expect(actual) == expected
////                                    }
////
////                                    it("calls the view controller delegate's settingsViewModelDisplayAlert with the right message param") {
////                                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithMessageParam
////                                        let expected = "There was a problem deleting the data"
////
////                                        expect(actual) == expected
////                                    }
////                                }
////                            }
////
////                            context("delete cancelled") {
////                                beforeEach {
////                                    fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue = false
////                                    subject.dataSource = [.dataManagement(.deleteSavedAllItemsHistory)]
////                                    subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                                }
////                                it("does not call the delegate's DeleteAllItemsHistory func") {
////                                    let actual = fakeDelegate.settingsViewModelDeleteAllItemsHistoryCalled
////
////                                    expect(actual).to(beFalse())
////                                }
////                            }
////                        }
////                    }
////                    context("deleteAllListData") {
////                        beforeEach {
////                            subject.dataSource = [.dataManagement(.deleteAllListData)]
////                            subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                        }
////
////                        it("calls the view controller delegate's settingsViewModelDisplayVerifyDeleteAlert with the right title param") {
////                            let actual = fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertCapturedWithTitleParam
////                            let expected = "Are you sure?"
////
////                            expect(actual) == expected
////                        }
////
////                        it("calls the view controller delegate's settingsViewModelDisplayVerifyDeleteAlert with the right message param") {
////                            let actual = fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertCapturedWithMessageParam
////                            let expected = "Are you sure you want to delete all the list data?"
////
////                            expect(actual) == expected
////                        }
////
////                        describe("alert actions") {
////                            context("delete confirmed") {
////                                beforeEach {
////                                    fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue = true
////                                    subject.dataSource = [.dataManagement(.deleteAllListData)]
////                                    subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                                }
////                                it("calls the delegate's DeleteAllLists func") {
////                                    let actual = fakeDelegate.settingsViewModelDeleteAllListsCalled
////
////                                    expect(actual).to(beTrue())
////                                }
////                                context("settingsViewModelDeleteAllLists does not return error") {
////                                    beforeEach {
////                                        fakeDelegate.settingsViewModelDeleteAllListsStubCompletionValue = nil
////                                        fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue = true
////                                        subject.dataSource = [.dataManagement(.deleteAllListData)]
////                                        subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                                    }
////                                    it("calls the view controller delegate's settingsViewModelDisplayAlert with the right title param") {
////                                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithTitleParam
////                                        let expected = "Success"
////
////                                        expect(actual) == expected
////                                    }
////
////                                    it("calls the view controller delegate's settingsViewModelDisplayAlert with the right message param") {
////                                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithMessageParam
////                                        let expected = "Data successfully deleted"
////
////                                        expect(actual) == expected
////                                    }
////                                }
////
////                                context("settingsViewModelDeleteAllLists returns an error") {
////                                    beforeEach {
////                                        fakeDelegate.settingsViewModelDeleteAllListsStubCompletionValue = FakeError.fakeError
////                                        fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue = true
////                                        subject.dataSource = [.dataManagement(.deleteAllListData)]
////                                        subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                                    }
////                                    it("calls the view controller delegate's settingsViewModelDisplayAlert with the right title param") {
////                                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithTitleParam
////                                        let expected = "Error"
////
////                                        expect(actual) == expected
////                                    }
////
////                                    it("calls the view controller delegate's settingsViewModelDisplayAlert with the right message param") {
////                                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithMessageParam
////                                        let expected = "There was a problem deleting the data"
////
////                                        expect(actual) == expected
////                                    }
////                                }
////                            }
////
////                            context("delete cancelled") {
////                                beforeEach {
////                                    fakeViewControllerDelegate.settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue = false
////                                    subject.dataSource = [.dataManagement(.deleteAllListData)]
////                                    subject.rowTapped(indexPath: IndexPath(row: 0, section: 0))
////                                }
////                                it("does not call the delegate's DeleteAllLists func") {
////                                    let actual = fakeDelegate.settingsViewModelDeleteAllListsCalled
////
////                                    expect(actual).to(beFalse())
////                                }
////                            }
////                        }
////                    }
////                }
//
//                context("specialMessage") {
//                    // do nothing
//                }
//            }
//
//            describe("getLargeTitleTableViewHeaderViewModel") {
//                beforeEach {
//                    subject = SettingsViewModel()
//                }
//
//                it("returns an object of the right instance") {
//                    let actual = subject.getLargeTitleTableViewHeaderViewModel(for: 0)
//                    let expected = LargeTitleTableViewHeaderViewModel.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//
//            describe("getProfileOverviewCellViewModel") {
//                beforeEach {
//                    subject = SettingsViewModel()
//                }
//
//                it("returns an object of the right instance") {
//                    let actual = subject.getProfileOverviewCellViewModel()
//                    let expected = ProfileOverviewTableViewCellViewModel.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//
//            describe("getSetupAccountCellViewModel()") {
//                beforeEach {
//                    subject = SettingsViewModel()
//                }
//
//                it("returns an object of the right type") {
//                    let actual = subject.getSetupAccountCellViewModel()
//                    let expected = TitleSubtitleTableViewCellViewModel.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//
//            describe("getManageAccountCellViewModel") {
//                beforeEach {
//                    subject = SettingsViewModel()
//                }
//
//                it("returns an object of the right instance") {
//                    let actual = subject.getManageAccountCellViewModel()
//                    let expected = TitleButtonTableViewCellViewModel.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//
//            describe("getProfileNameTableViewCellViewModel") {
//                var returnedValue: ProfileNameTableViewCellViewModelProtocol!
//                beforeEach {
//                    fakeDelegate.getUserProfileDataStubReturn = (userName: "fakeUserName", email: nil)
//                    subject = SettingsViewModel()
//                    subject.delegate = fakeDelegate
//
//                    returnedValue = subject.getProfileNameTableViewCellViewModel()
//                }
//
//                it("calls the delegate's getUserName method") {
//                    let actual = fakeDelegate.getUserProfileDataCalled
//
//                    expect(actual).to(beTrue())
//                }
//
//                it("gives the right name to the ProfileNameTableViewCellViewModel") {
//                    let actual = returnedValue.nameTextfieldText
//                    let expected = fakeDelegate.getUserProfileDataStubReturn?.userName
//
//                    expect(actual) == expected
//                }
//
//                it("gives the right delegate assignee to the ProfileNameTableViewCellViewModel") {
//                    let actual = returnedValue.delegate
//                    let expected = subject
//
//                    expect(actual) === expected
//                }
//            }
//
//            // TODO: move
////            describe("getDataManagementTableViewCellModel") {
////                var returnedValue: TitleButtonTableViewCellViewModelProtocol!
////                context("deleteSavedAllItemsHistory") {
////                    beforeEach {
////                        fakeMavenColors.getStubReturn = ColorFactory.fakeColor
////                        subject = SettingsViewModel()
////                        subject.dataSource = [.dataManagement(.deleteSavedAllItemsHistory)]
////                        subject.mavenUIImage = fakeMavenUIImage
////                        subject.colors = fakeMavenColors
////                        fakeMavenUIImage.fromFileStubReturn = UIImage(named: "testImage")
////
////                        returnedValue = subject.getDataManagementTableViewCellModel(forRow: 0)
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right title") {
////                        let actual = returnedValue.titleText
////                        let expected = "Delete cached data"
////
////                        expect(actual) == expected
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right font") {
////                        let actual = returnedValue.titleFont
////                        let expected = UIFont(name: "Raleway-Medium", size: 14)
////
////                        expect(actual) == expected
////                    }
////
////                    describe("text color") {
////                        it("calls the MavenColors' get method with the right case") {
////                            let actual = fakeMavenColors.getCapturedColorParam[0]
////                            let expected = MavenColor.labelPrimary
////
////                            expect(actual) == expected
////                        }
////
////                        it("sets the right color") {
////                            let actual = returnedValue.titleTextColor.cgColor
////                            let expected = fakeMavenColors.getStubReturn?.cgColor
////
////                            expect(actual) == expected
////                        }
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right selectionStyle") {
////                        let actual = returnedValue.selectionStyle
////                        let expected = UITableViewCell.SelectionStyle.none
////
////                        expect(actual) == expected
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right maskedCorners") {
////                        let actual = returnedValue.maskedCorners
////                        let expected = MaskedCorners.top
////
////                        expect(actual) == expected
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right showBottomSeparator") {
////                        let actual = returnedValue.showBottomSeparator
////
////                        expect(actual).to(beTrue())
////                    }
////
////                    it("calls mavenUIImage's fromFile method with the right case") {
////                        let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[0]
////                        let expected = MavenUIImage.ImageName.questionMarkBlueGray
////
////                        expect(actual) == expected
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right rightButtonImage") {
////                        let actual = returnedValue.rightButtonImage?.pngData()
////                        let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
////
////                        expect(actual) == expected
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right tag") {
////                        let actual = returnedValue.tag
////                        let expected = DataManagementSectionRowType.deleteSavedAllItemsHistory.tag
////
////                        expect(actual) == expected
////                    }
////                }
////                context("deleteAllListData") {
////                    beforeEach {
////                        fakeMavenColors.getStubReturn = ColorFactory.fakeColor
////                        subject = SettingsViewModel()
////                        subject.colors = fakeMavenColors
////                        subject.dataSource = [.dataManagement(.deleteAllListData)]
////
////                        returnedValue = subject.getDataManagementTableViewCellModel(forRow: 0)
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right title") {
////                        let actual = returnedValue.titleText
////                        let expected = "Delete all list data"
////
////                        expect(actual) == expected
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right font") {
////                        let actual = returnedValue.titleFont
////                        let expected = UIFont(name: "Raleway-Medium", size: 14)
////
////                        expect(actual) == expected
////                    }
////
////                    describe("text color") {
////                        it("calls the MavenColors' get method with the right case") {
////                            let actual = fakeMavenColors.getCapturedColorParam[0]
////                            let expected = MavenColor.destructive
////
////                            expect(actual) == expected
////                        }
////
////                        it("sets the right color") {
////                            let actual = returnedValue.titleTextColor.cgColor
////                            let expected = fakeMavenColors.getStubReturn?.cgColor
////
////                            expect(actual) == expected
////                        }
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right selectionStyle") {
////                        let actual = returnedValue.selectionStyle
////                        let expected = UITableViewCell.SelectionStyle.none
////
////                        expect(actual) == expected
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right maskedCorners") {
////                        let actual = returnedValue.maskedCorners
////                        let expected = MaskedCorners.bottom
////
////                        expect(actual) == expected
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right showBottomSeparator") {
////                        let actual = returnedValue.showBottomSeparator
////
////                        expect(actual).to(beFalse())
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right rightButtonImage") {
////                        let actual = returnedValue.rightButtonImage
////                        let expected = UIImage(named: "questionMarkBlueGray")
////
////                        expect(actual) == expected
////                    }
////
////                    it("gives TitleButtonTableViewCellViewModel the right tag") {
////                        let actual = returnedValue.tag
////                        let expected = DataManagementSectionRowType.deleteAllListData.tag
////
////                        expect(actual) == expected
////                    }
////                }
////            }
//
//            describe("getSpecialMessageSectionTableViewCellViewModel") {
//                var returnedViewModel: CenterTitleTableViewCellViewModelProtocol!
//
//                beforeEach {
//                    subject = SettingsViewModel()
//
//                    returnedViewModel = subject.getSpecialMessageSectionTableViewCellViewModel()
//                }
//
//                it("returns an object of the right kind") {
//                    let actual = returnedViewModel
//                    let expected = CenterTitleTableViewCellViewModel.self
//
//                    expect(actual).to(beAKindOf(expected))
//                }
//
//                it("gives the view model the right attributed string") {
//                    let expectedStr = NSMutableAttributedString(string: "Thank you for using listMaven")
//                    expectedStr.addAttributes(
//                        [
//                            .foregroundColor: UIColor.mavenBlueGray,
//                            .font: UIFont(name: MavenFonts.latoMedium.rawValue, size: 15)!],
//                        range: NSMakeRange(0, 20))
//                    expectedStr.addAttributes(
//                        [
//                            .foregroundColor: UIColor.mavenGreen,
//                            .font: UIFont(name: MavenFonts.latoSemiBold.rawValue, size: 15)!],
//                        range: NSMakeRange(20, 9))
//                    let actual = returnedViewModel.attributedTitle?.isEqual(to: expectedStr)
//
//                    expect(actual).to(beTrue())
//                }
//
//                it("gives the view model the right yOffset") {
//                    let actual = returnedViewModel.yOffset
//                    let expected: CGFloat = 25
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("getActionButtonTableViewCellViewModel") {
//                var returnedViewModel: ActionButtonTableViewCellViewModelProtocol!
//
//                beforeEach {
//                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                    subject = SettingsViewModel()
//                    subject.colors = fakeMavenColors
//
//                    returnedViewModel = subject.getActionButtonTableViewCellViewModel()
//                }
//
//                it("returns an object of the right kind") {
//                    let actual = returnedViewModel
//                    let expected = ActionButtonTableViewCellViewModel.self
//
//                    expect(actual).to(beAKindOf(expected))
//                }
//
//                it("gives the view model the right title string") {
//                    let actual = returnedViewModel.titleText
//                    let expected = "Invite your friends"
//
//                    expect(actual) == expected
//                }
//
//                it("gives the view model the right horizontalConstraintConstant") {
//                    let actual = returnedViewModel.horizontalConstraintConstant
//                    let expected: CGFloat = 30
//
//                    expect(actual) == expected
//                }
//
//                it("assigns the viewModel's delegate to the subject") {
//                    let actual = returnedViewModel.delegate
//                    let expected = subject
//
//                    expect(actual) === expected
//                }
//
//                it("calls the MavenColors' get method with the right case") {
//                    let actual = fakeMavenColors.getCapturedColorParam[0]
//                    let expected = MavenColor.labelPrimaryReversed
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("getSectionTitle(at:)") {
//                beforeEach {
//                    subject = SettingsViewModel()
//                }
//
//                context("profile") {
//                    beforeEach {
//                        subject.dataSource = [.header(.profile)]
//                    }
//
//                    it("returns the right string") {
//                        let actual = subject.getSectionTitle(at: IndexPath(row: 0, section: 0))
//                        let expected = "Profile"
//
//                        expect(actual) == expected
//                    }
//                }
//
////                context("dataManagement") {
////                    beforeEach {
////                        subject.dataSource = [.header(.dataManagement)]
////                    }
////
////                    it("returns the right string") {
////                        let actual = subject.getSectionTitle(at: IndexPath(row: 0, section: 0))
////                        let expected = "Data Management"
////
////                        expect(actual) == expected
////                    }
////                }
//
//                // not used
////                context("specialMessage") {
////                    beforeEach {
////                        subject.sectionDataSource = [.specialMessage]
////                    }
////
////                    it("returns the right string") {
////                        let actual = subject.getSectionTitle(at: IndexPath(row: 0, section: 0))
////                        let expected = "Thank you for using listMaven"
////
////                        expect(actual) == expected
////                    }
////                }
//            }
//        }
//
//        // MARK: - ProfileNameTableViewCellViewModelDelegate
//
//        describe("ProfileNameTableViewCellViewModelDelegate") {
//            describe("profileNameTableViewCellViewModelUpdateUserName") {
//                let fakeUserName = " fakeUserName "
//                let expectedFakeUserName = "fakeUserName"
//                beforeEach {
//                    subject = SettingsViewModel()
//
//                    subject.delegate = fakeDelegate
//
//                    subject.profileNameTableViewCellViewModelUpdateUserName(
//                        FakeProfileNameTableViewCellViewModel(),
//                        withName: fakeUserName)
//
//                }
//                it("calls the delegate's userNameUpdated method with the right value") {
//                    let actual = fakeDelegate.updateUserNameCapturedUserNameParam
//                    let expected = expectedFakeUserName
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        // MARK: - LeftJustifiedTitleTableViewCellDelegate
//        // TODO: move
////        describe("LeftJustifiedTitleTableViewCellDelegate") {
////            describe("leftJustifiedTitleTableViewCellRightButtonTapped") {
////                context("deleteSavedAllItemsHistory") {
////                    var fakeLeftJustifiedTitleTableViewCellViewModel: FakeTitleButtonTableViewCellViewModel!
////                    let fakeTag = DataManagementSectionRowType.deleteSavedAllItemsHistory.tag
////                    beforeEach {
////                        subject = SettingsViewModel()
////
////                        fakeLeftJustifiedTitleTableViewCellViewModel = FakeTitleButtonTableViewCellViewModel()
////                        fakeLeftJustifiedTitleTableViewCellViewModel.tag = fakeTag
////
////                        let fakeLeftJustifiedCell: TitleButtonTableViewCell = TitleButtonTableViewCell.newInstance()
////                        fakeLeftJustifiedCell.viewModel = fakeLeftJustifiedTitleTableViewCellViewModel
////
////                        subject.viewControllerDelegate = fakeViewControllerDelegate
////
////                        subject.leftJustifiedTitleTableViewCellRightButtonTapped(fakeLeftJustifiedCell)
////                    }
////
////                    it("calls the viewControllerDelegate's settingsViewModelDisplayAlert with the right title param") {
////                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithTitleParam
////                        let expected = DataManagementSectionRowType.deleteSavedAllItemsHistory.rawValue
////
////                        expect(actual) == expected
////                    }
////
////                    it("calls the viewControllerDelegate's settingsViewModelDisplayAlert with the right message param") {
////                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithMessageParam
////                        let expected = DataManagementSectionRowType.deleteSavedAllItemsHistory.supplementaryInfo
////
////                        expect(actual) == expected
////                    }
////                }
////
////                context("DeleteAllListData") {
////                    var fakeLeftJustifiedTitleTableViewCellViewModel: FakeTitleButtonTableViewCellViewModel!
////                    let fakeTag = DataManagementSectionRowType.deleteAllListData.tag
////                    beforeEach {
////                        subject = SettingsViewModel()
////
////                        fakeLeftJustifiedTitleTableViewCellViewModel = FakeTitleButtonTableViewCellViewModel()
////                        fakeLeftJustifiedTitleTableViewCellViewModel.tag = fakeTag
////
////                        let fakeLeftJustifiedCell: TitleButtonTableViewCell = TitleButtonTableViewCell.newInstance()
////                        fakeLeftJustifiedCell.viewModel = fakeLeftJustifiedTitleTableViewCellViewModel
////
////                        subject.viewControllerDelegate = fakeViewControllerDelegate
////
////                        subject.leftJustifiedTitleTableViewCellRightButtonTapped(fakeLeftJustifiedCell)
////                    }
////
////                    it("calls the viewControllerDelegate's settingsViewModelDisplayAlert with the right title param") {
////                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithTitleParam
////                        let expected = DataManagementSectionRowType.deleteAllListData.rawValue
////
////                        expect(actual) == expected
////                    }
////
////                    it("calls the viewControllerDelegate's settingsViewModelDisplayAlert with the right message param") {
////                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCapturedWithMessageParam
////                        let expected = DataManagementSectionRowType.deleteAllListData.supplementaryInfo
////
////                        expect(actual) == expected
////                    }
////                }
////
//////                context("cell's viewModel's tag does not exist") {
//////                    var fakeLeftJustifiedTitleTableViewCellViewModel: FakeTitleButtonTableViewCellViewModel!
//////                    let fakeTitleText = "fakeTitleText"
//////                    beforeEach {
//////                        subject = SettingsViewModel()
//////
//////                        fakeLeftJustifiedTitleTableViewCellViewModel = FakeTitleButtonTableViewCellViewModel()
//////                        fakeLeftJustifiedTitleTableViewCellViewModel.tag = nil
//////                        fakeLeftJustifiedTitleTableViewCellViewModel.titleText = fakeTitleText
//////
//////                        let fakeLeftJustifiedCell = TitleButtonTableViewCell.newInstance()
//////                        fakeLeftJustifiedCell.viewModel = fakeLeftJustifiedTitleTableViewCellViewModel
//////
//////                        subject.viewControllerDelegate = fakeViewControllerDelegate
//////
//////                        subject.leftJustifiedTitleTableViewCellRightButtonTapped(fakeLeftJustifiedCell)
//////                    }
//////
//////                    it("does not call the viewControllerDelegate's settingsViewModelDisplayAlert") {
//////                        let actual = fakeViewControllerDelegate.settingsViewModelDisplayAlertCalled
//////
//////                        expect(actual).to(beFalse())
//////                    }
//////                }
////            }
////        }
//
//        // MARK: - ChooseThemeViewModelDelegate
//
//        describe("ChooseThemeViewModelDelegate") {
//            describe("radioButtonOptionsViewModel(_:optionSelected:)") {
//                describe("radio option id") {
//                    context("valid mapping to a ThemeStyle raw value") {
//                        let fakeTheme = ThemeStyle.dark
//                        let fakeRadioOption = RadioOption(id: fakeTheme.rawValue, title: "fakeTitle", selected: true)
//                        beforeEach {
//                            subject = SettingsViewModel()
//                            subject.delegate = fakeDelegate
//
//                            subject.radioButtonOptionsViewModel(FakeBottomCardModalViewModel(), optionSelected: fakeRadioOption, tag: nil)
//                        }
//
//                        it("calls the delegate's newThemeSelected method with the right theme") {
//                            let actual = fakeDelegate.newThemeSelectedCapturedThemeParam
//                            let expected = fakeTheme
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("not a valid mapping to a ThemeStyle raw value") {
//                        let fakeRadioOption = RadioOption(id: 50, title: "fakeTitle", selected: true)
//                        beforeEach {
//                            subject = SettingsViewModel()
//                            subject.delegate = fakeDelegate
//
//                            subject.radioButtonOptionsViewModel(FakeBottomCardModalViewModel(), optionSelected: fakeRadioOption, tag: nil)
//                        }
//
//                        it("does not call the delegate's newThemeSelected method with the right theme") {
//                            let actual = fakeDelegate.newThemeSelectedCapturedThemeParam
//
//                            expect(actual).to(beNil())
//                        }
//                    }
//                }
//            }
//        }
//
//        // MARK: - ManageAccountViewModelDelegate
//
//        describe("ManageAccountViewModelDelegate") {
//            describe("manageAccountViewModelGetUserProfileData(_:)") {
//                var returnedValue: (userName: String?, email: String?)?
//                beforeEach {
//                    fakeDelegate.getUserProfileDataStubReturn = (userName: "fakeName", email: "fakeEmail")
//                    subject = SettingsViewModel(delegate: fakeDelegate)
//
//                    returnedValue = subject.manageAccountViewModelGetUserProfileData(FakeManageAccountViewModel())
//                }
//
//                it("calls the delegate's getUserProfileData method") {
//                    let actual = fakeDelegate.getUserProfileDataCalled
//
//                    expect(actual).to(beTrue())
//                }
//
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeDelegate.getUserProfileDataStubReturn
//
//                    expect(actual?.userName) == expected?.userName
//                    expect(actual?.email) == expected?.email
//                }
//            }
//
//            describe("manageAccountViewModel(_:userNameUpdated:)") {
//                let fakeName = "fakeName"
//                var returnedValue: Error?
//
//                beforeEach {
//                    fakeDelegate.updateUserNameStubReturn = FakeError.fakeError
//                    subject = SettingsViewModel(delegate: fakeDelegate)
//
//                    returnedValue = subject.manageAccountViewModel(FakeManageAccountViewModel(), updateUserName: fakeName)
//                }
//
//                it("calls the delegate's getUserProfileData method") {
//                    let actual = fakeDelegate.updateUserNameCapturedUserNameParam
//                    let expected = fakeName
//
//                    expect(actual) == expected
//                }
//
//                it("returns the right value") {
//                    let actual = returnedValue?.toString
//                    let expected = fakeDelegate.updateUserNameStubReturn?.toString
//
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeSettingsViewModelDelegate: SettingsViewModelDelegate {
//    func settingsViewModelGetAllCategories(_ settingsViewModel: listMaven.SettingsViewModelProtocol, completion: @escaping ([listMaven.Category]) -> Void) {}
//
//    func settingsViewModelAddCategory(_ settingsViewModel: listMaven.SettingsViewModelProtocol, name: String, commonCategory: listMaven.CommonCategory?, completion: @escaping (listMaven.Category?, Error?) -> Void) {}
//
//    func settingsViewModelUpdateCategory(_ settingsViewModel: listMaven.SettingsViewModelProtocol, id: String, name: String, commonCategory: listMaven.CommonCategory?, completion: @escaping (Error?) -> Void) {
//
//    }
//
//    func settingsViewModel(_ settingsViewModel: listMaven.SettingsViewModelProtocol, removeCategory category: listMaven.Category, completion: @escaping (Error?) -> Void) {
//
//    }
//
//    var getUserProfileDataCalled = false
//    var getUserProfileDataStubReturn: (userName: String?, email: String?)?
//
//    func settingsViewModelGetUserProfileData(
//        _ settingsViewModel: SettingsViewModelProtocol
//    ) -> (userName: String?, email: String?) {
//        getUserProfileDataCalled = true
//        return getUserProfileDataStubReturn ?? (userName: nil, email: nil)
//    }
//
//    var updateUserNameCapturedUserNameParam: String?
//    var updateUserNameStubReturn: Error?
//
//    func settingsViewModel(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        updateUserName userName: String
//    ) -> Error? {
//        updateUserNameCapturedUserNameParam = userName
//        return updateUserNameStubReturn
//    }
//
//    var settingsViewModelDeleteAllItemsHistoryCalled = false
//    var settingsViewModelDeleteAllItemsHistoryStubCompletionValue: Error?
//
//    func settingsViewModelDeleteAllItemsHistory(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        completion: @escaping (Error?) -> Void
//    ) {
//        settingsViewModelDeleteAllItemsHistoryCalled = true
//        completion(settingsViewModelDeleteAllItemsHistoryStubCompletionValue)
//    }
//
//    var settingsViewModelDeleteAllListsCalled = false
//    var settingsViewModelDeleteAllListsStubCompletionValue: Error?
//
//    func settingsViewModelDeleteAllLists(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        completion: @escaping (Error?) -> Void
//    ) {
//        settingsViewModelDeleteAllListsCalled = true
//        completion(settingsViewModelDeleteAllListsStubCompletionValue)
//    }
//
//    var settingsViewModelGetAllItemCategoriesCalled = false
//    var settingsViewModelGetAllItemCategoriesStubCompletionValue: [String]?
//
//    func settingsViewModelGetAllItemCategories(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        completion: @escaping ([String]) -> Void
//    ) {
//        settingsViewModelGetAllItemCategoriesCalled = true
//        completion(settingsViewModelGetAllItemCategoriesStubCompletionValue ?? [])
//    }
//
//    var addNewItemCategoryCapturedNameParam: String?
//    var addNewItemCategoryStubCompletionValue: Error?
//
//    func settingsViewModel(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        addNewItemCategory name: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        addNewItemCategoryCapturedNameParam = name
//        completion(addNewItemCategoryStubCompletionValue)
//    }
//
//    var removeItemCategoryCapturedNameParam: String?
//    var removeItemCategoryStubCompletionValue: Error?
//
//    func settingsViewModel(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        removeItemCategory name: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        removeItemCategoryCapturedNameParam = name
//        completion(removeItemCategoryStubCompletionValue)
//    }
//
//    var updateCategoryCapturedExistingCategoryParam: String?
//    var updateCategoryCapturedNewCategoryParam: String?
//    var updateCategoryStubCompletion: Error?
//
//    func settingsViewModel(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        updateCategory existingCategory: String,
//        to newCategory: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        updateCategoryCapturedExistingCategoryParam = existingCategory
//        updateCategoryCapturedNewCategoryParam = newCategory
//        completion(updateCategoryStubCompletion)
//    }
//
//    var newThemeSelectedCapturedThemeParam: ThemeStyle?
//
//    func settingsViewModel(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        newThemeSelected theme: ThemeStyle
//    ) {
//        newThemeSelectedCapturedThemeParam = theme
//    }
//
//    var getItemSortingDefaultCalled = false
//    var getItemSortingDefaultStubReturn: List.ItemSortStyle?
//
//    func settingsViewModelGetItemSortingDefault(
//        _ settingsViewModel: SettingsViewModelProtocol
//    ) -> List.ItemSortStyle {
//        getItemSortingDefaultCalled = true
//        return getItemSortingDefaultStubReturn ?? .dateCreated
//    }
//
//    var setItemSortingDefaultCapturedItemSortStyleParam: List.ItemSortStyle?
//    var setItemSortingDefaultStubReturn: Error?
//
//    func settingsViewModel(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        setItemSortingDefault itemSortStyle: List.ItemSortStyle
//    ) -> Error? {
//        setItemSortingDefaultCapturedItemSortStyleParam = itemSortStyle
//        return setItemSortingDefaultStubReturn
//    }
//
//    var getCategorySortingDefaultCalled = false
//    var getCategorySortingStubReturn: List.CategorySortStyle?
//
//    func settingsViewModelGetCategorySortingDefault(
//        _ settingsViewModel: SettingsViewModelProtocol
//    ) -> List.CategorySortStyle {
//        getCategorySortingDefaultCalled = true
//        return getCategorySortingStubReturn ?? .zToA
//    }
//
//    var setCategorySortingDefaultCapturedCategorySortStyleParam: List.CategorySortStyle?
//    var setCategorySortingDefaultStubReturn: Error?
//
//    func settingsViewModel(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        setCategorySortingDefault categorySortStyle: List.CategorySortStyle
//    ) -> Error? {
//        setCategorySortingDefaultCapturedCategorySortStyleParam = categorySortStyle
//        return setCategorySortingDefaultStubReturn
//    }
//
//    func settingsViewModelCanUserUploadLocalData(_ settingsViewModel: SettingsViewModelProtocol) -> Bool {
//        return false
//    }
//
//    func settingsViewModelUploadLocalData(_ settingsViewModel: SettingsViewModelProtocol, completion: @escaping () -> Void) { }
//}
//
//
//class FakeSettingsViewModelViewControllerDelegate: SettingsViewModelViewControllerDelegate {
//    func settingsViewModelNavigateToCategoriesView(_ settingsViewModel: listMaven.SettingsViewModelProtocol, withViewModel: listMaven.CategoriesViewModelProtocol) {}
//
//    func settingsViewModelDismissSelf(_ settingsViewModel: listMaven.SettingsViewModelProtocol) {}
//
//    func settingsViewModelPresentSafariVC(_ settingsViewModel: listMaven.SettingsViewModelProtocol, url: URL) {}
//
//    func settingsViewModel(_ settingsViewModel: listMaven.SettingsViewModelProtocol, openURL: URL) {}
//
//    func settingsViewModelPresentMailComposeVC(_ settingsViewModel: listMaven.SettingsViewModelProtocol, recipients: [String]) { }
//
//    var settingsViewModelDisplayAlertCalled = false
//    var settingsViewModelDisplayAlertCapturedWithTitleParam: String?
//    var settingsViewModelDisplayAlertCapturedWithMessageParam: String?
//
//    func settingsViewModelDisplayAlert(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        withTitle title: String?,
//        withMessage message: String
//    ) {
//        settingsViewModelDisplayAlertCalled = true
//        settingsViewModelDisplayAlertCapturedWithTitleParam = title
//        settingsViewModelDisplayAlertCapturedWithMessageParam = message
//    }
//
//    var settingsViewModelDisplayVerifyDeleteAlertCapturedWithTitleParam: String?
//    var settingsViewModelDisplayVerifyDeleteAlertCapturedWithMessageParam: String?
//    var settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue: Bool?
//
//    func settingsViewModelDisplayVerifyDeleteAlert(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        withTitle title: String,
//        withMessage message: String?,
//        completionHandler: @escaping (Bool) -> Void
//    ) {
//        settingsViewModelDisplayVerifyDeleteAlertCapturedWithTitleParam = title
//        settingsViewModelDisplayVerifyDeleteAlertCapturedWithMessageParam = message
//        completionHandler(settingsViewModelDisplayVerifyDeleteAlertStubCompletionValue ?? false)
//    }
//
//    var settingsViewModelShowUIActivityViewControllerCapturedWithItemParam: [Any]?
//
//    func settingsViewModelShowUIActivityViewController(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        withItems items: [Any]
//    ) {
//        settingsViewModelShowUIActivityViewControllerCapturedWithItemParam = items
//    }
//
//    var reloadTableViewCalled = false
//
//    func settingsViewModelReloadTableView(
//        _ settingsViewModel: SettingsViewModelProtocol
//    ) {
//        reloadTableViewCalled = true
//    }
//
//    var presentChooseThemeViewCapturedViewModelParam: BottomCardModalViewModelProtocol?
//    func settingsViewModelPresentChooseThemeView(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        withViewModel viewModel: BottomCardModalViewModelProtocol
//    ) {
//        presentChooseThemeViewCapturedViewModelParam = viewModel
//    }
//
//    var updateColorSchemeCalled = false
//
//    func settingsViewModelUpdateColorScheme(
//        _ settingsViewModel: SettingsViewModelProtocol
//    ) {
//        updateColorSchemeCalled = true
//    }
//
//    var navigateToManageAccountViewCapturedViewModelParam: ManageAccountViewModelProtocol?
//
//    func settingsViewModelNavigateToManageAccountView(
//        _ settingsViewModel: SettingsViewModelProtocol,
//        withViewModel viewModel: ManageAccountViewModelProtocol
//    ) {
//        navigateToManageAccountViewCapturedViewModelParam = viewModel
//    }
//
//    var navigateToListSettingsViewCalled = false
//
//    func settingsViewModelNavigateToListSettingsView(
//        _ settingsViewModel: SettingsViewModelProtocol
//    ) {
//        navigateToListSettingsViewCalled = true
//    }
//
//    var advancedSettingsViewCalled = false
//
//    func settingsViewModelNavigateToAdvancedSettingsView(
//        _ settingsViewModel: SettingsViewModelProtocol
//    ) {
//        advancedSettingsViewCalled = true
//    }
//}
