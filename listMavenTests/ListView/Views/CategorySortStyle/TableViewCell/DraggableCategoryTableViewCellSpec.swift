//import Quick
//import Nimble
//
//@testable import listMaven
//
//class DraggableCategoryTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: DraggableCategoryTableViewCell!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = DraggableCategoryTableViewCell.newInstance()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.colors = fakeMavenColors
//        }
//        
//        describe("awakeFromNib") {
//            it("sets the correct selection style") {
//                let actual = subject.selectionStyle
//                let expected = UITableViewCell.SelectionStyle.none
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("Setting the title") {
//            let fakeTitle = "fakeTitle"
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                subject.title = fakeTitle
//            }
//            
//            it("sets the right text") {
//                let actual = subject.titleLabel.text
//                let expected = fakeTitle.localizedCapitalized
//                
//                expect(actual) == expected
//            }
//            
//            describe("text color") {
//                it("calls the MavenColors' get method with the right case") {
//                    let actual = fakeMavenColors.getCapturedColorParam[0]
//                    let expected = MavenColor.labelPrimary
//                    
//                    expect(actual) == expected
//                }
//                
//                it("sets the right color") {
//                    let actual = subject.titleLabel.textColor.cgColor
//                    let expected = fakeMavenColors.getStubReturn?.cgColor
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
