//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ActionButtonTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ActionButtonTableViewCellViewModel!
//        var fakeDelegate: FakeActionButtonTableViewCellViewModelDelegate!
//        
//        beforeEach {
//            fakeDelegate = FakeActionButtonTableViewCellViewModelDelegate()
//        }
//        
//        describe("init") {
//            let fakeTitle = "fakeTitle"
//            let fakeAttributedTitle = NSAttributedStringFactory.stub()
//            let fakeTitleColor = UIColor.yellow
//            let fakeBackgroundColor = UIColor.magenta
//            let fakeCornerRadius: CGFloat = 55
//            let fakeHighlightColor: UIColor? = .red
//            let fakeHorizontalConstraintConstant: CGFloat = 99
//            let fakeInitialEnabled = false
//            beforeEach {
//                subject = ActionButtonTableViewCellViewModel(
//                    title: fakeTitle,
//                    attributedTitle: fakeAttributedTitle,
//                    titleColor: fakeTitleColor,
//                    backgroundColor: fakeBackgroundColor,
//                    cornerRadius: fakeCornerRadius,
//                    highlightColor: fakeHighlightColor,
//                    horizontalConstraintConstant: fakeHorizontalConstraintConstant,
//                    initialEnabled: fakeInitialEnabled)
//            }
//            
//            it("sets the titleText var correctly") {
//                let actual = subject.titleText
//                let expected = fakeTitle
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the titleText var correctly") {
//                let actual = subject.attributedTitle
//                let expected = fakeAttributedTitle
//                
//                expect(actual?.isEqual(to: expected)).to(beTrue())
//            }
//            
//            it("sets the titleTextColor var correctly") {
//                let actual = subject.titleTextColor?.cgColor
//                let expected = fakeTitleColor.cgColor
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the backgroundColor var correctly") {
//                let actual = subject.backgroundColor.cgColor
//                let expected = fakeBackgroundColor.cgColor
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the cornerRadius var correctly") {
//                let actual = subject.cornerRadius
//                let expected = fakeCornerRadius
//                
//                expect(actual) == expected
//            }
//            
//            it("returns the right bool for attachHighlightChangeCallback") {
//                let actual = subject.attachHighlightChangeCallback
//                let expected = fakeHighlightColor != nil
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the highlightColor var correctly") {
//                let actual = subject.highlightColor?.cgColor
//                let expected = fakeHighlightColor?.cgColor
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the horizontalConstraintConstant var correctly") {
//                let actual = subject.horizontalConstraintConstant
//                let expected = fakeHorizontalConstraintConstant
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the initialEnabled var correctly") {
//                let actual = subject.initialEnabled
//                let expected = fakeInitialEnabled
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("Public methods") {
//            describe("buttonTapped") {
//                let fakeTag = 56789
//                beforeEach {
//                    subject = ActionButtonTableViewCellViewModel(title: "asdf", tag: fakeTag)
//                    subject.delegate = fakeDelegate
//                    
//                    subject.buttonTapped()
//                }
//                
//                it("calls the delegate's actionButtonTapped method with the right tag") {
//                    let actual = fakeDelegate.actionButtonTappedCapturedTagParam
//                    let expected = fakeTag
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeActionButtonTableViewCellViewModelDelegate: ActionButtonTableViewCellViewModelDelegate {
//    var actionButtonTappedCalled = false
//    var actionButtonTappedCapturedTagParam: Int?
//
//    func actionButtonTableViewCellViewModelActionButtonTapped(
//        _ actionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol,
//        withTag tag: Int?
//    ) {
//        actionButtonTappedCalled = true
//        actionButtonTappedCapturedTagParam = tag
//    }
//}
