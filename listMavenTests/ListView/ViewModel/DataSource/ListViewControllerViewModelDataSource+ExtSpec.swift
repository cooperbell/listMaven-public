//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListViewControllerViewModelDataSourceExtSpec: QuickSpec {
//    override func spec() {
//        describe("Properties") {
//            describe("allListItems") {
//                let fakeListItem = ListItemFactory.stubListItem()
//                let fakeListItem2 = ListItemFactory.stubListItem()
//                var fakeDataSource: ListViewModelDataSourceProtocol.DataSource!
//
//                beforeEach {
//                    fakeDataSource =
//                        [
//                            ListViewGroup(
//                                sectionData: ListViewSection(
//                                    type: .uncategorized,
//                                    collapsed: false,
//                                    doneCollapsed: false),
//                                rowData: [ListViewRowFactory.stubListViewRow(
//                                    rowType: ListViewRowType.item(fakeListItem))]),
//
//                            ListViewGroup(
//                                sectionData: ListViewSection(
//                                    type: .uncategorized,
//                                    collapsed: false,
//                                    doneCollapsed: false),
//                                rowData: [ListViewRowFactory.stubListViewRow(
//                                    rowType: ListViewRowType.item(fakeListItem2))])
//                        ]
//                }
//
//                it("returns the right array") {
//                    let actual = fakeDataSource.allListItems
//                    let expected = [fakeListItem, fakeListItem2]
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        describe("Methods") {
//            describe("getListViewRow(at:)") {
//                let fakeSection = ListViewSection(type: .uncategorized, collapsed: false, doneCollapsed: false)
//                let fakeListViewRow = ListViewRowFactory.stubListViewRow()
//                var fakeDataSource: ListViewModelDataSourceProtocol.DataSource!
//
//                beforeEach {
//                    fakeDataSource = [ListViewGroup(sectionData: fakeSection, rowData: [fakeListViewRow])]
//                }
//
//                it("returns the right ListViewRow") {
//                    let actual = fakeDataSource.getListViewRow(at: IndexPath(row: 0, section: 0))
//                    let expected = fakeListViewRow
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("getListItem(at:)") {
//                let listItem = ListItemFactory.stubListItem()
//                let rowType = ListViewRowType.item(listItem)
//                let fakeListViewRow = ListViewRowFactory.stubListViewRow(rowType: rowType)
//                var fakeDataSource: ListViewModelDataSourceProtocol.DataSource!
//
//                beforeEach {
//                    let listViewSection = ListViewSection(type: .uncategorized, collapsed: false, doneCollapsed: false)
//                    let listViewGroup = ListViewGroup(
//                        sectionData: listViewSection,
//                        rowData: [fakeListViewRow])
//                    fakeDataSource = [listViewGroup]
//                }
//
//                it("returns the right list item") {
//                    let actual = fakeDataSource.getListItem(at: IndexPath(row: 0, section: 0))
//                    let expected = listItem
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("getListViewSection(fromHash:)") {
//                let fakeListViewRow = ListViewRowFactory.stubListViewRow()
//                let fakeListViewSection = ListViewSection(type: .uncategorized, collapsed: false, doneCollapsed: false)
//                var fakeDataSource: ListViewModelDataSourceProtocol.DataSource!
//
//                beforeEach {
//                    let listViewGroup = ListViewGroup(
//                        sectionData: fakeListViewSection,
//                        rowData: [fakeListViewRow])
//                    fakeDataSource = [listViewGroup]
//                }
//
//                it("returns the right listViewSection") {
//                    let actual = fakeDataSource.getListViewSection(fromHash: fakeListViewSection.hashValue)
//                    let expected = fakeListViewSection
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("sorted(by:sortOrder:)") {
//                describe("sort style") {
//                    context("aToz") {
//                        let fakeListViewRow = ListViewRowFactory.stubListViewRow()
//                        let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//                        let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
//
//                        var fakeDataSource: ListViewModelDataSourceProtocol.DataSource!
//
//                        beforeEach {
//                            fakeDataSource = [
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryB),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryA),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow])
//                            ]
//                        }
//
//                        it("sorts correctly") {
//                            let actual = fakeDataSource.sorted(by: .aToz)
//                            let expected: ListViewModelDataSourceProtocol.DataSource = [
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryA),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryB),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow])
//                            ]
//
//                            expect(actual[0].rowData) == expected[0].rowData
//                            expect(actual[1].rowData) == expected[1].rowData
//                        }
//                    }
//
//                    context("zToA") {
//                        let fakeListViewRow = ListViewRowFactory.stubListViewRow()
//                        let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//                        let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
//
//                        var fakeDataSource: ListViewModelDataSourceProtocol.DataSource!
//
//                        beforeEach {
//                            fakeDataSource = [
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryA),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryB),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow])
//                            ]
//                        }
//
//                        it("sorts correctly") {
//                            let actual = fakeDataSource.sorted(by: .zToA)
//                            let expected: ListViewModelDataSourceProtocol.DataSource = [
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryB),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryA),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow])
//                            ]
//
//                            expect(actual[0].rowData) == expected[0].rowData
//                            expect(actual[1].rowData) == expected[1].rowData
//                        }
//                    }
//
//                    context("custom") {
//                        let fakeListViewRow = ListViewRowFactory.stubListViewRow()
//                        let fakeCategoryA = CategoryFactory.stubCategory(uuid: "1", name: "A")
//                        let fakeCategoryB = CategoryFactory.stubCategory(uuid: "2", name: "B")
//                        let fakeCategoryC = CategoryFactory.stubCategory(uuid: "3", name: "C")
//                        let customSortOrder = ["B", "C", "A"]
//
//                        var fakeDataSource: ListViewModelDataSourceProtocol.DataSource!
//
//                        beforeEach {
//                            fakeDataSource = [
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryA),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryB),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryC),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow])
//                            ]
//                        }
//
//                        it("sorts correctly") {
//                            let actual = fakeDataSource.sorted(by: .custom, sortOrder: customSortOrder)
//                            let expected: ListViewModelDataSourceProtocol.DataSource = [
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryB),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryC),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryA),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow])
//                            ]
//
//                            expect(actual[0].rowData) == expected[0].rowData
//                            expect(actual[1].rowData) == expected[1].rowData
//                            expect(actual[2].rowData) == expected[2].rowData
//                        }
//                    }
//
//                    context("nil") {
//                        let fakeListViewRow = ListViewRowFactory.stubListViewRow()
//                        let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//                        let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
//
//                        var fakeDataSource: ListViewModelDataSourceProtocol.DataSource!
//
//                        beforeEach {
//                            fakeDataSource = [
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryB),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryA),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow])
//                            ]
//                        }
//
//                        it("sorts alphabetically") {
//                            let actual = fakeDataSource.sorted(by: nil)
//                            let expected: ListViewModelDataSourceProtocol.DataSource = [
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryA),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow]),
//
//                                ListViewGroup(
//                                    sectionData: ListViewSection(
//                                        type: .categorized(category: fakeCategoryB),
//                                        collapsed: false,
//                                        doneCollapsed: false),
//                                    rowData: [fakeListViewRow])
//                            ]
//
//                            expect(actual[0].rowData) == expected[0].rowData
//                            expect(actual[1].rowData) == expected[1].rowData
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
