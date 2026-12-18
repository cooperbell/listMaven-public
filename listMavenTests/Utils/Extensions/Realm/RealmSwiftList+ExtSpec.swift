//import Quick
//import Nimble
//import Foundation
//
//@testable import listMaven
//@testable import RealmSwift
//
//class RealmSwiftListExtSpec: QuickSpec {
//    override func spec() {
//        describe("Properties") {
//            describe("asArray") {
//                var fakeList: listMaven.List!
//                var fakeListRLM: ListRLM!
//
//                beforeEach {
//                    fakeList = ListFactory.stubListWithItems()
//                    fakeListRLM = ListRLM(fakeList, partition: "")
//                }
//
//                it("does stuff") {
//                    let actual = fakeListRLM.items.asArray
//                    let expected = fakeList.items?.compactMap { ListItemRLM($0, partition: "") }
//
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
