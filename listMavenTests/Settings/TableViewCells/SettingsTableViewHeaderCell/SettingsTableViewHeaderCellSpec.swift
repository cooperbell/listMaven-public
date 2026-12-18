//import Quick
//import Nimble
//
//@testable import listMaven
//
//class SettingsTableViewHeaderCellSpec: QuickSpec {
//    override func spec() {
//        var subject: SettingsTableViewHeaderCell!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = SettingsTableViewHeaderCell.newInstance()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.colors = fakeMavenColors
//        }
//        
//        describe("Lifecycle methods") {
//            describe("awakeFromNib") {
//                it("sets the right selection style") {
//                    let actual = subject.selectionStyle
//                    let expected = UITableViewCell.SelectionStyle.none
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("titleText") {
//            let fakeTitleText = "fakeTitleText"
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                subject.titleText = fakeTitleText
//            }
//            
//            describe("titleLabel") {
//                it("sets the right right text") {
//                    let actual = subject.titleLabel.text
//                    let expected = fakeTitleText
//                    
//                    expect(actual) == expected
//                }
//                
//                describe("text color") {
//                    it("calls the MavenColors' get method with the right case") {
//                        let actual = fakeMavenColors.getCapturedColorParam[0]
//                        let expected = MavenColor.labelSecondary
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("sets the right color") {
//                        let actual = subject.titleLabel.textColor.cgColor
//                        let expected = fakeMavenColors.getStubReturn?.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//    }
//}
