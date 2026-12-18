//import Quick
//import Nimble
//
//@testable import listMaven
//
//class LeftJustifiedTextTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: LeftJustifiedTextTableViewCellViewModel!
//        var fakeDelegate: FakeLeftJustifiedTextTableViewCellViewModelDelegate?
//        
//        beforeEach {
//            fakeDelegate = FakeLeftJustifiedTextTableViewCellViewModelDelegate()
//        }
//        
//        describe("init") {
//            let fakeTitle = "fakeTitle"
//            let fakeFont = FontFactory.stubFont()
//            let fakeHorizConstraint: CGFloat = 567
//            let fakeTitleLeadingOffset: CGFloat = 345
//            let fakeCenterYOffset: CGFloat = 887
//            let fakeTrailingOffset: CGFloat = 111
//            let fakeSupportingButtonTitle = "fakeSupportingButtonTitle"
//            let fakeShowBackgroundView = false
//
//            beforeEach {
//                subject = LeftJustifiedTextTableViewCellViewModel(
//                    title: fakeTitle,
//                    font: fakeFont,
//                    horizConstraint: fakeHorizConstraint,
//                    titleLeadingOffset: fakeTitleLeadingOffset,
//                    centerYOffset: fakeCenterYOffset,
//                    supportingButtonTitle: fakeSupportingButtonTitle,
//                    supportingButtonTrailingOffset: fakeTrailingOffset,
//                    showBackgroundView: fakeShowBackgroundView,
//                    delegate: fakeDelegate)
//            }
//            
//            it("sets the titleText var correctly") {
//                let actual = subject.titleText
//                let expected = fakeTitle
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the font var correctly") {
//                let actual = subject.font
//                let expected = fakeFont
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the horizConstraint var correctly") {
//                let actual = subject.horizConstraint
//                let expected = fakeHorizConstraint
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the titleLeadingOffset var correctly") {
//                let actual = subject.titleLeadingOffset
//                let expected = fakeTitleLeadingOffset
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the centerYOffset var correctly") {
//                let actual = subject.centerYOffset
//                let expected = fakeCenterYOffset
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the supportingButtonTitle var correctly") {
//                let actual = subject.supportingButtonTitle
//                let expected = fakeSupportingButtonTitle
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the supportingButtonTrailingOffset var correctly") {
//                let actual = subject.supportingButtonTrailingOffset
//                let expected = fakeTrailingOffset
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the showBackgroundView var correctly") {
//                let actual = subject.showBackgroundView
//                let expected = fakeShowBackgroundView
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the delegate var correctly") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//        }
//        
//        describe("Methods") {
//            describe("supportingButtonTapped") {
//                beforeEach {
//                    subject = LeftJustifiedTextTableViewCellViewModel(title: "asdf")
//                    subject.delegate = fakeDelegate
//                    
//                    subject.supportingButtonTapped()
//                }
//                
//                it("calls the delegate's supportingButtonTapped method") {
//                    let actual = fakeDelegate?.supportingButtonTappedCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//    }
//}
//
//class FakeLeftJustifiedTextTableViewCellViewModelDelegate: LeftJustifiedTextTableViewCellViewModelDelegate {
//    var supportingButtonTappedCalled = false
//
//    func leftJustifiedTextTableViewCellViewModelSupportingButtonTapped(_ leftJustifiedTextTableViewCellViewModel: LeftJustifiedTextTableViewCellViewModelProtocol?) {
//        supportingButtonTappedCalled = true
//    }
//}
