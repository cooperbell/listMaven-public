//import Quick
//import Nimble
//
//@testable import listMaven
//
//class TitleSubtitleTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: TitleSubtitleTableViewCellViewModel!
//        
//        describe("init") {
//            let fakeTitleText = "fakeTitleText"
//            let fakeSubtitleText = "fakeSubtitleText"
//            let fakeMaskedCorners = MaskedCorners.all
//            let fakeShowBottomSeparator = Bool.random()
//
//            beforeEach {
//                subject = TitleSubtitleTableViewCellViewModel(
//                    titleText: fakeTitleText,
//                    subtitleText: fakeSubtitleText,
//                    maskedCorners: fakeMaskedCorners,
//                    showBottomSeparator: fakeShowBottomSeparator)
//            }
//
//            it("sets the titleText var correctly") {
//                let actual = subject.titleText
//                let expected = fakeTitleText
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the subtitleText var correctly") {
//                let actual = subject.subtitleText
//                let expected = fakeSubtitleText
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the maskedCorners var correctly") {
//                let actual = subject.maskedCorners
//                let expected = fakeMaskedCorners
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the showBottomSeparator var correctly") {
//                let actual = subject.showBottomSeparator
//                let expected = fakeShowBottomSeparator
//                
//                expect(actual) == expected
//            }
//        }
//    }
//}
