//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ManageAccountViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ManageAccountViewModel!
//        var fakeDelegate: FakeManageAccountViewModelDelegate!
//        var fakeViewControllerDelegate: FakeManageAccountViewModelViewControllerDelegate!
//        
//        beforeEach {
//            fakeDelegate = FakeManageAccountViewModelDelegate()
//            fakeViewControllerDelegate = FakeManageAccountViewModelViewControllerDelegate()
//        }
//        
//        describe("init") {
//            beforeEach {
//                subject = ManageAccountViewModel(delegate: fakeDelegate)
//            }
//            
//            it("sets the delegate correctly") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//        }
//        
//        describe("numberOfRowsInSection(_:)") {
//            beforeEach {
//                subject = ManageAccountViewModel()
//            }
//            
//            it("returns the right number") {
//                let actual = subject.numberOfRowsInSection(0)
//                let expected = ManageAccountViewRowType.allCases.count
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("getRowType(at:)") {
//            beforeEach {
//                subject = ManageAccountViewModel()
//            }
//            
//            describe("row number") {
//                context("0") {
//                    let indexPath = IndexPath(row: 0, section: 0)
//                    beforeEach {
//                        subject = ManageAccountViewModel()
//                    }
//                    
//                    it("returns the right row type") {
//                        let actual = subject.getRowType(at: indexPath)
//                        let expected = ManageAccountViewRowType.profileOverview
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("1") {
//                    let indexPath = IndexPath(row: 1, section: 0)
//                    beforeEach {
//                        subject = ManageAccountViewModel()
//                    }
//                    
//                    it("returns the right row type") {
//                        let actual = subject.getRowType(at: indexPath)
//                        let expected = ManageAccountViewRowType.logout
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("2") {
//                    let indexPath = IndexPath(row: 2, section: 0)
//                    beforeEach {
//                        subject = ManageAccountViewModel()
//                    }
//                    
//                    it("returns the right row type") {
//                        let actual = subject.getRowType(at: indexPath)
//                        let expected = ManageAccountViewRowType.updateUserName
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//        
//        describe("getHeightForRowAt(at:)") {
//            describe("row type") {
//                context("profileOverview") {
//                    let indexPath = IndexPath(row: 0, section: 0)
//                    beforeEach {
//                        subject = ManageAccountViewModel()
//                    }
//                    
//                    it("returns the right value") {
//                        let actual = subject.getHeightForRow(at: indexPath)
//                        let expected: CGFloat = 90
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("logout") {
//                    let indexPath = IndexPath(row: 1, section: 0)
//                    beforeEach {
//                        subject = ManageAccountViewModel()
//                    }
//                    
//                    it("returns the right value") {
//                        let actual = subject.getHeightForRow(at: indexPath)
//                        let expected: CGFloat = 50
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("updateUserName") {
//                    let indexPath = IndexPath(row: 2, section: 0)
//                    beforeEach {
//                        subject = ManageAccountViewModel()
//                    }
//                    
//                    it("returns the right value") {
//                        let actual = subject.getHeightForRow(at: indexPath)
//                        let expected: CGFloat = 50
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("removeAccount") {
//                    let indexPath = IndexPath(row: 3, section: 0)
//                    beforeEach {
//                        subject = ManageAccountViewModel()
//                    }
//                    
//                    it("returns the right value") {
//                        let actual = subject.getHeightForRow(at: indexPath)
//                        let expected: CGFloat = 56
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//        
//        describe("rowTapped(at:)") {
//            describe("row type") {
//                context("logout") {
//                    let indexPath = IndexPath(row: 1, section: 0)
//                    beforeEach {
//                        subject = ManageAccountViewModel()
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        
//                        subject.rowTapped(at: indexPath)
//                    }
//                    
//                    it("calls the viewControllerDelegate's presentBottomCardModalView with the right title param") {
//                        let actual = fakeViewControllerDelegate.presentBottomCardModalViewCapturedViewModelParam
//                        let expected = ConfirmLogoutViewModel.self
//                        
//                        expect(actual).to(beAnInstanceOf(expected))
//                    }
//                }
//                
//                context("updateUserName") {
//                    let indexPath = IndexPath(row: 2, section: 0)
//                    beforeEach {
//                        fakeDelegate.getUserProfileDataStubReturn = (userName: "fakeUserName", email: nil)
//                        fakeViewControllerDelegate.showTextfieldAlertStubCompletion = "fakeNewName"
//                        subject = ManageAccountViewModel(delegate: fakeDelegate)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        
//                        subject.rowTapped(at: indexPath)
//                    }
//                    
//                    it("calls the viewControllerDelegate's showTextfieldAlert with the right title param") {
//                        let actual = fakeViewControllerDelegate.showTextfieldAlertCapturedTitleParam
//                        let expected = "Update your name"
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the viewControllerDelegate's showTextfieldAlert with the right message param") {
//                        let actual = fakeViewControllerDelegate.showTextfieldAlertCapturedMessageParam
//                        
//                        expect(actual).to(beNil())
//                    }
//                    
//                    it("calls the viewControllerDelegate's showTextfieldAlert with the right defaultText param") {
//                        let actual = fakeViewControllerDelegate.showTextfieldAlertCapturedDefaultTextParam
//                        let expected = fakeDelegate.getUserProfileDataStubReturn?.userName
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the delegate's updateUserName") {
//                        let actual = fakeDelegate.updateUserNameCapturedUserNameParam
//                        let expected = fakeViewControllerDelegate.showTextfieldAlertStubCompletion
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("removeAccount") {
//                    let indexPath = IndexPath(row: 3, section: 0)
//                    beforeEach {
//                        subject = ManageAccountViewModel()
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        
//                        subject.rowTapped(at: indexPath)
//                    }
//                    
//                    it("calls the viewControllerDelegate's presentBottomCardModalView with the right title param") {
//                        let actual = fakeViewControllerDelegate.presentBottomCardModalViewCapturedViewModelParam
//                        let expected = ConfirmRemoveAccountViewModel.self
//                        
//                        expect(actual).to(beAnInstanceOf(expected))
//                    }
//                }
//            }
//        }
//        
//        describe("view model getters") {            
//            describe("getProfileOverviewCellViewModel") {
//                beforeEach {
//                    subject = ManageAccountViewModel()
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
//            describe("getLogoutViewModel") {
//                beforeEach {
//                    subject = ManageAccountViewModel()
//                }
//                
//                it("returns an object of the right instance") {
//                    let actual = subject.getLogoutViewModel()
//                    let expected = TitleButtonTableViewCellViewModel.self
//                    
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//            
//            describe("getUpdateUserNameCellViewModel") {
//                beforeEach {
//                    subject = ManageAccountViewModel()
//                }
//                
//                it("returns an object of the right instance") {
//                    let actual = subject.getUpdateUserNameCellViewModel()
//                    let expected = TitleButtonTableViewCellViewModel.self
//                    
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//            
//            describe("getChangePasswordCellViewModel") {
//                beforeEach {
//                    subject = ManageAccountViewModel()
//                }
//                
//                it("returns an object of the right instance") {
//                    let actual = subject.getChangePasswordCellViewModel()
//                    let expected = TitleButtonTableViewCellViewModel.self
//                    
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//            
//            describe("getRemoveAccountCellViewModel") {
//                beforeEach {
//                    subject = ManageAccountViewModel()
//                }
//                
//                it("returns an object of the right instance") {
//                    let actual = subject.getRemoveAccountCellViewModel()
//                    let expected = TitleButtonTableViewCellViewModel.self
//                    
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//        }
//    }
//}
//
//class FakeManageAccountViewModelDelegate: ManageAccountViewModelDelegate {
//    var getUserProfileDataCalled = false
//    var getUserProfileDataStubReturn: (userName: String?, email: String?)?
//    
//    func manageAccountViewModelGetUserProfileData(
//        _ manageAccountViewModel: ManageAccountViewModelProtocol
//    ) -> (userName: String?, email: String?)? {
//        getUserProfileDataCalled = true
//        return getUserProfileDataStubReturn
//    }
//    
//    var updateUserNameCapturedUserNameParam: String?
//    var updateUserNameStubReturn: Error?
//
//    func manageAccountViewModel(
//        _ manageAccountViewModel: ManageAccountViewModelProtocol,
//        updateUserName userName: String
//    ) -> Error? {
//        updateUserNameCapturedUserNameParam = userName
//        return updateUserNameStubReturn
//    }
//}
//
//class FakeManageAccountViewModelViewControllerDelegate: ManageAccountViewModelViewControllerDelegate {
//    func manageAccountViewModelPopSelf(
//        _ manageAccountViewModel: listMaven.ManageAccountViewModelProtocol
//    ) { }
//    
//    var reloadTableViewCalled = false
//
//    func manageAccountViewModelReloadTableView(
//        _ manageAccountViewModel: ManageAccountViewModelProtocol
//    ) {
//        reloadTableViewCalled = true
//    }
//    
//    var displayConfirmCancelAlertCapturedTitleParam: String?
//    var displayConfirmCancelAlertCapturedMessageParam: String?
//    var displayConfirmCancelAlertStubCompletion: Bool?
//
//    func manageAccountViewModelDisplayConfirmCancelAlert(
//        _ manageAccountViewModel: ManageAccountViewModelProtocol,
//        withTitle title: String,
//        withMessage message: String?,
//        completion: @escaping (Bool) -> Void
//    ) {
//        displayConfirmCancelAlertCapturedTitleParam = title
//        displayConfirmCancelAlertCapturedMessageParam = message
//        completion(displayConfirmCancelAlertStubCompletion ?? false)
//    }
//    
//    var showTextfieldAlertCapturedTitleParam: String?
//    var showTextfieldAlertCapturedMessageParam: String?
//    var showTextfieldAlertCapturedDefaultTextParam: String?
//    var showTextfieldAlertStubCompletion: String?
//    
//    func manageAccountViewModelShowTextfieldAlert(
//        _ manageAccountViewModel: ManageAccountViewModelProtocol,
//        title: String,
//        message: String?,
//        defaultText: String?,
//        completion: @escaping (String?) -> Void
//    ) {
//        showTextfieldAlertCapturedTitleParam = title
//        showTextfieldAlertCapturedMessageParam = message
//        showTextfieldAlertCapturedDefaultTextParam = defaultText
//        completion(showTextfieldAlertStubCompletion)
//    }
//    
//    var presentBottomCardModalViewCapturedViewModelParam: BottomCardModalViewModelProtocol?
//
//    func manageAccountViewModelPresentBottomCardModalView(
//        _ manageAccountViewModel: ManageAccountViewModelProtocol,
//        withViewModel viewModel: BottomCardModalViewModelProtocol
//    ) {
//        presentBottomCardModalViewCapturedViewModelParam = viewModel
//    }
//}
