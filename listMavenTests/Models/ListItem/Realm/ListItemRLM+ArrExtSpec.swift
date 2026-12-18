import Quick
import Nimble

@testable import listMaven

class ListItemRLMArrExtSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("contains(id:)") {
                let fakeListItemRLMArray = ListItemRLMFactory.stubListItemRLMArray()
                let fakeId = fakeListItemRLMArray[0]._id
                
                it("returns true") {
                    let actual = fakeListItemRLMArray.contains(id: fakeId)
                    
                    expect(actual).to(beTrue())
                }
            }
            
            describe("getItemsWithCategoryId(_:)") {
                let fakeCategory = CategoryFactory.stubCategory()
                let fakeListItem1 = ListItemFactory.stubListItem(category: fakeCategory)
                let fakeListItem2 = ListItemFactory.stubListItem(category: fakeCategory)
                let fakeListItemRLM1 = ListItemRLMFactory.stubListItemRLM(listItem: fakeListItem1)
                let fakeListItemRLM2 = ListItemRLMFactory.stubListItemRLM(listItem: fakeListItem2)
                let fakeListItemRLMArr = [fakeListItemRLM1, fakeListItemRLM2]
                
                it("returns the right listItems") {
                    let actual = fakeListItemRLMArr.getItemsWithCategoryId(fakeCategory.uuid)
                    let expected = fakeListItemRLMArr
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
