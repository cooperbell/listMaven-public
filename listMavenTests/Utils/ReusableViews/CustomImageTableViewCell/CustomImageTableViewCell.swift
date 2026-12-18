//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CustomImageTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: CustomImageTableViewCell!
//        var fakeViewModel: CustomImageTableViewCellViewModelProtocol!
//        
//        beforeEach {
//            subject = CustomImageTableViewCell.newInstance()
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
//        describe("setCellUI") {
//            beforeEach {
//                let fakeImage = ImageFactory.fakeImage
//                fakeViewModel = CustomImageTableViewCellViewModel(image: fakeImage)
//                
//                subject.viewModel = fakeViewModel
//            }
//            
//            it("it sets the correct image") {
//                let actual = subject.customImageView.image?.pngData()
//                let expected = fakeViewModel.image?.pngData()
//
//                expect(actual) == expected
//            }
//        }
//    }
//}
