//import Quick
//import Nimble
//
//@testable import listMaven
//
//class LargeTitleTableViewHeaderViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: LargeTitleTableViewHeaderViewModel!
//        var fakeDelegate: FakeLargeTitleTableViewHeaderViewModelDelegate!
//        
//        beforeEach {
//            fakeDelegate = FakeLargeTitleTableViewHeaderViewModelDelegate()
//        }
//        
//        describe("init") {
//            let fakeTitle = "title"
//            let fakeRightButtonImageName = ImageName.copy
//            let fakeRightButtonHighlightedImageName = ImageName.copy
//            let fakeImpactOnRightButtonTap = true
//            
//            beforeEach {
//                subject = LargeTitleTableViewHeaderViewModel(
//                    title: fakeTitle,
//                    rightButtonImageName: fakeRightButtonImageName,
//                    rightButtonHighlightedImageName: fakeRightButtonHighlightedImageName,
//                    impactOnRightButtonTap: fakeImpactOnRightButtonTap,
//                    delegate: fakeDelegate
//                )
//            }
//            
//            it("sets the titleText property correctly") {
//                let actual = subject.titleText
//                let expected = fakeTitle
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the rightButtonImageName property correctly") {
//                let actual = subject.rightButtonImageName
//                let expected = fakeRightButtonImageName
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the rightButtonHighlightedImavgeName property correctly") {
//                let actual = subject.rightButtonHighlightedImageName
//                let expected = fakeRightButtonHighlightedImageName
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the delegate property correctly") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//        }
//    }
//}
//
//class FakeLargeTitleTableViewHeaderViewModelDelegate: LargeTitleTableViewHeaderViewModelDelegate {
//    func largeTitleTableViewHeaderViewModelBackButtonTapped(
//        _ largeTitleTableViewHeaderViewModel: listMaven.LargeTitleTableViewHeaderViewModelProtocol
//    ) { }
//    
//    func largeTitleTableViewHeaderViewModelDoneButtonTapped(
//        _ largeTitleTableViewHeaderViewModel: listMaven.LargeTitleTableViewHeaderViewModelProtocol
//    ) { }
//    
//    var rightButtonTappedCalled = false
//
//    func largeTitleTableViewHeaderViewModelRightButtonTapped(
//        _ largeTitleTableViewHeaderViewModel: LargeTitleTableViewHeaderViewModelProtocol
//    ) {
//        rightButtonTappedCalled = true
//    }
//}
