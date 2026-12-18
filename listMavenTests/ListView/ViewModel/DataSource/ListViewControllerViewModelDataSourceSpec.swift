//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListViewControllerViewModelDataSourceSpec: QuickSpec {
//    override func spec() {
//        var subject: ListViewModelDataSource!
//        
//        describe("init") {
//            describe("data source setup") {
//                describe("different combinations of section types") {
//                    context("no categorized or checked items") {
//                        let fakeListItem = ListItemFactory.stubListItem(category: nil)
//                        let fakeListItem2 = ListItemFactory.stubListItem(category: nil)
//                        let fakeItems = [fakeListItem, fakeListItem2]
//                        let fakeList = ListFactory.stubList(items: fakeItems)
//                        
//                        var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                        beforeEach {
//                            subject = ListViewModelDataSource(list: fakeList)
//                            actualDataSource = subject.dataSource
//                        }
//                        
//                        it("has the right number of elements") {
//                            let actual = actualDataSource.count
//                            let expected = 1
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right section type") {
//                            let actual = actualDataSource[0].sectionData.type
//                            let expected = ListViewSectionType.uncategorized
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section data") {
//                            let actual = actualDataSource[0].rowData
//                            let expected = [
//                                ListViewRow(rowType: ListViewRowType.item(fakeListItem), maskedCorners: .top, showSeparator: false),
//                                ListViewRow(rowType: ListViewRowType.item(fakeListItem2), maskedCorners: .bottom, showSeparator: true)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    context("some checked, some unchecked items, no categories") {
//                        let fakeListItem1 = ListItemFactory.stubListItem(checked: true, category: nil)
//                        let fakeListItem2 = ListItemFactory.stubListItem(checked: false, category: nil)
//                        let fakeListItem3 = ListItemFactory.stubListItem(checked: true, category: nil)
//                        let fakeItems = [fakeListItem1, fakeListItem2, fakeListItem3]
//                        let fakeList = ListFactory.stubList(items: fakeItems)
//                        
//                        var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                        beforeEach {
//                            subject = ListViewModelDataSource(list: fakeList)
//                            actualDataSource = subject.dataSource
//                        }
//
//                        it("has the right number of elements") {
//                            let actual = actualDataSource.count
//                            let expected = 1
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section type") {
//                            guard actualDataSource.indices.contains(0) else {
//                                fail("actualDataSource doesn't contain expected index")
//                                return
//                            }
//                            
//                            let actual = actualDataSource[0].sectionData.type
//                            let expected = ListViewSectionType.uncategorized
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section data") {
//                            guard actualDataSource.indices.contains(0) else {
//                                fail("actualDataSource doesn't contain expected index")
//                                return
//                            }
//                            
//                            let actual = actualDataSource[0].rowData
//                            let expected = [
//                                ListViewRow(rowType: .item(fakeListItem2), maskedCorners: .top, showSeparator: false),
//                                ListViewRow(rowType: .done(DoneListViewRowData(sectionType: .uncategorized, collapsed: false, itemCount: 2)), maskedCorners: nil, showSeparator: true),
//                                ListViewRow(rowType: .item(fakeListItem1), maskedCorners: nil, showSeparator: true),
//                                ListViewRow(rowType: .item(fakeListItem3), maskedCorners: .bottom, showSeparator: true)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    context("some categorized, uncategorized items, all unchecked") {
//                        let fakeCategory = CategoryFactory.stubCategory()
//                        let fakeListItem1 = ListItemFactory.stubListItem(checked: false, category: fakeCategory)
//                        let fakeListItem2 = ListItemFactory.stubListItem(checked: false, category: fakeCategory)
//                        let fakeListItem3 = ListItemFactory.stubListItem(checked: false, category: nil)
//                        let fakeListItem4 = ListItemFactory.stubListItem(checked: false, category: nil)
//                        let fakeItems = [fakeListItem1, fakeListItem2, fakeListItem3, fakeListItem4]
//                        let fakeList = ListFactory.stubList(items: fakeItems)
//                        
//                        var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                        beforeEach {
//                            subject = ListViewModelDataSource(list: fakeList)
//                            actualDataSource = subject.dataSource
//                        }
//                        
//                        it("has the right number of elements") {
//                            let actual = actualDataSource.count
//                            let expected = 2
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section type") {
//                            let actual = actualDataSource[0].sectionData.type
//                            let expected = ListViewSectionType.uncategorized
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section data") {
//                            let actual = actualDataSource[0].rowData
//                            let expected = [
//                                ListViewRow(rowType: ListViewRowType.item(fakeListItem3), maskedCorners: nil, showSeparator: false),
//                                ListViewRow(rowType: ListViewRowType.item(fakeListItem4), maskedCorners: .bottom, showSeparator: true)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right second section type") {
//                            let actual = actualDataSource[1].sectionData.type
//                            let expected = ListViewSectionType.categorized(category: fakeCategory)
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right second section data") {
//                            let actual = actualDataSource[1].rowData
//                            let expected = [
//                                ListViewRow(rowType: ListViewRowType.item(fakeListItem1), maskedCorners: nil, showSeparator: false),
//                                ListViewRow(rowType: ListViewRowType.item(fakeListItem2), maskedCorners: .bottom, showSeparator: true)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    context("some categorized, some uncategorized, some checked and unchecked") {
//                        let fakeCategory = CategoryFactory.stubCategory()
//                        let fakeListItem1 = ListItemFactory.stubListItem(checked: false, category: fakeCategory)
//                        let fakeListItem2 = ListItemFactory.stubListItem(checked: false, category: nil)
//                        let fakeListItem3 = ListItemFactory.stubListItem(checked: true, category: nil)
//                        let fakeItems = [fakeListItem1, fakeListItem2, fakeListItem3]
//                        let fakeList = ListFactory.stubList(items: fakeItems)
//                        
//                        var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                        beforeEach {
//                            subject = ListViewModelDataSource(list: fakeList)
//                            
//                            actualDataSource = subject.dataSource
//                        }
//
//                        it("has the right number of elements") {
//                            let actual = actualDataSource.count
//                            let expected = 2
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section type") {
//                            let actual = actualDataSource[0].sectionData.type
//                            let expected = ListViewSectionType.uncategorized
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section data") {
//                            let actual = actualDataSource[0].rowData
//                            let expected = [
//                                ListViewRow(rowType: .item(fakeListItem2), maskedCorners: nil, showSeparator: false),
//                                ListViewRow(rowType: .done(DoneListViewRowData(sectionType: .uncategorized, collapsed: false, itemCount: 1)), maskedCorners: nil, showSeparator: true),
//                                ListViewRow(rowType: .item(fakeListItem3), maskedCorners: .bottom, showSeparator: true)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right second section type") {
//                            let actual = actualDataSource[1].sectionData.type
//                            let expected = ListViewSectionType.categorized(category: fakeCategory)
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right second section data") {
//                            let actual = actualDataSource[1].rowData
//                            let expected = [
//                                ListViewRow(rowType: .item(fakeListItem1), maskedCorners: .bottom, showSeparator: false)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    context("some categorized, some uncategorized, all checked") {
//                        let fakeCategory = CategoryFactory.stubCategory()
//                        let fakeListItem1 = ListItemFactory.stubListItem(checked: true, category: fakeCategory)
//                        let fakeListItem2 = ListItemFactory.stubListItem(checked: true, category: nil)
//                        let fakeListItem3 = ListItemFactory.stubListItem(checked: true, category: nil)
//                        let fakeItems = [fakeListItem1, fakeListItem2, fakeListItem3]
//                        let fakeList = ListFactory.stubList(items: fakeItems)
//                        
//                        var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                        beforeEach {
//                            subject = ListViewModelDataSource(list: fakeList)
//                            actualDataSource = subject.dataSource
//                        }
//                        
//                        it("has the right number of elements") {
//                            let actual = actualDataSource.count
//                            let expected = 2
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section type") {
//                            let actual = actualDataSource[0].sectionData.type
//                            let expected = ListViewSectionType.uncategorized
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section data") {
//                            let actual = actualDataSource[0].rowData
//                            let expected = [
//                                ListViewRow(rowType: .done(DoneListViewRowData(sectionType: .uncategorized, collapsed: false, itemCount: 2)), maskedCorners: nil, showSeparator: false),
//                                ListViewRow(rowType: .item(fakeListItem2), maskedCorners: nil, showSeparator: true),
//                                ListViewRow(rowType: .item(fakeListItem3), maskedCorners: .bottom, showSeparator: true)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right second section type") {
//                            let actual = actualDataSource[1].sectionData.type
//                            let expected = ListViewSectionType.categorized(category: fakeCategory)
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right second section data") {
//                            let actual = actualDataSource[1].rowData
//                            let expected = [
//                                ListViewRow(rowType: .done(DoneListViewRowData(sectionType: .categorized(category: fakeCategory), collapsed: false, itemCount: 1)), maskedCorners: nil, showSeparator: false),
//                                ListViewRow(rowType: .item(fakeListItem1), maskedCorners: .bottom, showSeparator: true)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    context("mulitple categories, all unchecked") {
//                        let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//                        let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
//                        let fakeListItem1 = ListItemFactory.stubListItem(checked: false, category: fakeCategoryA)
//                        let fakeListItem2 = ListItemFactory.stubListItem(checked: false, category: fakeCategoryB)
//                        let fakeItems = [fakeListItem1, fakeListItem2]
//                        let fakeList = ListFactory.stubList(items: fakeItems)
//                        
//                        var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                        beforeEach {
//                            subject = ListViewModelDataSource(list: fakeList)
//                            actualDataSource = subject.dataSource
//                        }
//                        
//                        it("has the right number of elements") {
//                            let actual = actualDataSource.count
//                            let expected = 2
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section type") {
//                            guard actualDataSource.indices.contains(0) else {
//                                fail("actualDataSource doesn't contain expected index")
//                                return
//                            }
//                            
//                            let actual = actualDataSource[0].sectionData.type
//                            let expected = ListViewSectionType.categorized(category: fakeCategoryA)
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section data") {
//                            guard actualDataSource.indices.contains(0) else {
//                                fail("actualDataSource doesn't contain expected index")
//                                return
//                            }
//                            
//                            let actual = actualDataSource[0].rowData
//                            let expected = [
//                                ListViewRow(rowType: ListViewRowType.item(fakeListItem1), maskedCorners: .bottom, showSeparator: false)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section type") {
//                            guard actualDataSource.indices.contains(1) else {
//                                fail("actualDataSource doesn't contain expected index")
//                                return
//                            }
//                            
//                            let actual = actualDataSource[1].sectionData.type
//                            let expected = ListViewSectionType.categorized(category: fakeCategoryB)
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("has the right first section data") {
//                            guard actualDataSource.indices.contains(1) else {
//                                fail("actualDataSource doesn't contain expected index")
//                                return
//                            }
//                            
//                            let actual = actualDataSource[1].rowData
//                            let expected = [
//                                ListViewRow(rowType: ListViewRowType.item(fakeListItem2), maskedCorners: .bottom, showSeparator: false)
//                             ]
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("section collapsing") {
//                    context("collapse uncategorized section") {
//                        context("categorized sections do exist") {
//                            let fakeCategory = CategoryFactory.stubCategory()
//                            let fakeListItem1 = ListItemFactory.stubListItem(checked: false, category: fakeCategory)
//                            let fakeListItem2 = ListItemFactory.stubListItem(checked: false, category: fakeCategory)
//                            let fakeListItem3 = ListItemFactory.stubListItem(checked: false, category: nil)
//                            let fakeListItem4 = ListItemFactory.stubListItem(checked: false, category: nil)
//                            let fakeItems = [fakeListItem1, fakeListItem2, fakeListItem3, fakeListItem4]
//                            let fakeList = ListFactory.stubList(items: fakeItems, collapsedSections: [.uncategorized])
//
//                            var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                            beforeEach {
//                                subject = ListViewModelDataSource(list: fakeList)
//                                actualDataSource = subject.dataSource
//                            }
//                            
//                            it("removes the items from the uncategorized section") {
//                                guard actualDataSource.indices.contains(0) else {
//                                    fail("actualDataSource doesn't contain expected index")
//                                    return
//                                }
//                                
//                                let actual = actualDataSource[0].rowData
//                                
//                                expect(actual).to(beEmpty())
//                            }
//                        }
//                    }
//                    
//                    context("collapse a category") {
//                        let fakeCategory = CategoryFactory.stubCategory()
//                        let fakeListItem1 = ListItemFactory.stubListItem(checked: false, category: fakeCategory)
//                        let fakeListItem2 = ListItemFactory.stubListItem(checked: false, category: fakeCategory)
//                        let fakeListItem3 = ListItemFactory.stubListItem(checked: false, category: nil)
//                        let fakeListItem4 = ListItemFactory.stubListItem(checked: false, category: nil)
//                        let fakeItems = [fakeListItem1, fakeListItem2, fakeListItem3, fakeListItem4]
//                        let fakeList = ListFactory.stubList(items: fakeItems, collapsedSections: [.categorized(category: fakeCategory)])
//                        
//                        var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                        beforeEach {
//                            subject = ListViewModelDataSource(list: fakeList)
//                            actualDataSource = subject.dataSource
//                        }
//                        
//                        it("removes the sectionData from the category section") {
//                            guard actualDataSource.indices.contains(1) else {
//                                fail("actualDataSource doesn't contain expected index")
//                                return
//                            }
//                            
//                            let actual = actualDataSource[1].rowData
//                            
//                            expect(actual).to(beEmpty())
//                        }
//                    }
//                    
//                    // slated for deletion
////                    context("collapse checked section") {
////                        let fakeListItem1 = ListItemFactory.stubListItem(checked: true, category: nil)
////                        let fakeListItem2 = ListItemFactory.stubListItem(checked: true, category: nil)
////                        let fakeItems = [fakeListItem1, fakeListItem2]
////                        let fakeList = ListFactory.stubList(items: fakeItems, collapsedSections: [.checked])
////
////                        var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
////                        beforeEach {
////                            subject = ListViewModelDataSource(list: fakeList)
////                            actualDataSource = subject.dataSource
////                        }
////
////                        it("removes the items from the checked section") {
////                            guard actualDataSource.indices.contains(0) else {
////                                fail("actualDataSource doesn't contain expected index")
////                                return
////                            }
////
////                            let actual = actualDataSource[0].rowData
////
////                            expect(actual).to(beEmpty())
////                        }
////                    }
//                }
//            }
//        }
//        
//        describe("Public Methods") {
//            describe("update(list:)") {
//                // these seem redundant
//                context("add item to same section") {
//                    let fakeListItem = ListItemFactory.stubListItem(category: nil)
//                    let fakeListItem2 = ListItemFactory.stubListItem(category: nil)
//                    let fakeItems = [fakeListItem, fakeListItem2]
//                    let fakeList = ListFactory.stubList(items: [fakeListItem])
//                    let fakeUpdatedList = ListFactory.stubList(items: fakeItems)
//                    
//                    var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                    beforeEach {
//                        subject = ListViewModelDataSource(list: fakeList)
//                        subject.update(list: fakeUpdatedList)
//                        
//                        actualDataSource = subject.dataSource
//                    }
//                    
//                    it("has the right number of elements") {
//                        let actual = actualDataSource.count
//                        let expected = 1
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("has the right section type") {
//                        guard actualDataSource.indices.contains(0) else {
//                            fail("actualDataSource doesn't contain expected index")
//                            return
//                        }
//                        
//                        let actual = actualDataSource[0].sectionData.type
//                        let expected = ListViewSectionType.uncategorized
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("has the right section data") {
//                        guard actualDataSource.indices.contains(0) else {
//                            fail("actualDataSource doesn't contain expected index")
//                            return
//                        }
//                        
//                        let actual = actualDataSource[0].rowData
//                        let expected = [
//                            ListViewRow(rowType: ListViewRowType.item(fakeListItem), maskedCorners: .top, showSeparator: false),
//                            ListViewRow(rowType: ListViewRowType.item(fakeListItem2), maskedCorners: .bottom, showSeparator: true)
//                         ]
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("add item as new section") {
//                    let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//                    let fakeListItem = ListItemFactory.stubListItem(category: nil)
//                    let fakeListItem2 = ListItemFactory.stubListItem(category: fakeCategoryA)
//                    let fakeItems = [fakeListItem, fakeListItem2]
//                    let fakeList = ListFactory.stubList(items: [fakeListItem])
//                    let fakeUpdatedList = ListFactory.stubList(items: fakeItems)
//                    
//                    var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                    beforeEach {
//                        subject = ListViewModelDataSource(list: fakeList)
//                        subject.update(list: fakeUpdatedList)
//                        
//                        actualDataSource = subject.dataSource
//                    }
//                    
//                    it("has the right number of elements") {
//                        let actual = actualDataSource.count
//                        let expected = 2
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("has the right first section type") {
//                        guard actualDataSource.indices.contains(0) else {
//                            fail("actualDataSource doesn't contain expected index")
//                            return
//                        }
//                        
//                        let actual = actualDataSource[0].sectionData.type
//                        let expected = ListViewSectionType.uncategorized
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("has the right first section data") {
//                        guard actualDataSource.indices.contains(0) else {
//                            fail("actualDataSource doesn't contain expected index")
//                            return
//                        }
//                        
//                        let actual = actualDataSource[0].rowData
//                        let expected = [
//                            ListViewRow(rowType: ListViewRowType.item(fakeListItem), maskedCorners: .bottom, showSeparator: false)
//                         ]
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("has the right second section type") {
//                        guard actualDataSource.indices.contains(1) else {
//                            fail("actualDataSource doesn't contain expected index")
//                            return
//                        }
//                        
//                        let actual = actualDataSource[1].sectionData.type
//                        let expected = ListViewSectionType.categorized(category: fakeCategoryA)
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("has the right second section data") {
//                        guard actualDataSource.indices.contains(1) else {
//                            fail("actualDataSource doesn't contain expected index")
//                            return
//                        }
//                        
//                        let actual = actualDataSource[1].rowData
//                        let expected = [
//                            ListViewRow(rowType: ListViewRowType.item(fakeListItem2), maskedCorners: .bottom, showSeparator: false)
//                         ]
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                // TODO: redo
////                context("add item as checked, no checked section exists already") {
////                    let fakeListItem = ListItemFactory.stubListItem(category: nil)
////                    let fakeListItem2 = ListItemFactory.stubListItem(checked: true, category: nil)
////                    let fakeItems = [fakeListItem, fakeListItem2]
////                    let fakeList = ListFactory.stubList(items: [fakeListItem])
////                    let fakeUpdatedList = ListFactory.stubList(items: fakeItems)
////
////                    var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
////                    beforeEach {
////                        subject = ListViewModelDataSource(list: fakeList)
////                        subject.update(list: fakeUpdatedList)
////
////                        actualDataSource = subject.dataSource
////                    }
////
////                    it("has the right number of elements") {
////                        let actual = actualDataSource.count
////                        let expected = 2
////
////                        expect(actual) == expected
////                    }
////
////                    it("has the right first section type") {
////                        guard actualDataSource.indices.contains(0) else {
////                            fail("actualDataSource doesn't contain expected index")
////                            return
////                        }
////
////                        let actual = actualDataSource[0].sectionData.type
////                        let expected = ListViewSectionType.uncategorized
////
////                        expect(actual) == expected
////                    }
////
////                    it("has the right first section data") {
////                        guard actualDataSource.indices.contains(0) else {
////                            fail("actualDataSource doesn't contain expected index")
////                            return
////                        }
////
////                        let actual = actualDataSource[0].rowData
////                        let expected = [
////                            ListViewRow(rowType: ListViewRowType.item(fakeListItem), maskedCorners: .all, showSeparator: false)
////                         ]
////
////                        expect(actual) == expected
////                    }
////
////                    it("has the right first section type") {
////                        guard actualDataSource.indices.contains(1) else {
////                            fail("actualDataSource doesn't contain expected index")
////                            return
////                        }
////
////                        let actual = actualDataSource[1].sectionData.type
////                        let expected = ListViewSectionType.checked
////
////                        expect(actual) == expected
////                    }
////
////                    it("has the right first section data") {
////                        guard actualDataSource.indices.contains(1) else {
////                            fail("actualDataSource doesn't contain expected index")
////                            return
////                        }
////
////                        let actual = actualDataSource[1].rowData
////                        let expected = [
////                            ListViewRow(rowType: ListViewRowType.item(fakeListItem2), maskedCorners: .bottom, showSeparator: false)
////                         ]
////
////                        expect(actual) == expected
////                    }
////                }
//            }
//            
//            describe("remove(at:)") {
//                context("remove item from uncategorized section, no other section types exist") {
//                    let fakeListItem = ListItemFactory.stubListItem(category: nil)
//                    let fakeListItem2 = ListItemFactory.stubListItem(category: nil)
//                    let fakeItems = [fakeListItem, fakeListItem2]
//                    let fakeList = ListFactory.stubList(items: fakeItems)
//                    
//                    var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
//                    beforeEach {
//                        subject = ListViewModelDataSource(list: fakeList)
//                        subject.remove(at: IndexPath(row: 1, section: 0))
//                        
//                        actualDataSource = subject.dataSource
//                    }
//                    
//                    it("has the right number of elements") {
//                        let actual = actualDataSource.count
//                        let expected = 1
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("has the right section type") {
//                        guard actualDataSource.indices.contains(0) else {
//                            fail("actualDataSource doesn't contain expected index")
//                            return
//                        }
//                        
//                        let actual = actualDataSource[0].sectionData.type
//                        let expected = ListViewSectionType.uncategorized
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("has the right section data") {
//                        guard actualDataSource.indices.contains(0) else {
//                            fail("actualDataSource doesn't contain expected index")
//                            return
//                        }
//                        
//                        let actual = actualDataSource[0].rowData
//                        let expected = [
//                            ListViewRow(rowType: ListViewRowType.item(fakeListItem), maskedCorners: .top, showSeparator: false)
//                         ]
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
////                context("remove item from categorized section, only item in that category") {
////                    let fakeCategory = CategoryFactory.stubCategory(name: "A")
////                    let fakeListItem = ListItemFactory.stubListItem(category: nil)
////                    let fakeListItem2 = ListItemFactory.stubListItem(category: fakeCategory)
////                    let fakeItems = [fakeListItem, fakeListItem2]
////                    let fakeList = ListFactory.stubList(items: fakeItems)
////                    
////                    var actualDataSource: ListViewModelDataSourceProtocol.DataSource!
////                    beforeEach {
////                        subject = ListViewModelDataSource(list: fakeList)
////                        subject.remove(at: IndexPath(row: 0, section: 1))
////                        
////                        actualDataSource = subject.dataSource
////                    }
////                    
////                    it("has the right number of elements") {
////                        let actual = subject.dataSource.count
////                        let expected = 1
////                        
////                        expect(actual) == expected
////                    }
////                    
////                    it("has the right section type") {
////                        let actual = actualDataSource[0].section
////                        let expected = ListViewSection.uncategorized
////                        
////                        expect(actual) == expected
////                    }
////                    
////                    it("has the right section data") {
////                        let actual = actualDataSource[0].rowData
////                        let expected = [
////                            ListViewRow(item: fakeListItem, maskedCorners: .all)
////                         ]
////                        
////                        expect(actual) == expected
////                    }
////                }
//                
//                context("remove item from categorized section, other items exist in that category") {
//                    
//                }
//            }
//            
//            describe("insert(_:at:)") {
//                
//            }
//        }
//    }
//}
