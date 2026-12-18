//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListDetailsViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ListDetailsViewModel!
//        
//        describe("Public properties") {
//            let fakeList = ListFactory.stubListWithItems(
//                name: "fakeList",
//                createDate: DateFactory.stubCurrentDate())
//            beforeEach {
//                subject = ListDetailsViewModel(list: fakeList)
//            }
//            
//            it("returns the right listNameText") {
//                let actual = subject.listNameText
//                let expected = fakeList.name
//                
//                expect(actual) == expected
//            }
//            
//            it("returns the right createdDateText") {
//                let actual = subject.createdDateText
//                let expected = fakeList.createdDate?.formatToMediumDateStyle
//                
//                expect(actual) == expected
//            }
//            
//            it("returns the right itemCountText") {
//                let actual = subject.itemCountText
//                let expected = "\(fakeList.items!.count) items"
//                
//                expect(actual) == expected
//            }
//        }
//    }
//}
