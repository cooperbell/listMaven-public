//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ProfileNameTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ProfileNameTableViewCellViewModel!
//        var fakeDelegate: FakeProfileNameTableViewCellViewModelDelegate!
//        
//        describe("init") {
//            let fakeName = "fakeName"
//            let fakeDelegate = FakeProfileNameTableViewCellViewModelDelegate()
//            let fakeMaskedCorners: MaskedCorners = .all
//            beforeEach {
//                subject = ProfileNameTableViewCellViewModel(
//                    name: fakeName,
//                    maskedCorners: fakeMaskedCorners,
//                    delegate: fakeDelegate)
//            }
//            
//            it("sets the nameTextfieldText property correctly") {
//                let actual = subject.nameTextfieldText
//                let expected = fakeName
//                
//                expect(actual) == expected
//            }
//            
//            it("assigns the given delegate to the subject's delegate property") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//            
//            it("sets the maskedCorners property correctly") {
//                let actual = subject.maskedCorners
//                let expected = fakeMaskedCorners
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("Public properties") {
//            describe("titleText") {
//                beforeEach {
//                    subject = ProfileNameTableViewCellViewModel(name: "fakeName")
//                }
//                
//                it("returns the right value") {
//                    let actual = subject.titleText
//                    let expected = "Name"
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("textFieldPlaceholder") {
//                beforeEach {
//                    subject = ProfileNameTableViewCellViewModel(name: "fakeName")
//                }
//                
//                it("returns the right text") {
//                    let actual = subject.textFieldPlaceholder
//                    let expected = "Name not set"
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("Public Methods") {
//            describe("textfieldDidEndEditing") {
//                context("text does not match nameTextfieldText") {
//                    let fakeWithText = "fakeWithText"
//                    beforeEach {
//                        fakeDelegate = FakeProfileNameTableViewCellViewModelDelegate()
//                        subject = ProfileNameTableViewCellViewModel(
//                            name: "fakeName",
//                            delegate: fakeDelegate)
//                        
//                        subject.textfieldDidEndEditing(withText: fakeWithText)
//                    }
//                    
//                    it("calls the delegate's profileNameTableViewCellViewModelUpdateUserName with the right name param") {
//                        let actual = fakeDelegate.profileNameTableViewCellViewModelUpdateUserNameCapturedNameParam
//                        let expected = fakeWithText
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeProfileNameTableViewCellViewModelDelegate: ProfileNameTableViewCellViewModelDelegate {
//    
//    var profileNameTableViewCellViewModelUpdateUserNameCapturedNameParam: String?
//    
//    func profileNameTableViewCellViewModelUpdateUserName(
//        _ profileNameTableViewViewModelCell: ProfileNameTableViewCellViewModelProtocol,
//        withName name: String
//    ) {
//        profileNameTableViewCellViewModelUpdateUserNameCapturedNameParam = name
//    }
//}
