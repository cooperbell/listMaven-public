//import Quick
//import Nimble
//
//@testable import listMaven
//
//class LeftTitleTableViewHeaderViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: LeftTitleTableViewHeaderViewModelProtocol!
//        
//        describe("Properties") {
//            context("default parameters") {
//                let fakeTitle = "fakeTitle"
//                beforeEach {
//                    subject = LeftTitleTableViewHeaderViewModel(title: fakeTitle)
//                }
//                
//                describe("title") {
//                    it("sets the right title") {
//                        let actual = subject.titleText
//                        let expected = fakeTitle
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("titleFontSize") {
//                    it("sets the right titleFontSize") {
//                        let actual = subject.titleFontSize
//                        let expected: CGFloat = 18
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("backgroundColor") {
//                    it("sets the right backgroundColor") {
//                        let actual = subject.backgroundColor.cgColor
//                        let expected = UIColor.backgroundPrimaryLight.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                describe("showBottomSeparatorView") {
//                    it("sets the right showBottomSeparatorView") {
//                        let actual = subject.showBottomSeparatorView
//                        
//                        expect(actual).to(beFalse())
//                    }
//                }
//            }
//        }
//    }
//}
