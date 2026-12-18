import Quick
import Nimble

@testable import listMaven

class ListArrExtSpec: QuickSpec {
    override func spec() {
        describe("properties") {
            describe("ids") {
                let fakeUUID1 = "fakeUUID1"
                let fakeUUID2 = "fakeUUID2"
                let fakeList1 = ListFactory.stubList(uuid: fakeUUID1)
                let fakeList2 = ListFactory.stubList(uuid: fakeUUID2)
                let fakeLists = [fakeList1, fakeList2]
                
                it("returns the right ids") {
                    let actual = fakeLists.ids
                    let expected = [fakeUUID1, fakeUUID2]
                    
                    expect(actual) == expected
                }
            }
            
            describe("allItems") {
                let fakeItem1 = ListItemFactory.stubListItem()
                let fakeItem2 = ListItemFactory.stubListItem()
                let fakeList1 = ListFactory.stubList(items: [fakeItem1])
                let fakeList2 = ListFactory.stubList(items: [fakeItem2])
                let fakeLists = [fakeList1, fakeList2]
                
                it("returns the right items") {
                    let actual = fakeLists.allItems
                    let expected = [fakeItem1, fakeItem2]
                    
                    expect(actual) == expected
                }
            }
        }
        
        describe("methods") {
            // TODO: do

            describe("filterListsAndItemsOnCategory") {
                let fakeCategory = CategoryFactory.stubCategory()
                let fakeListItem = ListItemFactory.stubListItem(category: fakeCategory)
                let fakeListItem2 = ListItemFactory.stubListItem(category: nil)
                let fakeList = ListFactory.stubList(items: [fakeListItem])
                let fakeList2 = ListFactory.stubList(items: [fakeListItem2])
                let fakeLists = [fakeList, fakeList2]
                
                it("returns the right data") {
                    let actual = fakeLists.filterListsAndItemsOnCategory(categoryId: fakeCategory.uuid!)
                    let expected = [(list: fakeList, items: [fakeListItem])]
                    
                    expect(actual[0].list) == expected[0].list
                    expect(actual[0].items) == expected[0].items
                }
            }
        }
    }
}
