//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CenterTitleTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: CenterTitleTableViewCellViewModel!
//        
//        describe("init") {
//            let fakeTitle = "fakeTitle"
//            let fakeFont = FontFactory.stubFont()
//            let fakeTitleTextColor = UIColor.blue
//            let fakeOffset: CGFloat = 5
//            let fakeSelectionStyle = UITableViewCell.SelectionStyle.blue
//            let fakeAttrTitle = fakeTitle.underlined
//
//            beforeEach {
//                subject = CenterTitleTableViewCellViewModel(
//                    title: fakeTitle,
//                    font: fakeFont,
//                    titleTextColor: fakeTitleTextColor,
//                    attributedTitle: fakeAttrTitle,
//                    yOffset: fakeOffset,
//                    selectionStyle: fakeSelectionStyle)
//            }
//            
//            it("sets the titleText var correctly") {
//                let actual = subject.titleText
//                let expected = fakeTitle
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the titleFont var correctly") {
//                let actual = subject.titleFont
//                let expected = fakeFont
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the titleTextColor var correctly") {
//                let actual = subject.titleTextColor?.cgColor
//                let expected = fakeTitleTextColor.cgColor
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the attributedTitle var correctly") {
//                let actual = subject.attributedTitle?.isEqual(to: fakeAttrTitle)
//                
//                expect(actual).to(beTrue())
//            }
//            
//            it("sets the yOffset var correctly") {
//                let actual = subject.yOffset
//                let expected = fakeOffset
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the selectionStyle var correctly") {
//                let actual = subject.selectionStyle
//                let expected = fakeSelectionStyle
//                
//                expect(actual) == expected
//            }
//        }
//    }
//}
