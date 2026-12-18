import Quick
import Nimble

@testable import listMaven

class AddedItemDataRLMExtSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("overwriteFrom(_:)") {
                let fakeAddedItemData = AddedItemDataFactory.stubAddedItemData()
                let fakeAddedItemData2 = AddedItemDataFactory.stubAddedItemData()
                let fakeAddedItemDataRLM = AddedItemDataRLM(fakeAddedItemData, partition: "")
                
                beforeEach {
                    fakeAddedItemDataRLM?.overwriteFrom(fakeAddedItemData2)
                }

                // this isn't done
                it("correctly overwrites") {
                    expect(fakeAddedItemDataRLM?.name) == fakeAddedItemData2.name
                    expect(fakeAddedItemDataRLM?.stem) == fakeAddedItemData2.stem
                    expect(fakeAddedItemDataRLM?.datesAdded.asArray) == fakeAddedItemData2.datesAdded
//                    expect(fakeAddedItemDataRLM?.categoryData.asArray) == fakeAddedItemData2.categoryData?.compactMap { CategoryDataRLM($0) }
                    
                }
            }
        }
    }
}
