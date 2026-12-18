//import Quick
//import Nimble
//
//@testable import listMaven
//
//class TitleButtonTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: TitleButtonTableViewCellViewModel!
//        
//        describe("public properties") {
//            let fakeTitleProps = TitleButtonTableViewCellViewModel.TitleProperties(
//                text: "title",
//                textColor: .black,
//                font: UIFont(name: "Lato-Medium", size: 12))
//            let fakeRightButtonProps = TitleButtonTableViewCellViewModel.RightButtonProperties(
//                userInteractionEnabled: true,
//                imageName: .copy,
//                imageHighlightedName: .copy)
//            let fakeSelectionStyle = UITableViewCell.SelectionStyle.none
//            let fakeMaskedCorners: MaskedCorners = .all
//            let fakeShowBottomSeparator = true
//            let fakeTag = 1235
//            
//            beforeEach {
//                subject = TitleButtonTableViewCellViewModel(
//                    titleProperties: fakeTitleProps,
//                    rightButtonProperties: fakeRightButtonProps,
//                    selectionStyle: fakeSelectionStyle,
//                    maskedCorners: fakeMaskedCorners,
//                    showBottomSeparator: fakeShowBottomSeparator,
//                    tag: fakeTag)
//            }
//            
//            describe("title") {
//                it("sets the right titleText") {
//                    let actual = subject.titleText
//                    let expected = fakeTitleProps.text
//                    
//                    expect(actual) == expected
//                }
//                
//                it("sets the right titleTextColor") {
//                    let actual = subject.titleTextColor.cgColor
//                    let expected = fakeTitleProps.textColor.cgColor
//                    
//                    expect(actual) == expected
//                }
//                
//                it("sets the right titleFont") {
//                    let actual = subject.titleFont
//                    let expected = fakeTitleProps.font
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("rightButton") {
//                it("sets the right rightButtonUserInteractionEnabled") {
//                    let actual = subject.rightButtonUserInteractionEnabled
//                    
//                    expect(actual) == fakeRightButtonProps.userInteractionEnabled
//                }
//                
//                it("sets the right rightButtonImage") {
//                    let actual = subject.rightButtonImageName
//                    let expected = fakeRightButtonProps.imageName
//                    
//                    expect(actual) == expected
//                }
//                
//                it("sets the right rightButtonImageHighlighted") {
//                    let actual = subject.rightButtonImageHighlightedName
//                    let expected = fakeRightButtonProps.imageHighlightedName
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            it("sets the right selectionStyle") {
//                let actual = subject.selectionStyle
//                let expected = fakeSelectionStyle
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the right maskedCorners") {
//                let actual = subject.maskedCorners
//                let expected = fakeMaskedCorners
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the right showBottomSeparator") {
//                let actual = subject.showBottomSeparator
//                
//                expect(actual) == fakeShowBottomSeparator
//            }
//
//            it("sets the right tag") {
//                let actual = subject.tag
//                let expected = fakeTag
//                
//                expect(actual) == expected
//            }
//        }
//    }
//}
