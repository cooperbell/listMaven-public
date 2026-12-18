import Quick
import Nimble

@testable import listMaven

class ListExtSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("isSectionCollapsed") {
                var fakeList: List!
                beforeEach {
                    fakeList = ListFactory.stubList(collapsedSections: [.uncategorized])
                }
                
                context("section is in collapsedSections") {
                    it("returns true") {
                        let actual = fakeList.isSectionCollapsed(.uncategorized)
                        
                        expect(actual).to(beTrue())
                    }
                }
            }
            
            describe("Static") {
                describe("generateNewList") {
                    context("name argument supplied") {
                        let fakeName = "fakeName"
                        
                        it("returns a new list object with the right name") {
                            let actual = List.generateNewList(withName: fakeName).name
                            let expected = fakeName
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("name argument not supplied") {
                        it("returns a new list object with the right name") {
                            let actual = List.generateNewList().name
                            let expected = "New List"
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
            
            describe("Mutating") {
                describe("overwriteDataFrom(_:ignoreItems:)") {
                    context("ignore items false") {
                        let fakeItem1 = ListItemFactory.stubListItem()
                        let fakeItem2 = ListItemFactory.stubListItem()
                        var fakeList1 = ListFactory.stubList(items: [fakeItem1])
                        let fakeList2 = ListFactory.stubList(
                            name: "newName",
                            createDate: DateFactory.stubDistantPast,
                            items: [fakeItem2],
                            listItemSortStyle: .custom,
                            listItemOrder: ["1", "2"],
                            categorySortStyle: .custom,
                            categoryOrder: ["1", "2"])
                        
                        beforeEach {
                            fakeList1.overwriteDataFrom(fakeList2, ignoreItems: false)
                        }
                        
                        it("correctly overwrites the fields") {
                            let actual = fakeList1
                            let expected = fakeList2
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("ignore items true") {
                        let fakeItem1 = ListItemFactory.stubListItem()
                        let fakeItem2 = ListItemFactory.stubListItem()
                        var fakeList1 = ListFactory.stubList(items: [fakeItem1])
                        let fakeList2 = ListFactory.stubList(
                            name: "newName",
                            createDate: DateFactory.stubDistantPast,
                            items: [fakeItem2],
                            listItemSortStyle: .custom,
                            listItemOrder: ["1", "2"],
                            categorySortStyle: .custom,
                            categoryOrder: ["1", "2"])
                        
                        beforeEach {
                            fakeList1.overwriteDataFrom(fakeList2, ignoreItems: true)
                        }
                        
                        it("correctly overwrites the fields") {
                            let actual = fakeList1
                            var expected = fakeList2
                            expected.items = fakeList1.items
                            
                            expect(actual) == expected
                        }
                    }
                }

//                describe("removeAllCheckedItems") {
//                    let fakeItem1 = ListItemFactory.stubListItem(checked: true)
//                    let fakeItem2 = ListItemFactory.stubListItem(checked: true)
//                    var fakeList = ListFactory.stubList(items: [fakeItem1, fakeItem2])
//
//                    fakeList.removeAllCheckedItems()
//
//                    it("removes the items") {
//                        let actual = fakeList.items
//
//                        expect(actual).to(beEmpty())
//                    }
//                }
                
                describe("addOrRemoveCollapsedSection") {
                    context("add a section") {
                        var fakeList: List!
                        let fakeSectionType: ListViewSectionType = .uncategorized
                        beforeEach {
                            fakeList = ListFactory.stubList(collapsedSections: [])
                            fakeList.addOrRemoveCollapsedSection(fakeSectionType)
                        }
                        
                        it("correctly adds") {
                            let actual = fakeList.collapsedSections?.contains(fakeSectionType)
                            
                            expect(actual).to(beTrue())
                        }
                    }
                    
                    context("remove a section") {
                        var fakeList: List!
                        let fakeSectionType: ListViewSectionType = .uncategorized
                        beforeEach {
                            fakeList = ListFactory.stubList(collapsedSections: [fakeSectionType])
                            fakeList.addOrRemoveCollapsedSection(fakeSectionType)
                        }
                        
                        it("correctly adds") {
                            let actual = fakeList.collapsedSections?.contains(fakeSectionType)
                            
                            expect(actual).to(beFalse())
                        }
                    }
                }
            }
        }
    }
}
