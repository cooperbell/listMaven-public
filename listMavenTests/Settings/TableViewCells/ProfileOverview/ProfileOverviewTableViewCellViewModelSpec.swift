//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ProfileOverviewTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ProfileOverviewTableViewCellViewModel!
//        
//        describe("Public properties") {
//            describe("titleText") {
//                let fakeName = "fakeName"
//                let fakeEmail = "fakeEmail"
//                
//                beforeEach {
//                    subject = ProfileOverviewTableViewCellViewModel(name: fakeName, email: fakeEmail)
//                }
//                
//                it("returns the right NSAttributedString") {
//                    let actual = subject.titleText
//                    let expected = StringUtils.createDynamicTitleSubtitleString(str1: fakeName, str2: fakeEmail)
//                    
//                    expect(actual?.isEqual(to: expected)).to(beTrue())
//                }
//            }
//        }
//    }
//}
