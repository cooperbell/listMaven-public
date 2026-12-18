//import Quick
//import Nimble
//
//@testable import listMaven
//
//class AllListsViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: AllListsViewModel!
//        var fakeDelegate: FakeAllListsViewModelDelegate!
//        var fakeViewControllerDelegate: FakeAllListsViewModelViewControllerDelegate!
//        var fakeMavenUserDefaults: FakeMavenUserDefaults!
//        var fakeMavenCalendar: FakeMavenCalendar!
//
//        beforeEach {
//            fakeDelegate = FakeAllListsViewModelDelegate()
//            fakeMavenUserDefaults = FakeMavenUserDefaults()
//            fakeMavenCalendar = FakeMavenCalendar()
//            fakeViewControllerDelegate = FakeAllListsViewModelViewControllerDelegate()
//        }
//
//        describe("init") {
//
//        }
//
//        describe("Public Properties") { }
//
//        describe("Public Methods") {
//            describe("getRowType(at:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                let fakeRow: AllListsRowType = .title(AllListsTitleViewRowFactory.stub())
//                beforeEach {
//                    subject = AllListsViewModel(delegate: nil)
//                    subject.dataSource = [fakeRow]
//                }
//
//                it("returns the right row type") {
//                    let actual = subject.getRowType(at: indexPath)
//                    let expected = fakeRow
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("heightForRow(at:)") {
//                describe("row type") {
//                    let indexPath = IndexPath(row: 0, section: 0)
//                    context("title") {
//                        beforeEach {
//                            subject = AllListsViewModel(delegate: nil)
//                            subject.dataSource = [.title(AllListsTitleViewRowFactory.stub())]
//                        }
//
//                        it("returns the right value") {
//                            let actual = subject.heightForRow(at: indexPath)
//                            let expected: CGFloat = 50
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("list") {
//                        beforeEach {
//                            subject = AllListsViewModel(delegate: nil)
//                            subject.dataSource = [.list(AllListsViewRowFactory.stub())]
//                        }
//
//                        it("returns the right value") {
//                            let actual = subject.heightForRow(at: indexPath)
//                            let expected: CGFloat = 112
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//
//            describe("editTrailingSwipeActionTapped(at:)") {
//                beforeEach {
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    subject.inEditMode = false
//                    subject.editTrailingSwipeActionTapped(at: IndexPath(row: 0, section: 0))
//                }
//
//                it("set the editMode var to true") {
//                    let actual = subject.inEditMode
//
//                    expect(actual).to(beTrue())
//                }
//
//                it("calls the viewControllerDelegate's refreshView method") {
//                    let actual = fakeViewControllerDelegate.allListsViewModelRefreshViewCalled
//
//                    expect(actual).to(beTrue())
//                }
//            }
//
//            describe("removeTrailingSwipeActionTapped(at:completion:)") {
//                context("lists exist in data source") {
//                    context("list has no items") {
//                        let fakeAllListsViewRow = AllListsViewRowFactory.stub(list: ListFactory.stubList(items: []))
//                        let fakeIndexPath = IndexPath(row: 0, section: 0)
//                        var returnedValue: Bool?
//
//                        beforeEach {
//                            subject = AllListsViewModel(delegate: fakeDelegate)
//                            subject.dataSource = [.list(fakeAllListsViewRow)]
//                            fakeDelegate.removeListStubCompletion = nil
//
//                            subject.removeTrailingSwipeActionTapped(at: fakeIndexPath) { actualBool in
//                                returnedValue = actualBool
//                            }
//                        }
//
//                        it("calls the delegate's removeList method with the right list param") {
//                            let actual = fakeDelegate.removeListCapturedListParam
//                            let expected = fakeAllListsViewRow.list
//
//                            expect(actual) == expected
//                        }
//
//                        it("propagates the right boolean through the completion") {
//                            let actual = returnedValue
//
//                            expect(actual).to(beTrue())
//                        }
//                    }
//
//                    context("list has items") {
//                        context("delete confirmed") {
//                            let fakeList = ListFactory.stubList(items: ListItemFactory.stubListItemArray())
//                            let fakeAllListsViewRow = AllListsViewRowFactory.stub(list: fakeList)
//                            let fakeIndexPath = IndexPath(row: 0, section: 0)
//                            var returnedValue: Bool?
//
//                            beforeEach {
//                                subject = AllListsViewModel(delegate: fakeDelegate)
//                                subject.dataSource = [.list(fakeAllListsViewRow)]
//                                subject.viewControllerDelegate = fakeViewControllerDelegate
//                                fakeDelegate.removeListStubCompletion = nil
//                                fakeViewControllerDelegate.showVerifyDeleteAlertStubCompletion = true
//
//                                subject.removeTrailingSwipeActionTapped(at: fakeIndexPath) { actualBool in
//                                    returnedValue = actualBool
//                                }
//                            }
//
//                            it("calls the viewControllerDelegate's showVerifyDelete alert with the right title") {
//                                let actual = fakeViewControllerDelegate.showVerifyDeleteAlertCapturedTitleParam
//                                let expected = "Remove \(fakeList.name!)?"
//
//                                expect(actual) == expected
//                            }
//
//                            it("calls the viewControllerDelegate's showVerifyDelete alert with the right message") {
//                                let actual = fakeViewControllerDelegate.showVerifyDeleteAlertCapturedMessageParam
//                                let expected = "You will lose all data in this list."
//
//                                expect(actual) == expected
//                            }
//
//                            it("calls the delegate's removeList method with the right list param") {
//                                let actual = fakeDelegate.removeListCapturedListParam
//                                let expected = fakeList
//
//                                expect(actual) == expected
//                            }
//
//                            it("propagates the right boolean through the completion") {
//                                let actual = returnedValue
//
//                                expect(actual).to(beTrue())
//                            }
//                        }
//
//                        context("delete canceled") {
//                            let fakeList = ListFactory.stubList(items: ListItemFactory.stubListItemArray())
//                            let fakeAllListsViewRow = AllListsViewRowFactory.stub(list: fakeList)
//                            let fakeIndexPath = IndexPath(row: 0, section: 0)
//                            var returnedValue: Bool?
//
//                            beforeEach {
//                                subject = AllListsViewModel(delegate: fakeDelegate)
//                                subject.dataSource = [.list(fakeAllListsViewRow)]
//                                subject.viewControllerDelegate = fakeViewControllerDelegate
//                                fakeDelegate.removeListStubCompletion = nil
//                                fakeViewControllerDelegate.showVerifyDeleteAlertStubCompletion = false
//
//                                subject.removeTrailingSwipeActionTapped(at: fakeIndexPath) { actualBool in
//                                    returnedValue = actualBool
//                                }
//                            }
//
//                            it("calls the viewControllerDelegate's showVerifyDelete alert with the right title") {
//                                let actual = fakeViewControllerDelegate.showVerifyDeleteAlertCapturedTitleParam
//                                let expected = "Remove \(fakeList.name!)?"
//
//                                expect(actual) == expected
//                            }
//
//                            it("calls the viewControllerDelegate's showVerifyDelete alert with the right message") {
//                                let actual = fakeViewControllerDelegate.showVerifyDeleteAlertCapturedMessageParam
//                                let expected = "You will lose all data in this list."
//
//                                expect(actual) == expected
//                            }
//
//                            it("does not call the delegate's removeList method") {
//                                let actual = fakeDelegate.removeListCapturedListParam
//
//                                expect(actual).to(beNil())
//                            }
//
//                            it("propagates the right boolean through the completion") {
//                                let actual = returnedValue
//
//                                expect(actual).to(beFalse())
//                            }
//                        }
//                    }
//                }
//
//                context("no lists in data source") {
//                    let fakeIndexPath = IndexPath(row: 0, section: 0)
//                    var returnedValue: Bool?
//
//                    beforeEach {
//                        subject = AllListsViewModel(delegate: fakeDelegate)
//                        subject.dataSource = []
//                        fakeDelegate.removeListStubCompletion = nil
//
//                        subject.removeTrailingSwipeActionTapped(at: fakeIndexPath) { actualBool in
//                            returnedValue = actualBool
//                        }
//                    }
//
//                    it("does not call the delegate's removeList method with the right list param") {
//                        let actual = fakeDelegate.removeListCapturedListParam
//
//                        expect(actual).to(beNil())
//                    }
//
//                    it("propagates the right boolean through the completion") {
//                        let actual = returnedValue
//
//                        expect(actual).to(beFalse())
//                    }
//                }
//            }
//
//            describe("removeEditStateIfNeeded") {
//                context("inEditMode is true") {
//                    var returnedValue: Bool?
//
//                    beforeEach {
//                        subject = AllListsViewModel(delegate: fakeDelegate)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        subject.inEditMode = true
//
//                        returnedValue = subject.removeEditStateIfNeeded()
//                    }
//
//                    it("set the editMode var to false") {
//                        let actual = subject.inEditMode
//
//                        expect(actual).to(beFalse())
//                    }
//
//                    it("calls the viewControllerDelegate's refreshView method") {
//                        let actual = fakeViewControllerDelegate.allListsViewModelRefreshViewCalled
//
//                        expect(actual).to(beTrue())
//                    }
//
//                    it("returns the right boolean") {
//                        let actual = returnedValue
//
//                        expect(actual).to(beTrue())
//                    }
//                }
//
//                context("inEditMode is false") {
//                    var returnedValue: Bool?
//
//                    beforeEach {
//                        subject = AllListsViewModel(delegate: fakeDelegate)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        subject.inEditMode = false
//
//                        returnedValue = subject.removeEditStateIfNeeded()
//                    }
//
//                    it("does not change the inEditMode var") {
//                        let actual = subject.inEditMode
//
//                        expect(actual).to(beFalse())
//                    }
//
//                    it("does not call the viewControllerDelegate's refreshView method") {
//                        let actual = fakeViewControllerDelegate.allListsViewModelRefreshViewCalled
//
//                        expect(actual).to(beFalse())
//                    }
//
//                    it("returns the right boolean") {
//                        let actual = returnedValue
//
//                        expect(actual).to(beFalse())
//                    }
//                }
//            }
//
//            describe("itemCanBeMoved") {
//                describe("row type") {
//                    context("title") {
//                        let fakeIndexPath = IndexPath(row: 0, section: 0)
//
//                        beforeEach {
//                            subject = AllListsViewModel(delegate: fakeDelegate)
//                            subject.dataSource = [.title(AllListsTitleViewRowFactory.stub())]
//                        }
//
//                        it("returns false") {
//                            let actual = subject.itemCanBeMoved(indexPath: fakeIndexPath)
//                            expect(actual).to(beFalse())
//                        }
//                    }
//
//                    context("list") {
//                        context("inEditMode") {
//                            context("inEditMode is false, data source count is greater than 2") {
//                                let fakeIndexPath = IndexPath(row: 0, section: 0)
//
//                                beforeEach {
//                                    subject = AllListsViewModel(delegate: fakeDelegate)
//                                    subject.dataSource = [
//                                        .list(AllListsViewRowFactory.stub()),
//                                        .list(AllListsViewRowFactory.stub()),
//                                        .list(AllListsViewRowFactory.stub())
//                                    ]
//                                    subject.inEditMode = false
//                                }
//
//                                it("returns true") {
//                                    let actual = subject.itemCanBeMoved(indexPath: fakeIndexPath)
//                                    expect(actual).to(beTrue())
//                                }
//                            }
//
//                            context("inEditMode is false, data source count is less than 2") {
//                                let fakeIndexPath = IndexPath(row: 0, section: 0)
//
//                                beforeEach {
//                                    subject = AllListsViewModel(delegate: fakeDelegate)
//                                    subject.dataSource = [
//                                        .list(AllListsViewRowFactory.stub())
//                                    ]
//                                    subject.inEditMode = false
//                                }
//
//                                it("returns false") {
//                                    let actual = subject.itemCanBeMoved(indexPath: fakeIndexPath)
//                                    expect(actual).to(beFalse())
//                                }
//                            }
//                        }
//                    }
//                }
//
//
//                context("inEditMode is true, data source count is greater than 1") {
//                    let fakeIndexPath = IndexPath(row: 0, section: 0)
//
//                    beforeEach {
//                        subject = AllListsViewModel(delegate: fakeDelegate)
//                        subject.dataSource = [
//                            .list(AllListsViewRowFactory.stub()),
//                            .list(AllListsViewRowFactory.stub())
//                        ]
//                        subject.inEditMode = true
//                    }
//
//                    it("returns false") {
//                        let actual = subject.itemCanBeMoved(indexPath: fakeIndexPath)
//
//                        expect(actual).to(beFalse())
//                    }
//                }
//
//                context("inEditMode is false, data source count is less than 2") {
//                    let fakeIndexPath = IndexPath(row: 0, section: 0)
//
//                    beforeEach {
//                        subject = AllListsViewModel(delegate: fakeDelegate)
//                        subject.dataSource = [.list(AllListsViewRowFactory.stub())]
//                        subject.inEditMode = false
//                    }
//
//                    it("returns false") {
//                        let actual = subject.itemCanBeMoved(indexPath: fakeIndexPath)
//
//                        expect(actual).to(beFalse())
//                    }
//                }
//
//                context("inEditMode is true, data source count is less than 2") {
//                    let fakeIndexPath = IndexPath(row: 0, section: 0)
//
//                    beforeEach {
//                        subject = AllListsViewModel(delegate: fakeDelegate)
//                        subject.dataSource = [.list(AllListsViewRowFactory.stub())]
//                        subject.inEditMode = true
//                    }
//
//                    it("returns false") {
//                        let actual = subject.itemCanBeMoved(indexPath: fakeIndexPath)
//                        expect(actual).to(beFalse())
//                    }
//                }
//            }
//
//            describe("itemMoved") {
//                let fakeList1 = ListFactory.stubList()
//                let fakeList2 = ListFactory.stubList()
//                let fakeLists = [fakeList1, fakeList2]
//
//                beforeEach {
//                    fakeDelegate.getAllListsStubCompletion = fakeLists
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//
//                    subject.itemMoved(from: IndexPath(row: 1, section: 0), to: IndexPath(row: 2, section: 0))
//                }
//
//                it("calls the delegate's updateListsOrder with the right array") {
//                    let actual = fakeDelegate.updateListsOrderCapturedOrderParam
//                    let expected = [fakeList2.uuid, fakeList1.uuid]
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("getAllListsTableViewCellViewModel") {
//                // TODO: fix
////                let indexPath = IndexPath(row: 0, section: 0)
////                let fakeList = ListFactory.stubList()
////                let fakeDataSource: [AllListsCellType] = [.list(list: fakeList, editStateActive: false)]
////                var returnedViewModel: AllListsCollectionViewCellViewModelProtocol!
////                beforeEach {
////                    subject = AllListsViewModel(delegate: nil) // TODO
////                    subject.dataSource = fakeDataSource
////
////                    returnedViewModel = subject.getAllListsCollectionViewCellViewModel(at: indexPath)
////                }
////
////                it("returns the right class instance") {
////                    let actual = returnedViewModel
////                    let expected = AllListsCollectionViewCellViewModel.self
////
////                    expect(actual).to(beAnInstanceOf(expected))
////                }
//            }
//
//            // can't fake the data source for some reason. Will try again later
//
////            describe("getListViewModel") {
////                let indexPath = IndexPath(row: 0, section: 0)
////                let fakeList = ListFactory.stubList(ckRecordName: nil)
////                let fakeDataSource: [AllListsCellType] = [.list(list: fakeList, removeStateActive: false)]
////
////                beforeEach {
////                    subject = AllListsViewModel()
////                    subject.dataSource = fakeDataSource
////                }
////
////                it("does the right stuff") {
////                    waitUntil { done in
////                        subject.getListViewModel(at: indexPath) { actualViewModel in
////
////                            // it gives ListViewModel the right list
////                            expect(actualViewModel?.listNameText) == fakeList.name! // weak comparison
////
////                            // it assigns the listViewModel's delegate to the subject
////                            expect(actualViewModel?.delegate) === subject
////
////                            done()
////                        }
////                    }
////                }
////            }
//
//            describe("getLeftJustifiedTextTableViewCellViewModel") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                var returnedViewModel: LeftJustifiedTextTableViewCellViewModelProtocol!
//
//                beforeEach {
//                    subject = AllListsViewModel(delegate: nil)
//                    subject.dataSource = [.title(AllListsTitleViewRowFactory.stub())]
//                    returnedViewModel = subject.getLeftJustifiedTextTableViewCellViewModel(at: fakeIndexPath)
//                }
//
//                it("returns a view model of the right type") {
//                    let actual = returnedViewModel
//                    let expected = LeftJustifiedTextTableViewCellViewModel.self
//
//                    expect(actual).to(beAKindOf(expected))
//                }
//            }
//        }
//
//        // MARK: - AllListsTableViewCellViewModelDelegate
//
////        describe("AllListsTableViewCellViewModelDelegate") {
////            describe("allListsTableViewCellViewModel(_:removeButtonPressedWithListId:)") {
////                // most of these tests are in removeTrailingSwipeActionTapped block
////
////                context("data source empty after removal") {
////                    let fakeList = ListFactory.stubList()
////                    beforeEach {
////                        fakeDelegate.getAllListsStubCompletion = [fakeList]
////                        fakeDelegate.removeListStubCompletion = nil
////                        subject = AllListsViewModel(delegate: fakeDelegate)
////                        subject.inEditMode = true
////
////                        subject.allListsTableViewCellViewModel(
////                            FakeAllListsTableViewCellViewModel(),
////                            removeButtonPressedWithListId: fakeList.uuid)
////                    }
////
////                    it("sets inEditMode to false") {
////                        let actual = subject.inEditMode
////
////                        expect(actual).to(beFalse())
////                    }
////                }
////            }
////        }
//
//        // MARK: - ListViewModelDelegate
//        // TODO: update what methods are under test since this is very old
//        describe("ListViewModelDelegate") {
//            describe("listViewModel(_:addNewListWithName:completion:)") {
////                let fakeName = "fakeName"
////                beforeEach {
////                    subject.listViewModel(FakeListViewControllerViewModel(), addNewListWithName: fakeName, completion: <#T##(List?, Error?) -> Void#>)
////                }
//            }
//
//            describe("listViewModel(_:updateListItem:onList:completion:)") {
//                let fakeListItem = ListItemFactory.stubListItem()
//                let fakeList = ListFactory.stubList(items: [fakeListItem])
//                var returnedError: Error?
//
//                beforeEach {
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//                    fakeDelegate.updateListItemStubCompletion = nil
//
//                    subject.listViewModel(FakeListViewControllerViewModel(), updateListItem: fakeListItem, onList: fakeList) { listItem, error in
//                        returnedError = error
//                    }
//                }
//
//                it("calls the delegate's updateListItem method with the right list item param") {
//                    let actual = fakeDelegate.updateListItemCapturedListItemParam
//                    let expected = fakeListItem
//
//                    expect(actual) == expected
//                }
//
//                it("calls the delegate's updateListItem method with the right list param") {
//                    let actual = fakeDelegate.updateListItemCapturedListParam
//                    let expected = fakeList
//
//                    expect(actual) == expected
//                }
//
//                it("propagates back no error") {
//                    let actual = returnedError
//
//                    expect(actual).to(beNil())
//                }
//            }
//
//            describe("listViewModel(_:shouldRemoveList:completion:)") {
//                let fakeList = ListFactory.stubList()
//                var returnedError: Error?
//
//                beforeEach {
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//                    fakeDelegate.removeListStubCompletion = nil
//
//                    subject.listViewModel(FakeListViewControllerViewModel(), shouldRemoveList: fakeList) { error in
//                        returnedError = error
//                    }
//                }
//
//                it("calls the delegate's removeList method with the right list param") {
//                    let actual = fakeDelegate.removeListCapturedListParam
//                    let expected = fakeList
//
//                    expect(actual) == expected
//                }
//
//                it("propagates back no error") {
//                    let actual = returnedError
//
//                    expect(actual).to(beNil())
//                }
//            }
//
//            describe("listViewModel(_:shouldMoveListItem:fromListWithId:toListWithId:completion:)") {
//                let fakeListItem = ListItemFactory.stubListItem()
//                let fakeSrcList = ListFactory.stubList()
//                let fakeDestList = ListFactory.stubList()
//                var returnedError: Error?
//
//                beforeEach {
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//                    fakeDelegate.moveListItemToNewListCapturedStubCompletion = FakeError.fakeError
//
//                    subject.listViewModel(
//                        FakeListViewControllerViewModel(),
//                        shouldMoveListItem: fakeListItem,
//                        fromListWithId: fakeSrcList.uuid!,
//                        toListWithId: fakeDestList.uuid!) { actualError in
//                        returnedError = actualError
//                    }
//                }
//
//                it("calls the delegate's moveListItem method with the right list itme param") {
//                    let actual = fakeDelegate.moveListItemToNewListCapturedListItemParam
//                    let expected = fakeListItem
//
//                    expect(actual) == expected
//                }
//
//                it("calls the delegate's moveListItem method with the right source List param") {
//                    let actual = fakeDelegate.moveListItemToNewListCapturedSrcListIdParam
//                    let expected = fakeSrcList.uuid
//
//                    expect(actual) == expected
//                }
//
//                it("calls the delegate's moveListItem method with the right dest list param") {
//                    let actual = fakeDelegate.moveListItemToNewListCapturedDestListIdParam
//                    let expected = fakeDestList.uuid
//
//                    expect(actual) == expected
//                }
//
//                it("propagates back the right error") {
//                    let actual = returnedError?.toString
//                    let expected = fakeDelegate.moveListItemToNewListCapturedStubCompletion?.toString
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("listViewModelGetAllListNamesAndIds(_:)") {
//                let fakeList1 = ListFactory.stubList()
//                let fakeList2 = ListFactory.stubList()
//                var returnedValue: [(listName: String, listId: String)]?
//
//                beforeEach {
//                    fakeDelegate.getAllListsStubCompletion = [fakeList1, fakeList2]
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//
//                    returnedValue = subject.listViewModelGetAllListNamesAndIds(FakeListViewControllerViewModel())
//                }
//
//                it("returns the right data") {
//                    expect(returnedValue?.count) == 2
//                    expect(returnedValue?[0].listId) == fakeList1.uuid
//                    expect(returnedValue?[0].listName) == fakeList1.name
//                    expect(returnedValue?[1].listId) == fakeList2.uuid
//                    expect(returnedValue?[1].listName) == fakeList2.name
//                }
//            }
//
//            describe("listViewModel(_:getItemNamesForQuery:completion:)") {
//                let fakeQuery = "fakeQuery"
//                var returnedValue: [String]?
//
//                beforeEach {
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//                    fakeDelegate.getItemNamesForQueryStubCompletion = ["as", "df"]
//
//                    subject.listViewModel(FakeListViewControllerViewModel(), getItemNamesForQuery: fakeQuery) { actualValue in
//                        returnedValue = actualValue
//                    }
//                }
//
//                it("calls the delegate's getItemNamesForQuery method with the right string") {
//                    let actual = fakeDelegate.getItemNamesForQueryCapturedQueryParam
//                    let expected = fakeQuery
//
//                    expect(actual) == expected
//                }
//
//                it("propagates the right value through the completion") {
//                    let actual = returnedValue
//                    let expected = fakeDelegate.getItemNamesForQueryStubCompletion
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("listViewModelGetApplicableCategories(_:completion:)") {
//                var returnedCategories: [listMaven.Category]?
//
//                beforeEach {
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//                    fakeDelegate.getApplicableCategoriesStubCompletion = CategoryFactory.stubCategoryArray()
//
//                    subject.listViewModelGetApplicableCategories(FakeListViewControllerViewModel()) { actualCategories in
//                        returnedCategories = actualCategories
//                    }
//
//                    it("calls the delegate's getCategories method") {
//                        let actual = fakeDelegate.getApplicableCategoriesCalled
//
//                        expect(actual).to(beTrue())
//                    }
//
//                    it("propagates the right value through the completion") {
//                        let actual = returnedCategories
//                        let expected = fakeDelegate.getApplicableCategoriesStubCompletion
//
//                        expect(actual) == expected
//                    }
//                }
//            }
//
//            describe("listViewModel(_:updateList:completion:)") {
//                let fakeList = ListFactory.stubList()
//                var returnedError: Error?
//
//                beforeEach {
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//                    fakeDelegate.updateListStubCompletion = FakeError.fakeError
//
//                    subject.listViewModel(FakeListViewControllerViewModel(), updateList: fakeList) { actualError in
//                        returnedError = actualError
//                    }
//                }
//
//                it("calls the delegate's updateList method with the right list") {
//                    let actual = fakeDelegate.updateListCapturedListParam
//                    let expected = fakeList
//
//                    expect(actual) == expected
//                }
//
//                it("propagates any error through the completion") {
//                    let actual = returnedError?.toString
//                    let expected = fakeDelegate.updateListStubCompletion?.toString
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("listViewModelAddListItem(_:fromProperties:toList:completion:)") {
//                // TODO
//            }
//
//            describe("listViewModel(_:removeListItem:fromList:completion:)") {
//                let fakeListItem = ListItemFactory.stubListItem()
//                let fakeList = ListFactory.stubList()
//                var returnedError: Error?
//
//                beforeEach {
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//                    fakeDelegate.removeListItemStubCompletion = FakeError.fakeError
//
//                    subject.listViewModel(FakeListViewControllerViewModel(), removeListItem: fakeListItem, fromList: fakeList) { actualError in
//                        returnedError = actualError
//                    }
//                }
//
//                it("calls the delegate's removeListItem method with the right list item") {
//                    let actual = fakeDelegate.removeListItemCapturedListItemParam
//                    let expected = fakeListItem
//
//                    expect(actual) == expected
//                }
//
//                it("calls the delegate's removeListItem method with the right list") {
//                    let actual = fakeDelegate.removeListItemCapturedListParam
//                    let expected = fakeList
//
//                    expect(actual) == expected
//                }
//
//                it("propagates any error through the completion") {
//                    let actual = returnedError?.toString
//                    let expected = fakeDelegate.removeListItemStubCompletion?.toString
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("listViewModel(_:moveItemToNewList:fromListWithId:listId:completion:)") {
//                // TODO
//            }
//
//            describe("listViewModel(_:removeHistoryItem:completion:)") {
//                let fakeHistoryItem = "fakeHistoryItem"
//                var returnedError: Error?
//
//                beforeEach {
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//                    fakeDelegate.removeHistoryItemStubCompletion = FakeError.fakeError
//
//                    subject.listViewModelRemoveHistoryItem(FakeListViewControllerViewModel(), byName: fakeHistoryItem) { actualError in
//                        returnedError = actualError
//                    }
//                }
//
//                it("calls the delegate's removeHistoryItem method with the right item") {
//                    let actual = fakeDelegate.removeHistoryItemCapturedItemParam
//                    let expected = fakeHistoryItem
//
//                    expect(actual) == expected
//                }
//
//                it("propagates any error through the completion") {
//                    let actual = returnedError?.toString
//                    let expected = fakeDelegate.removeHistoryItemStubCompletion?.toString
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("listViewModelGetRecentItemCount(_:)") {
//                var returnedValue: Int!
//
//                beforeEach {
//                    fakeDelegate.getRecentItemCountStubReturn = 56
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//
//                    returnedValue = subject.listViewModelGetRecentItemCount(FakeListViewControllerViewModel())
//                }
//
//                it("calls the delegate's getRecentItemCount method") {
//                    let actual = fakeDelegate.getRecentItemCountCalled
//
//                    expect(actual).to(beTrue())
//                }
//
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeDelegate.getRecentItemCountStubReturn
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("listViewModelGetRecentItems(_:query:)") {
//                var fakeQuery: String!
//                var returnedValue: [RecentItemData]!
//
//                beforeEach {
//                    fakeQuery = "fakeQuery"
//                    fakeDelegate.getRecentItemsStubReturn = RecentItemDataFactory.stubArray()
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//
//                    returnedValue = subject.listViewModelGetRecentItems(FakeListViewControllerViewModel(), query: fakeQuery)
//                }
//
//                it("calls the delegate's getRecentItems method with the right query param") {
//                    let actual = fakeDelegate.getRecentItemsCapturedQueryParam
//                    let expected = fakeQuery
//
//                    expect(actual) == expected
//                }
//
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeDelegate.getRecentItemsStubReturn
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("listViewModel(_:addRecentItems:toList:)") {
//                var fakeRecentItems: [RecentItemData]!
//                var fakeList: List!
//                beforeEach {
//                    fakeRecentItems = RecentItemDataFactory.stubArray()
//                    fakeList = ListFactory.stubList()
//
//                    subject = AllListsViewModel(delegate: fakeDelegate)
//
//                    subject.listViewModel(FakeListViewControllerViewModel(), addRecentItems: fakeRecentItems, toList: fakeList)
//                }
//
//                it("calls the delegate's addRecentItems method with the right recentItems") {
//                    let actual = fakeDelegate.addRecentItemsCapturedRecentItems
//                    let expected = fakeRecentItems
//
//                    expect(actual) == expected
//                }
//
//                it("calls the delegate's addRecentItems method with the right List") {
//                    let actual = fakeDelegate.addRecentItemsCapturedToListParam
//                    let expected = fakeList
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        // MARK: - TabBarControllerViewModelAllListsViewModelDelegate
//
//        describe("TabBarControllerViewModelAllListsViewModelDelegate") {
//            describe("tabBarControllerViewModel(_:listReceived:)") {
//                let fakeList = ListFactory.stubList(uuid: "fakeUUID", name: "fakeName")
//                context("happy path") {
//                    beforeEach {
//                        fakeDelegate.getAllListsStubCompletion = [fakeList]
//                        fakeDelegate.getListsOrderStubCompletion = ([], nil)
//                        subject = AllListsViewModel(delegate: fakeDelegate)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        subject.tabBarControllerViewModel(FakeTabBarControllerViewModel(), listRecieved: fakeList.uuid!)
//                    }
//
//                    it("calls the viewControllerDelegate's scrollToListAt with the right indexPath") {
//                        let actual = fakeViewControllerDelegate?.scrollToListAtCapturedIndexPath
//                        let expected = IndexPath(row: 1, section: 0)
//
//                        expect(actual) == expected
//                    }
//
//                    it("calls the viewControllerDelegate's showInfoAlert with the right string") {
//                        let actual = fakeViewControllerDelegate?.showInfoAlertCapturedMessageParam
//                        let expected = "List '\(fakeList.name!)' imported successfully"
//
//                        expect(actual) == expected
//                    }
//                }
//
//                context("happy path, onTap closure invoked") {
//                    beforeEach {
//                        let fakeAllListsViewRow = AllListsViewRowFactory.stub(list: fakeList)
//                        subject.dataSource = [.list(fakeAllListsViewRow)]
//                        fakeViewControllerDelegate.showInfoAlertStubOnTapCompletion = true
//                        fakeDelegate.getAllListsStubCompletion = [fakeList]
//
//                        subject = AllListsViewModel(delegate: fakeDelegate)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        subject.tabBarControllerViewModel(FakeTabBarControllerViewModel(), listRecieved: fakeList.uuid!)
//                    }
//
//                    it("calls the viewControllerDelegate's navigateToListAt method with the right indexPath") {
//                        let actual = fakeViewControllerDelegate?.navigateToListAtCapturedIndexPath
//                        let expected = IndexPath(row: 1, section: 0)
//
//                        expect(actual) == expected
//                    }
//                }
//
//                context("cannot find list by id") {
//
//                }
//            }
//
//            describe("tabBarControllerViewModel(_:showErrorMsg:)") {
//                let fakeErrorMsg = "fakeErrorMsg"
//                beforeEach {
//                    subject = AllListsViewModel(delegate: nil)
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    subject.tabBarControllerViewModel(FakeTabBarControllerViewModel(), showErrorMsg: fakeErrorMsg)
//                }
//
//                it("calls the view controller delegate's showErrorAlert method with the right message") {
//                    let actual = fakeViewControllerDelegate.showErrorAlertCapturedMessageParam
//                    let expected = fakeErrorMsg
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("tabBarControllerViewModelUpdateColorScheme(_:)") {
//                beforeEach {
//                    subject = AllListsViewModel(delegate: nil)
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    subject.tabBarControllerViewModelUpdateColorScheme(FakeTabBarControllerViewModel())
//                }
//
//                it("calls the view controller delegate's updateColorScheme method") {
//                    let actual = fakeViewControllerDelegate?.updateColorSchemeCalled
//
//                    expect(actual).to(beTrue())
//                }
//            }
//
//            describe("tabBarControllerViewModelDismissAnyPresentedViews") {
//                beforeEach {
//                    subject = AllListsViewModel(delegate: nil)
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    subject.tabBarControllerViewModelDismissAnyPresentedViews(FakeTabBarControllerViewModel())
//                }
//
//                it("calls the view controller delegate's dismissAnyPresentedViews method") {
//                    let actual = fakeViewControllerDelegate?.dismissAnyPresentedViewsCalled
//
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//
//        describe("CustomUITableViewDiffableDataSourceDelegate") {
//            describe("customUITableViewDiffableDataSource(canEditRowAt:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//
//                describe("row type") {
//                    context("title") {
//                        beforeEach {
//                            subject = AllListsViewModel(delegate: nil)
//                            subject.dataSource = [.title(AllListsTitleViewRowFactory.stub())]
//                        }
//
//                        it("returns the right boolean") {
//                            let actual = subject.customUITableViewDiffableDataSource(canEditRowAt: fakeIndexPath)
//
//                            expect(actual).to(beFalse())
//                        }
//                    }
//
//                    context("list") {
//                        describe("inEditMode value") {
//                            context("false") {
//                                beforeEach {
//                                    subject = AllListsViewModel(delegate: nil)
//                                    subject.dataSource = [.list(AllListsViewRowFactory.stub())]
//                                    subject.inEditMode = false
//                                }
//
//                                it("returns the right boolean") {
//                                    let actual = subject.customUITableViewDiffableDataSource(canEditRowAt: fakeIndexPath)
//
//                                    expect(actual).to(beTrue())
//                                }
//                            }
//
//                            context("true") {
//                                beforeEach {
//                                    subject = AllListsViewModel(delegate: nil)
//                                    subject.dataSource = [.list(AllListsViewRowFactory.stub())]
//                                    subject.inEditMode = true
//                                }
//
//                                it("returns the right boolean") {
//                                    let actual = subject.customUITableViewDiffableDataSource(canEditRowAt: fakeIndexPath)
//
//                                    expect(actual).to(beFalse())
//                                }
//                            }
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeAllListsViewModelDelegate: AllListsViewModelDelegate {
//    func allListsViewModelCanUserUploadLocalData(_ allListsViewModelProtocol: AllListsViewModelProtocol) -> Bool {
//        false
//    }
//
//    func allListsViewModelUploadLocalData(_ allListsViewModelProtocol: AllListsViewModelProtocol, completion: @escaping () -> Void) { }
//
//    var getAllListsCalled = false
//    var getAllListsStubCompletion: [List]?
//
//    func allListsViewModelGetAllLists(
//        _ allListsViewModelProtocol: AllListsViewModelProtocol,
//        completion: @escaping ([List]) -> Void
//    ) {
//        getAllListsCalled = true
//        completion(getAllListsStubCompletion ?? [])
//    }
//
//    var getListsOrderCalled = false
//    var getListsOrderStubCompletion: ([String]?, Error?)?
//
//    func allListsViewModelGetListsOrder(
//        _ allListsViewModelProtocol: AllListsViewModelProtocol,
//        completion: @escaping ([String]?, Error?) -> Void
//    ) {
//        getListsOrderCalled = true
//        completion(
//            getListsOrderStubCompletion?.0,
//            getListsOrderStubCompletion?.1)
//    }
//
//    var updateListsOrderCapturedOrderParam: [String]?
//    var updateListsOrderStubCompletion: Error?
//
//    func allListsViewModel(
//        updateListsOrder order: [String],
//        completion: @escaping (Error?) -> Void
//    ) {
//        updateListsOrderCapturedOrderParam = order
//        completion(updateListsOrderStubCompletion)
//    }
//
//    var addNewListCapturedNameParam: String?
//    var addNewListStubCompletion: (List?, Error?)?
//
//    func allListsViewModelAddNewList(
//        _ allListsViewModelProtocol: AllListsViewModelProtocol,
//        withName name: String,
//        completion: @escaping (List?, Error?) -> Void
//    ) {
//        addNewListCapturedNameParam = name
//        completion(
//            addNewListStubCompletion?.0,
//            addNewListStubCompletion?.1)
//    }
//
//    var updateListCapturedListParam: List?
//    var updateListStubCompletion: Error?
//
//    func allListsViewModel(
//        updateList list: List,
//        completion: @escaping (Error?) -> Void
//    ) {
//        updateListCapturedListParam = list
//        completion(updateListStubCompletion)
//    }
//
//    var removeListCapturedListParam: List?
//    var removeListStubCompletion: Error?
//
//    func allListsViewModel(
//        removeList list: List,
//        completion: @escaping (Error?) -> Void
//    ) {
//        removeListCapturedListParam = list
//        completion(removeListStubCompletion)
//    }
//
//    var generateNewListCapturedNameParam: String?
//    var generateNewListStubReturn: List?
//
//    func allListsViewModelGenerateNewList(
//        _ allListsViewModelProtocol: AllListsViewModelProtocol,
//        withName name: String
//    ) -> List {
//        generateNewListCapturedNameParam = name
//        return generateNewListStubReturn ?? ListFactory.stubList()
//    }
//
//    var addListItemCapturedPropertiesParam: ListItem.Properties?
//    var addListItemCapturedListParam: List?
//    var addListItemStubCompletion: (ListItem?, Error?)?
//
//    func allListsViewModelAddListItem(
//        fromProperties props: ListItem.Properties,
//        toList list: List,
//        completion: @escaping (ListItem?, Error?) -> Void
//    ) {
//        addListItemCapturedPropertiesParam = props
//        addListItemCapturedListParam = list
//        completion(
//            addListItemStubCompletion?.0,
//            addListItemStubCompletion?.1)
//    }
//
//    var updateListItemCapturedListItemParam: ListItem?
//    var updateListItemCapturedListParam: List?
//    var updateListItemStubCompletion: (ListItem?, Error?)?
//
//    func allListsViewModel(
//        updateListItem listItem: ListItem,
//        onList list: List,
//        completion: @escaping (ListItem?, Error?) -> Void
//    ) {
//        updateListItemCapturedListItemParam = listItem
//        updateListItemCapturedListParam = list
//        completion(
//            updateListItemStubCompletion?.0,
//            updateListItemStubCompletion?.1)
//    }
//
//    var removeListItemCapturedListItemParam: ListItem?
//    var removeListItemCapturedListParam: List?
//    var removeListItemStubCompletion: Error?
//
//    func allListsViewModel(
//        removeListItem listItem: ListItem,
//        fromList list: List,
//        completion: @escaping (Error?) -> Void
//    ) {
//        removeListItemCapturedListItemParam = listItem
//        removeListItemCapturedListParam = list
//        completion(removeListItemStubCompletion)
//    }
//
//    var moveListItemToNewListCapturedListItemParam: ListItem?
//    var moveListItemToNewListCapturedSrcListIdParam: String?
//    var moveListItemToNewListCapturedDestListIdParam: String?
//    var moveListItemToNewListCapturedStubCompletion: Error?
//
//    func allListsViewModel(
//        moveListItemToNewList listItem: ListItem,
//        fromListWithId srcListId: String,
//        toListWithData destListId: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        moveListItemToNewListCapturedListItemParam = listItem
//        moveListItemToNewListCapturedSrcListIdParam = srcListId
//        moveListItemToNewListCapturedDestListIdParam = destListId
//        completion(moveListItemToNewListCapturedStubCompletion)
//    }
//
//    var getItemNamesForQueryCapturedQueryParam: String?
//    var getItemNamesForQueryStubCompletion: [String]?
//
//    func allListsViewModel(
//        _ viewModel: AllListsViewModel,
//        getItemNamesForQuery query: String,
//        completion: @escaping ([String]) -> Void
//    ) {
//        getItemNamesForQueryCapturedQueryParam = query
//        completion(getItemNamesForQueryStubCompletion ?? [])
//    }
//
//    var removeHistoryItemCapturedItemParam: String?
//    var removeHistoryItemStubCompletion: Error?
//
//    func allListsViewModel(
//        removeHistoryItem item: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        removeHistoryItemCapturedItemParam = item
//        completion(removeHistoryItemStubCompletion)
//    }
//
//    var getApplicableCategoriesCalled = false
//    var getApplicableCategoriesStubCompletion: [listMaven.Category]?
//
//    func allListsViewModelGetApplicableCategories(
//        completion: @escaping ([listMaven.Category]) -> Void
//    ) {
//        getApplicableCategoriesCalled = true
//        completion(getApplicableCategoriesStubCompletion ?? [])
//    }
//
//    var addCategoryCapturedNameParam: String?
//    var addCategoryStubCompletion: (listMaven.Category?, Error?)?
//
//    func allListsViewModelAddCategory(
//        _ categoryName: String,
//        completion: @escaping (listMaven.Category?, Error?) -> Void
//    ) {
//        addCategoryCapturedNameParam = categoryName
//        completion(
//            addCategoryStubCompletion?.0,
//            addCategoryStubCompletion?.1)
//    }
//
//    var getRTDBURLCalled = false
//    var getRTDBURLStubReturn: String?
//
//    func allListsViewModelGetRTDBURL(_ allListsViewModelProtocol: AllListsViewModelProtocol) -> String {
//        getRTDBURLCalled = true
//        return getRTDBURLStubReturn ?? ""
//    }
//
//    var getUserNameCalled = false
//    var getUserNameStubReturn: String?
//
//    func allListsViewModelGetUserName(
//        _ allListsViewModelProtocol: AllListsViewModelProtocol
//    ) -> String? {
//        getUserNameCalled = true
//        return getUserNameStubReturn
//    }
//
//    var getRecentItemCountCalled = false
//    var getRecentItemCountStubReturn: Int?
//
//    func allListsViewModelGetRecentItemCount(
//        _ allListsViewModelProtocol: AllListsViewModelProtocol
//    ) -> Int {
//        getRecentItemCountCalled = true
//        return getRecentItemCountStubReturn ?? 0
//    }
//
//    var getRecentItemsCapturedQueryParam: String?
//    var getRecentItemsStubReturn: [RecentItemData]?
//
//    func allListsViewModelGetRecentItems(
//        _ allListsViewModelProtocol: AllListsViewModelProtocol,
//        query: String?
//    ) -> [RecentItemData] {
//        getRecentItemsCapturedQueryParam = query
//        return getRecentItemsStubReturn ?? []
//    }
//
//    var addRecentItemsCapturedRecentItems: [RecentItemData]?
//    var addRecentItemsCapturedToListParam: List?
//
//    func allListsViewModel(
//        _ allListsViewModelProtocol: AllListsViewModelProtocol,
//        addRecentItems recentItems: [RecentItemData],
//        toList list: List
//    ) {
//        addRecentItemsCapturedRecentItems = recentItems
//        addRecentItemsCapturedToListParam = list
//    }
//}
//
//class FakeAllListsViewModelViewControllerDelegate: AllListsViewModelViewControllerDelegate {
//    func allListsViewModelPresentSettingsView(
//        _ allListsViewModel: listMaven.AllListsViewModel,
//        withViewModel viewModel: listMaven.SettingsViewModelProtocol
//    ) { }
//
//    func allListsViewModelPresentModalView(
//        _ allListsViewModel: AllListsViewModel,
//        withViewModel viewModel: BottomCardModalViewModelProtocol
//    ) { }
//
//    var allListsViewModelRefreshViewCalled = false
//
//    func allListsViewModelRefreshView(
//        _ allListsViewModel: AllListsViewModel,
//        completion: (() -> Void)?
//    ) {
//        allListsViewModelRefreshViewCalled = true
//        completion?()
//    }
//
//    var showErrorAlertCapturedMessageParam: String?
//
//    func allListsViewModelShowErrorAlert(
//        _ allListsViewModel: AllListsViewModel,
//        message: String
//    ) {
//        showErrorAlertCapturedMessageParam = message
//    }
//
//    var showInfoAlertCapturedMessageParam: String?
//    var showInfoAlertStubOnTapCompletion = false
//
//    func allListsViewModelShowInfoAlert(
//        _ allListsViewModel: AllListsViewModel,
//        message: String,
//        onTap tapped: (() -> Void)?
//    ) {
//        showInfoAlertCapturedMessageParam = message
//        if showInfoAlertStubOnTapCompletion {
//            tapped?()
//        }
//    }
//
//    var showVerifyDeleteAlertCapturedTitleParam: String?
//    var showVerifyDeleteAlertCapturedMessageParam: String?
//    var showVerifyDeleteAlertStubCompletion: Bool?
//
//    func allListsViewModelShowVerifyDeleteAlert(
//        _ allListsViewModel: AllListsViewModel,
//        title: String,
//        message: String,
//        completion: @escaping (Bool) -> Void
//    ) {
//        showVerifyDeleteAlertCapturedTitleParam = title
//        showVerifyDeleteAlertCapturedMessageParam = message
//        completion(showVerifyDeleteAlertStubCompletion ?? false)
//    }
//
//    var scrollToListAtCapturedIndexPath: IndexPath?
//
//    func allListsViewModel(
//        _ allListsViewModel: AllListsViewModelProtocol,
//        scrollToListAt indexPath: IndexPath
//    ) {
//        scrollToListAtCapturedIndexPath = indexPath
//    }
//
//    var navigateToListAtCapturedIndexPath: IndexPath?
//    var navigateToListAtCapturedNewListParam: Bool?
//
//    func allListsViewModel(
//        _ allListsViewModel: AllListsViewModelProtocol,
//        navigateToListAt indexPath: IndexPath?,
//        newList: Bool
//    ) {
//        navigateToListAtCapturedIndexPath = indexPath
//        navigateToListAtCapturedNewListParam = newList
//    }
//
//    var showWhatsNewViewCapturedViewModel: CustomTableViewModelProtocol?
//
//    func allListsViewModelShowWhatsNewView(
//        _ allListsViewModel: AllListsViewModel,
//        withViewModel viewModel: CustomTableViewModelProtocol
//    ) {
//        showWhatsNewViewCapturedViewModel = viewModel
//    }
//
//    var updateColorSchemeCalled = false
//
//    func allListsViewModelUpdateColorScheme(
//        _ allListsViewModel: AllListsViewModel
//    ) {
//        updateColorSchemeCalled = true
//    }
//
//    var dismissAnyPresentedViewsCalled = false
//
//    func allListsViewModelDismissAnyPresentedViews(
//        _ allListsViewModel: AllListsViewModel
//    ) {
//        dismissAnyPresentedViewsCalled = true
//    }
//}
