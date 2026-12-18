import Quick
import Nimble

@testable import listMaven

class AddedItemDataRLMArrExtSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("first(name:)") {
                let fakeIndex = 0
                let fakeAddedItemDataRLM = AddedItemDataRLMFactory.stubAddedItemDataRLMArray()
                
                it("returns the right index") {
                    let actual = fakeAddedItemDataRLM.first(name: fakeAddedItemDataRLM[fakeIndex].name)
                    let expected = fakeAddedItemDataRLM[fakeIndex]
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
