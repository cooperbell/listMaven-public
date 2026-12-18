//import Quick
//import Nimble
//
//@testable import listMaven
//
//class LeftJustifiedTitleTableViewHeaderSpec: QuickSpec {
//    override func spec() {
//        var subject: LeftTitleTableViewHeader!
//        var fakeViewModel: FakeLeftTitleTableViewHeaderViewModel!
//
//        beforeEach {
//            subject = LeftTitleTableViewHeader.newInstance()
//            fakeViewModel = FakeLeftTitleTableViewHeaderViewModel()
//        }
//        
//        describe("setCellUI") {
//            let fakeTitleText = "fakeTitle"
//            let fakeTitleFontSize: CGFloat = 12
//            let fakeBackgroundColor = UIColor.black
//            let fakeShowBottomSeparatorView = true
//            beforeEach {
//                fakeViewModel.titleText = fakeTitleText
//                fakeViewModel.titleFontSize = fakeTitleFontSize
//                fakeViewModel.backgroundColor = fakeBackgroundColor
//                fakeViewModel.showBottomSeparatorView = fakeShowBottomSeparatorView
//                
//                subject.viewModel = fakeViewModel
//            }
//            
//            it("sets the right title label text") {
//                let actual = subject.titleLabel.text
//                let expected = fakeTitleText
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the right title label font") {
//                let actual = subject.titleLabel.font
//                let expected = MavenFonts.latoSemiBold.withSize(fakeTitleFontSize)
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the right background color on the content view") {
//                let actual = subject.contentView.backgroundColor
//                let expected = fakeBackgroundColor
//                
//                expect(actual) == expected
//            }
//            
//            it("shows the bottom separator view") {
//                let actual = subject.bottomSeparatorView.isHidden
//                let expected = !fakeShowBottomSeparatorView
//                
//                expect(actual) == expected
//            }
//        }
//    }
//}
//
//class FakeLeftTitleTableViewHeaderViewModel: LeftTitleTableViewHeaderViewModelProtocol {
//    var titleText: String = ""
//    
//    var titleFontSize: CGFloat = 0
//    
//    var backgroundColor: UIColor = .black
//    
//    var showBottomSeparatorView: Bool = true
//}
