import Quick
import Nimble

@testable import listMaven

class ListRLMExtSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("overwriteFrom(_:)") {
                let fakeListRLM = ListRLM(ListFactory.stubListWithItems(), ownerId: "")
                let fakeList = ListFactory.stubListWithItems()

                beforeEach {
                    fakeListRLM?.overwriteFrom(fakeList)
                }
                
                it("overwrites correctly") {
                    expect(fakeListRLM?.name) == fakeList.name
                    expect(fakeListRLM?.listItemSortStyle) == fakeList.listItemSortStyle?.rawValue
                    expect(fakeListRLM?.categorySortStyle) == fakeList.categorySortStyle?.rawValue
                    expect(fakeListRLM?.listItemOrder.asArray) == fakeList.listItemOrder
                    expect(fakeListRLM?.categoryOrder.asArray) == fakeList.categoryOrder
//                    expect(fakeListRLM?.items.asArray) == fakeList.items?.compactMap { ListItemRLM($0, partition: fakeListRLM!._partition) }
                }
            }
        }
    }
}
