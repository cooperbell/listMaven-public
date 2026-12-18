//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ConfirmLogoutViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ConfirmLogoutViewModel!
//        var fakeSessionManager: FakeSessionManager!
//        var fakeViewControllerDelegate: FakeBottomCardModalViewModelViewControllerDelegate!
//        
//        beforeEach {
//            fakeSessionManager = FakeSessionManager()
//            fakeViewControllerDelegate = FakeBottomCardModalViewModelViewControllerDelegate()
//        }
//
//        describe("init") {
//            beforeEach {
//                subject = ConfirmLogoutViewModel()
//            }
//            
//            it("sets the right value for the titleText property") {
//                let actual = subject.titleText
//                let expected = "Log out"
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("ActionButtonTableViewCellViewModelDelegate") {
//            describe("actionButtonTableViewCellViewModelActionButtonTapped(_:withTag:)") {
//                describe("button row type") {
//                    context("cancel") {
//                        beforeEach {
//                            let tag = ConfirmCancelOptionsViewModel.RowType.cancelButton.hashValue
//                            subject = ConfirmLogoutViewModel()
//                            subject.viewControllerDelegate = fakeViewControllerDelegate
//
//                            subject.actionButtonTableViewCellViewModelActionButtonTapped(FakeActionButtonTableViewCellViewModel(), withTag: tag)
//                        }
//
//                        it("calls the view controller delegate's dismiss self method") {
//                            let actual = fakeViewControllerDelegate?.dismissSelfCalled
//
//                            expect(actual).to(beTrue())
//                        }
//                    }
//
//                    context("confirm") {
//                        describe("SessionManager's logOutUser's completion result") {
//                            context("error does not exist") {
//                                beforeEach {
//                                    fakeSessionManager.logOutUserStubCompletion = nil
//                                    fakeViewControllerDelegate?.toggleLoadingAnimationCapturedShowParam = []
//                                    let tag = ConfirmCancelOptionsViewModel.RowType.confirmButton.hashValue
//                                    subject = ConfirmLogoutViewModel()
//                                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                                    subject.sessionManager = fakeSessionManager
//
//                                    subject.actionButtonTableViewCellViewModelActionButtonTapped(FakeActionButtonTableViewCellViewModel(), withTag: tag)
//                                }
//                                
//                                it("calls the toggleLoadingAnimation first with true") {
//                                    let actual = fakeViewControllerDelegate?.toggleLoadingAnimationCapturedShowParam[0]
//                                    
//                                    expect(actual).to(beTrue())
//                                }
//
//                                it("calls the SessionManager's logOutUser method") {
//                                    let actual = fakeSessionManager.logOutUserCalled
//
//                                    expect(actual).to(beTrue())
//                                }
//                                
//                                it("calls the toggleLoadingAnimation second with false") {
//                                    let actual = fakeViewControllerDelegate?.toggleLoadingAnimationCapturedShowParam[1]
//                                    
//                                    expect(actual).to(beFalse())
//                                }
//
//                                it("does not call the viewControllerDelegate's showErrorAlert method") {
//                                    let actual = fakeViewControllerDelegate.showErrorAlertCalled
//                                    
//                                    expect(actual).to(beFalse())
//                                }
//                            }
//                            
//                            context("error exists") {
//                                beforeEach {
//                                    fakeSessionManager.logOutUserStubCompletion = FakeError.fakeError
//                                    fakeViewControllerDelegate?.toggleLoadingAnimationCapturedShowParam = []
//                                    let tag = ConfirmCancelOptionsViewModel.RowType.confirmButton.hashValue
//                                    subject = ConfirmLogoutViewModel()
//                                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                                    subject.sessionManager = fakeSessionManager
//
//                                    subject.actionButtonTableViewCellViewModelActionButtonTapped(FakeActionButtonTableViewCellViewModel(), withTag: tag)
//                                }
//                                
//                                it("calls the toggleLoadingAnimation first with true") {
//                                    let actual = fakeViewControllerDelegate?.toggleLoadingAnimationCapturedShowParam[0]
//                                    
//                                    expect(actual).to(beTrue())
//                                }
//
//                                it("calls the SessionManager's logOutUser method") {
//                                    let actual = fakeSessionManager.logOutUserCalled
//
//                                    expect(actual).to(beTrue())
//                                }
//                                
//                                it("calls the toggleLoadingAnimation second with false") {
//                                    let actual = fakeViewControllerDelegate?.toggleLoadingAnimationCapturedShowParam[1]
//                                    
//                                    expect(actual).to(beFalse())
//                                }
//
//                                it("calls the viewControllerDelegate's showErrorAlert method with the right title") {
//                                    let actual = fakeViewControllerDelegate.showOkayAlertCapturedTitleParam
//                                    let expected = "An error occured"
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("calls the viewControllerDelegate's showErrorAlert method with the right message") {
//                                    let actual = fakeViewControllerDelegate.showOkayAlertCapturedMessageParam
//                                    let expected = "Please try again."
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
