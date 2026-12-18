import Quick
import Nimble

@testable import listMaven

class ListItemArrExtSpec: QuickSpec {
    override func spec() {
        describe("Properties") {            
            describe("ids") {
                let fakeId1 = "fakeId1"
                let fakeId2 = "fakeId2"
                let fakeListItem1 = ListItemFactory.stubListItem(uuid: fakeId1)
                let fakeListItem2 = ListItemFactory.stubListItem(uuid: fakeId2)
                let fakeListItems = [fakeListItem1, fakeListItem2]

                it("correctly returns the ids") {
                    let actual = fakeListItems.ids
                    let expected = [fakeId1, fakeId2]
                    
                    expect(actual) == expected
                }
            }
            
            describe("categories") {
                let fakeCategory1 = CategoryFactory.stubCategory(name: "fakeCategory1")
                let fakeCategory2 = CategoryFactory.stubCategory(name: "fakeCategory2")
                let fakeItem1 = ListItemFactory.stubListItem(category: fakeCategory1)
                let fakeItem2 = ListItemFactory.stubListItem(category: fakeCategory2)
                let fakeListItems = [fakeItem1, fakeItem2]
                
                it("returns the right values") {
                    let actual = fakeListItems.categories.sortedAToZ
                    let expected = [fakeCategory1, fakeCategory2].sortedAToZ
    
                    expect(actual) == expected
                }
            }
            
            describe("uniqueCategories") {
                let fakeCategory1 = CategoryFactory.stubCategory(name: "fakeCategory1")
                let fakeCategory2 = CategoryFactory.stubCategory(name: "fakeCategory2")
                let fakeItem1 = ListItemFactory.stubListItem(category: fakeCategory1)
                let fakeItem2 = ListItemFactory.stubListItem(category: fakeCategory2)
                let fakeItem3 = ListItemFactory.stubListItem(category: fakeCategory2)
                let fakeListItems = [fakeItem1, fakeItem2, fakeItem3]
    
                it("returns the right categories") {
                    let actual = fakeListItems.uniqueCategories.sortedAToZ
                    let expected = [fakeCategory1, fakeCategory2].sortedAToZ
    
                    expect(actual) == expected
                }
            }
        }
        
        describe("Methods") {
            describe("sorted(by:sortOrder:)") {
                context("alphabetically") {
                    let fakeListItem = ListItemFactory.stubListItem(name: "Apples")
                    let fakeListItem2 = ListItemFactory.stubListItem(name: "Bananas")
                    let fakeListItem3 = ListItemFactory.stubListItem(name: "Cantaloupe")
                    let fakeListItems = [fakeListItem3, fakeListItem2, fakeListItem]
                    
                    it("sorts correctly") {
                        let actual = fakeListItems.sorted(by: .alphabetical)
                        let expected = [fakeListItem, fakeListItem2, fakeListItem3]
                        
                        expect(actual) == expected
                    }
                }
            }

            describe("contains(id:)") {
                let fakeListItem = ListItemFactory.stubListItem()
                let fakeListItems = [fakeListItem]
                
                it("returns the right boolean") {
                    let actual = fakeListItems.contains(id: fakeListItem.uuid)
                    
                    expect(actual).to(beTrue())
                }
            }
            
            describe("firstIndexOf(id:)") {
                let fakeListItem = ListItemFactory.stubListItem()
                let fakeListItems = [fakeListItem]
                
                it("returns the right boolean") {
                    let actual = fakeListItems.firstIndex(of: fakeListItem.uuid)
                    let expected = 0
                    
                    expect(actual) == expected
                }
            }
            
            describe("getItemsWithCategory(_:)") {
                let fakeCategory1 = CategoryFactory.stubCategory(name: "fakeCategory1")
                let fakeListItem1 = ListItemFactory.stubListItem(category: fakeCategory1)
                let fakeListItem2 = ListItemFactory.stubListItem(category: nil)
                let fakeListItems = [fakeListItem1, fakeListItem2]
                
                it("returns the right list items") {
                    let actual = fakeListItems.getItemsWithCategoryId(fakeCategory1.uuid)
                    let expected = [fakeListItem1]
                    
                    expect(actual) == expected
                }
            }
        }
        
        describe("mutating methods") {
            describe("removeCheckedItems") {
                let fakeListItem1 = ListItemFactory.stubListItem(checked: true)
                let fakeListItem2 = ListItemFactory.stubListItem(checked: true)
                var fakeListItems = [fakeListItem1, fakeListItem2]

                fakeListItems.removeCheckedItems()

                it("removes the items") {
                    let actual = fakeListItems

                    expect(actual).to(beEmpty())
                }
            }
        }
    }
}
