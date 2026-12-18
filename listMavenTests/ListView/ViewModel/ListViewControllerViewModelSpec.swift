//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListViewControllerViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ListViewModel!
//        var fakeDataSource: FakeListViewControllerViewModelDataSource!
//        var fakeDelegate: FakeListViewModelDelegate!
//        var fakeViewControllerDelegate: FakeListViewModelViewControllerDelegate!
//        var fakeMavenUIImage: FakeMavenUIImage!
//        var fakeFakeDynamicLinkService: FakeDynamicLinkService!
//
//        beforeEach {
//            fakeDataSource = FakeListViewControllerViewModelDataSource()
//            fakeDelegate = FakeListViewModelDelegate()
//            fakeViewControllerDelegate = FakeListViewModelViewControllerDelegate()
//            fakeMavenUIImage = FakeMavenUIImage()
//            fakeFakeDynamicLinkService = FakeDynamicLinkService()
//        }
//
//        describe("Init") {
//            let fakeIsNewList = Bool.random()
//            beforeEach {
//                subject = ListViewModel(
//                    list: ListFactory.stubList(),
//                    isNewList: fakeIsNewList,
//                    dataSourceRef: fakeDataSource)
//            }
//
//            it("sets the isNewList property correctly") {
//                let actual = subject.isNewList
//                let expected = fakeIsNewList
//
//                expect(actual) == expected
//            }
//        }
//
//        // MARK: - Public properties
//
//        describe("Public properties") {
//            describe("listNameText") {
//                context("get") {
//                    let fakeList = ListFactory.stubList()
//                    beforeEach {
//                        subject = ListViewModel(
//                            list: fakeList,
//                            isNewList: false,
//                            dataSourceRef: fakeDataSource)
//                    }
//
//                    it("returns the right text") {
//                        let actual = subject.listNameText
//                        let expected = fakeList.name
//
//                        expect(actual) == expected
//                    }
//                }
//            }
//
//            describe("progressBarValue") {
//                let fakeItem1 = ListItemFactory.stubListItem(checked: true)
//                let fakeItem2 = ListItemFactory.stubListItem(checked: false)
//                let fakeItems = [fakeItem1, fakeItem2]
//                let fakeList = ListFactory.stubList(items: fakeItems)
//                beforeEach {
//                    subject = ListViewModel(
//                        list: fakeList,
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//                }
//
//                it("returns the right value") {
//                    let actual = subject.progressBarValue
//                    let expected: Float = 0.5
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("textfieldPlaceholder") {
//                let fakeList = ListFactory.stubList()
//                beforeEach {
//                    subject = ListViewModel(
//                        list: fakeList,
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//                }
//
//                it("returns the right text") {
//                    let actual = subject.textfieldPlaceholder
//                    let expected = "List Name"
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("isNewList") {
//                let fakeIsNewList = true
//                beforeEach {
//                    subject = ListViewModel(
//                        list: ListFactory.stubList(),
//                        isNewList: fakeIsNewList,
//                        dataSourceRef: fakeDataSource)
//                }
//
//                it("returns the right bool") {
//                    let actual = subject.isNewList
//                    let expected = fakeIsNewList
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        // MARK: - Public methods
//
//        describe("Public methods") {
////            describe("getDataSource()") {
////                beforeEach {
////                    fakeDataSource.addDataSourceElement(.uncategorized)
////                    subject = ListViewModel(
////                        list: ListFactory.stubList(),
////                        isNewList: false,
////                        dataSourceRef: fakeDataSource)
////                }
////
////                it("returns the right data source") {
////                    let actual = subject.getDataSource()
////                    let expected = fakeDataSource.dataSource
////
////                    expect(actual) === expected
////                }
////            }
//
//            describe("getHeightForHeaderInSection(_:)") {
//                context("uncategorized") {
//                    context("showMiscTableHeaderView() is true") {
//                        describe("collapsed") {
//                            context("false") {
//                                beforeEach {
//                                    fakeDataSource.addDataSourceElement(.uncategorized, collapsed: false)
//                                    fakeDataSource.addDataSourceElement(.categorized(category: CategoryFactory.stubCategory()))
//                                    subject = ListViewModel(
//                                        list: ListFactory.stubList(),
//                                        isNewList: false,
//                                        dataSourceRef: fakeDataSource)
//                                }
//
//                                it("returns the right value") {
//                                    let actual = subject.getHeightForHeaderInSection(0)
//                                    let expected: CGFloat = 62.5
//
//                                    expect(actual) == expected
//                                }
//                            }
//
//                            context("true") {
//                                beforeEach {
//                                    _ = fakeDataSource.addDataSourceElement(.uncategorized, collapsed: true)
//                                    _ = fakeDataSource.addDataSourceElement(.categorized(category: CategoryFactory.stubCategory()))
//                                    subject = ListViewModel(
//                                        list: ListFactory.stubList(),
//                                        isNewList: false,
//                                        dataSourceRef: fakeDataSource)
//                                }
//
//                                it("returns the right value") {
//                                    let actual = subject.getHeightForHeaderInSection(0)
//                                    let expected: CGFloat = 70
//
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//
//                    context("showMiscTableHeaderView() is false") {
//                        beforeEach {
//                            _ = fakeDataSource.addDataSourceElement(.uncategorized)
//                            subject = ListViewModel(
//                                list: ListFactory.stubList(),
//                                isNewList: false,
//                                dataSourceRef: fakeDataSource)
//                        }
//
//                        it("returns the right value") {
//                            let actual = subject.getHeightForHeaderInSection(0)
//                            let expected: CGFloat = 0
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//
//                context("categorized") {
//                    describe("collapsed") {
//                        context("false") {
//                            beforeEach {
//                                _ = fakeDataSource.addDataSourceElement(.categorized(category: CategoryFactory.stubCategory()), collapsed: false)
//                                subject = ListViewModel(
//                                    list: ListFactory.stubList(),
//                                    isNewList: false,
//                                    dataSourceRef: fakeDataSource)
//                            }
//
//                            it("returns the right value") {
//                                let actual = subject.getHeightForHeaderInSection(0)
//                                let expected: CGFloat = 62.5
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        context("true") {
//                            beforeEach {
//                                _ = fakeDataSource.addDataSourceElement(.categorized(category: CategoryFactory.stubCategory()), collapsed: true)
//                                subject = ListViewModel(
//                                    list: ListFactory.stubList(),
//                                    isNewList: false,
//                                    dataSourceRef: fakeDataSource)
//                            }
//
//                            it("returns the right value") {
//                                let actual = subject.getHeightForHeaderInSection(0)
//                                let expected: CGFloat = 70
//
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//            }
//
//            describe("getRowHeight(at:)") {
//                describe("masked corners") {
//                    let indexPath = IndexPath(row: 0, section: 0)
//                    context("top") {
//                        beforeEach {
//                            _ = fakeDataSource.addDataSourceElement(.uncategorized, maskedCorners: .top)
//                            subject = ListViewModel(
//                                list: ListFactory.stubList(),
//                                isNewList: false,
//                                dataSourceRef: fakeDataSource)
//                        }
//
//                        it("returns the right value") {
//                            let actual = subject.getRowHeight(at: indexPath)
//                            let expected: CGFloat = 62.5
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("bottom") {
//                        beforeEach {
//                            _ = fakeDataSource.addDataSourceElement(.uncategorized, maskedCorners: .bottom)
//                            subject = ListViewModel(
//                                list: ListFactory.stubList(),
//                                isNewList: false,
//                                dataSourceRef: fakeDataSource)
//                        }
//
//                        it("returns the right value") {
//                            let actual = subject.getRowHeight(at: indexPath)
//                            let expected: CGFloat = 62.5
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("all") {
//                        beforeEach {
//                            _ = fakeDataSource.addDataSourceElement(.uncategorized, maskedCorners: .all)
//                            subject = ListViewModel(
//                                list: ListFactory.stubList(),
//                                isNewList: false,
//                                dataSourceRef: fakeDataSource)
//                        }
//
//                        it("returns the right value") {
//                            let actual = subject.getRowHeight(at: indexPath)
//                            let expected: CGFloat = 70
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("nil") {
//                        beforeEach {
//                            _ = fakeDataSource.addDataSourceElement(.uncategorized, maskedCorners: nil)
//                            subject = ListViewModel(
//                                list: ListFactory.stubList(),
//                                isNewList: false,
//                                dataSourceRef: fakeDataSource)
//                        }
//
//                        it("returns the right value") {
//                            let actual = subject.getRowHeight(at: indexPath)
//                            let expected: CGFloat = 55
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//
//            describe("showHeaderForSection(_:)") {
//                context("uncategorized") {
//                    context("other categorized sections exist") {
//                        beforeEach {
//                            _ = fakeDataSource.addDataSourceElement(.uncategorized)
//                            _ = fakeDataSource.addDataSourceElement(.categorized(category: CategoryFactory.stubCategory()))
//                            subject = ListViewModel(
//                                list: ListFactory.stubList(),
//                                isNewList: false,
//                                dataSourceRef: fakeDataSource)
//                        }
//
//                        it("returns the right boolean") {
//                            let actual = subject.showHeaderForSection(0)
//
//                            expect(actual).to(beTrue())
//                        }
//                    }
//
//                    context("no other categorized sections exist") {
//                        beforeEach {
//                            _ = fakeDataSource.addDataSourceElement(.uncategorized)
//                            subject = ListViewModel(
//                                list: ListFactory.stubList(),
//                                isNewList: false,
//                                dataSourceRef: fakeDataSource)
//                        }
//
//                        it("returns the right boolean") {
//                            let actual = subject.showHeaderForSection(0)
//
//                            expect(actual).to(beFalse())
//                        }
//                    }
//                }
//
//                context("categorized") {
//                    let fakeCategory = CategoryFactory.stubCategory()
//                    beforeEach {
//                        _ = fakeDataSource.addDataSourceElement(.categorized(category: fakeCategory))
//                        subject = ListViewModel(
//                            list: ListFactory.stubList(),
//                            isNewList: false,
//                            dataSourceRef: fakeDataSource)
//                    }
//
//                    it("returns the right boolean") {
//                        let actual = subject.showHeaderForSection(0)
//
//                        expect(actual).to(beTrue())
//                    }
//                }
//            }
//
//            describe("listNameTextFieldUpdated") {
//                context("is a new list") {
//                    let fakeList = ListFactory.stubList()
//                    beforeEach {
//                        subject = ListViewModel(
//                            list: fakeList,
//                            isNewList: true,
//                            dataSourceRef: fakeDataSource)
//                    }
//                    context("name not provided") {
//                        context("delegate's addNewListWithName does not return error") {
//                            beforeEach {
//                                subject.delegate = fakeDelegate
//                                subject.viewControllerDelegate = fakeViewControllerDelegate
//                                fakeDelegate.addNewListWithNameStubCompletion = (fakeList, nil)
//
//                                subject.listNameTextFieldUpdated("")
//                            }
//                            it("sets the isNewList flag to false") {
//                                let actual = subject.isNewList
//
//                                expect(actual).to(beFalse())
//                            }
//                            it("calls the delegate's addNewListWithName with the right name") {
//                                let actual = fakeDelegate.addNewListWithNameCapturedNameParam
//
//                                expect(actual) == fakeList.name
//                            }
//                            it("does not call the viewControllerDelegate shouldDismissView method") {
//                                let actual = fakeViewControllerDelegate.listViewModelShouldDismissViewCalled
//
//                                expect(actual).to(beFalse())
//                            }
//                            it("calls the viewControllerDelegate updateListNameTextField method") {
//                                let actual = fakeViewControllerDelegate.listViewModelUpdateListNameTextFieldCalled
//
//                                expect(actual).to(beTrue())
//                            }
//                        }
//
//                        context("delegate's addNewListWithName returns error") {
//                            beforeEach {
//                                subject.delegate = fakeDelegate
//                                subject.viewControllerDelegate = fakeViewControllerDelegate
//                                fakeDelegate.addNewListWithNameStubCompletion = (nil, FakeError.fakeError)
//
//                                subject.listNameTextFieldUpdated("")
//                            }
//                            it("calls the viewControllerDelegate shouldDismissView method") {
//                                let actual = fakeViewControllerDelegate.listViewModelShouldDismissViewCalled
//
//                                expect(actual).to(beTrue())
//                            }
//                            it("does not call the viewControllerDelegate updateListNameTextField method") {
//                                let actual = fakeViewControllerDelegate.listViewModelUpdateListNameTextFieldCalled
//
//                                expect(actual).to(beFalse())
//                            }
//                        }
//                    }
//
//                    context("name provided") {
//                        let fakeName = "fakeName"
//                        beforeEach {
//                            subject.delegate = fakeDelegate
//                            subject.viewControllerDelegate = fakeViewControllerDelegate
//                            fakeDelegate.addNewListWithNameStubCompletion = (fakeList, nil)
//
//                            subject.listNameTextFieldUpdated(fakeName)
//                        }
//                        it("sets the isNewList flag to false") {
//                            let actual = subject.isNewList
//
//                            expect(actual).to(beFalse())
//                        }
//                        it("calls the delegate's addNewListWithName with the right name") {
//                            let actual = fakeDelegate.addNewListWithNameCapturedNameParam
//
//                            expect(actual) == fakeName
//                        }
//                    }
//                }
//
//                context("is not new list") {
//                    let fakeList = ListFactory.stubList()
//                    beforeEach {
//                        subject = ListViewModel(
//                            list: fakeList,
//                            isNewList: false,
//                            dataSourceRef: fakeDataSource)
//                    }
//                    context("name not provided") {
//                        beforeEach {
//                            subject.delegate = fakeDelegate
//                            subject.viewControllerDelegate = fakeViewControllerDelegate
//
//                            subject.listNameTextFieldUpdated("")
//                        }
//
//                        it("does not call the delegate's updateList method") {
//                            let actual = fakeDelegate.updateListCapturedListParam
//
//                            expect(actual).to(beNil())
//                        }
//                        it("calls the viewControllerDelegate updateListNameTextField method") {
//                            let actual = fakeViewControllerDelegate.listViewModelUpdateListNameTextFieldCalled
//
//                            expect(actual).to(beTrue())
//                        }
//                    }
//
//                    context("name provided") {
//                        context("name is the same as the existing name") {
//                            beforeEach {
//                                subject.delegate = fakeDelegate
//                                subject.viewControllerDelegate = fakeViewControllerDelegate
//
//                                subject.listNameTextFieldUpdated(subject.listNameText)
//                            }
//
//                            it("does not call the delegate's updateList method") {
//                                let actual = fakeDelegate.updateListCapturedListParam
//
//                                expect(actual).to(beNil())
//                            }
//
//                            it("calls the viewControllerDelegate updateListNameTextField method") {
//                                let actual = fakeViewControllerDelegate.listViewModelUpdateListNameTextFieldCalled
//
//                                expect(actual).to(beTrue())
//                            }
//                        }
//
//                        context("name is not the same as the existing name") {
//                            let fakeName = "fakeNewName"
//                            beforeEach {
//                                subject.delegate = fakeDelegate
//                                subject.viewControllerDelegate = fakeViewControllerDelegate
//
//                                subject.listNameTextFieldUpdated(fakeName)
//                            }
//
//                            it("calls the delegate's updateList method with the right value") {
//                                let actual = fakeDelegate.updateListCapturedListParam
//                                var expectedList = fakeList
//                                expectedList.name = fakeName
//
//                                expect(actual) == expectedList
//                            }
//                        }
//                    }
//                }
//            }
//
////            describe("removeListItem(at:completion:)") {
////                context("list item sort style not custom") {
////                    let fakeIndexPath = IndexPath(row: 0, section: 0)
////                    let fakeListItem1 = ListItemFactory.stubListItem(category: nil)
////                    let fakeListItem2 = ListItemFactory.stubListItem(category: nil)
////                    let fakeItems = [fakeListItem1, fakeListItem2]
////                    let fakeList = ListFactory.stubList(items: fakeItems)
////                    beforeEach {
////                        subject = ListViewModel(list: fakeList, isNewList: false)
////                        subject.delegate = fakeDelegate
////                    }
////
////                    it("does the right stuff") {
////                        waitUntil { done in
////                            subject.removeListItem(at: fakeIndexPath) {
////                                // it calls the delegate's removeListItem method with the right item
////                                expect(fakeDelegate.removeListItemCapturedListItemParam) == fakeListItem2
////
////                                // it calls the delegate's removeListItem method with the right list
////                                expect(fakeDelegate.removeListItemCapturedListParam) == fakeList
////
////                                done()
////                            }
////                        }
////                    }
////                }
////
////                context("list item sort style custom") {
////                    let fakeIndexPath = IndexPath(row: 0, section: 0)
////                    let fakeListItem1 = ListItemFactory.stubListItem(category: nil)
////                    let fakeListItem2 = ListItemFactory.stubListItem(category: nil)
////                    let fakeItems = [fakeListItem1, fakeListItem2]
////                    var fakeList = ListFactory.stubList(items: fakeItems)
////                    fakeList.listItemSortStyle = .custom
////                    beforeEach {
////                        subject = ListViewModel(list: fakeList, isNewList: false)
////                        subject.delegate = fakeDelegate
////                    }
////
////                    it("does the right stuff") {
////                        waitUntil { done in
////                            subject.removeListItem(at: fakeIndexPath) {
////                                // it calls the delegate's removeListItem method with the right item
////                                expect(fakeDelegate.removeListItemCapturedListItemParam) == fakeListItem2
////
////                                // it calls the delegate's removeListItem method with the right list
////                                expect(fakeDelegate.removeListItemCapturedListParam) == fakeList
////
////                                // it calls the delegate's updateList method with the right list
////                                var expectedFakeList = fakeList
////                                expectedFakeList.listItemOrder = [fakeListItem2.uuid!]
////                                expect(fakeDelegate.updateListCapturedListParam) == expectedFakeList
////
////                                done()
////                            }
////                        }
////                    }
////                }
////            }
//
//            describe("addButtonTapped") {
//                beforeEach {
//                    let fakeList = ListFactory.stubList()
//                    subject = ListViewModel(
//                        list: fakeList,
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    subject.addButtonTapped()
//                }
//
//                it("calls the viewControllerDelegate's presentItemView(_:withViewModel:) method with the right class") {
//                    let actual = fakeViewControllerDelegate.presentItemViewCapturedViewModelParam
//
//                    expect(actual).to(beAKindOf(ItemViewModel.self))
//                }
//            }
//
//            describe("removeListButtonTapped(completion:)") {
//
//            }
//
////            describe("getSendListActivityItems(completion:)") {
////                context("happy path") {
////                    var fakeList: List!
////                    beforeEach {
////                        fakeList = ListFactory.stubList()
////                        fakeFakeDynamicLinkService.getLinkForContextStubCompletion = (URLFactory.stubURL(), nil)
////
////                        subject = ListViewModel(
////                            list: fakeList,
////                            isNewList: false,
////                            dataSourceRef: fakeDataSource)
////                        subject.dynamicLinkService = fakeFakeDynamicLinkService
////                    }
////
////                    it("does the right stuff") {
////                        waitUntil { done in
////                            subject.getSendListActivityItems { actualItems, actualError in
////
////                                // it calls the DynamicLinkService's getLinkForContext method with the right context
////                                expect(fakeFakeDynamicLinkService.getLinkForContextCapturedContext) == .sendList
////
////                                // it calls the DynamicLinkService's getLinkForContext method with the right list
////                                expect(fakeFakeDynamicLinkService.getLinkForContextCapturedObject as? List) == fakeList
////
////                                // it returns the right number of items
////                                expect(actualItems?.count) == 1
////
////                                // it returns the right element in the items array
////                                expect(actualItems?[0] as? URL) == fakeFakeDynamicLinkService.getLinkForContextStubCompletion?.0
////
////                                // it returns the right error
////                                expect(actualError).to(beNil())
////
////                                done()
////                            }
////                        }
////                    }
////                }
////
////                context("DynamicLinkService's getLinkForContext returns error") {
////                    var fakeList: List!
////                    beforeEach {
////                        fakeList = ListFactory.stubList()
////                        fakeFakeDynamicLinkService.getLinkForContextStubCompletion = (nil, FakeError.fakeError)
////
////                        subject = ListViewModel(
////                            list: fakeList,
////                            isNewList: false,
////                            dataSourceRef: fakeDataSource)
////                        subject.dynamicLinkService = fakeFakeDynamicLinkService
////                    }
////
////                    it("does the right stuff") {
////                        waitUntil { done in
////                            subject.getSendListActivityItems { actualItems, actualError in
////
////                                // it calls the DynamicLinkService's getLinkForContext method with the right context
////                                expect(fakeFakeDynamicLinkService.getLinkForContextCapturedContext) == .sendList
////
////                                // it calls the DynamicLinkService's getLinkForContext method with the right list
////                                expect(fakeFakeDynamicLinkService.getLinkForContextCapturedObject as? List) == fakeList
////
////                                // it does not returns any items
////                                expect(actualItems).to(beNil())
////
////                                // it returns the right error
////                                expect(actualError?.toString) == fakeFakeDynamicLinkService.getLinkForContextStubCompletion?.1?.toString
////
////                                done()
////                            }
////                        }
////                    }
////                }
////            }
//
//            // TODO: redo
////            describe("getSendListURL") {
////                describe("network connection") {
////                    context("connected") {
////                        let fakeList = ListFactory.stubList()
////                        beforeEach {
////                            subject = ListViewModel(
////                                list: fakeList,
////                                isNewList: false,
////                                dataSourceRef: fakeDataSource)
////                            fakeSendListService.getLinkForListStubCompletion = (URL(string: "test"), FakeError.fakeError)
////                            fakeNetworkManager.stubIsNetworkConnected = true
////
////                            subject.sendListService = fakeSendListService
////                            subject.networkManager = fakeNetworkManager
////                        }
////
////                        it("does the right stuff") {
////                            waitUntil { done in
////                                subject.getSendListURL { actualURL, actualError in
////                                    // it calls the sendListLinkBuilder's createLinkForList with the right list
////                                    expect(fakeSendListService.getLinkForListCapturedListParam) == fakeList
////
////                                    // it propagates the right url through the completion
////                                    expect(actualURL) == fakeSendListService.getLinkForListStubCompletion?.0
////
////                                    // it propagates the right error through the completion
////                                    expect(actualError?.toString) == fakeSendListService.getLinkForListStubCompletion?.1?.toString
////
////                                    done()
////                                }
////                            }
////                        }
////                    }
////
////                    context("not connected") {
////                        let fakeList = ListFactory.stubList()
////                        beforeEach {
////                            subject = ListViewModel(
////                                list: fakeList,
////                                isNewList: false,
////                                dataSourceRef: fakeDataSource)
////                            fakeNetworkManager.stubIsNetworkConnected = false
////
////                            subject.sendListService = fakeSendListService
////                            subject.networkManager = fakeNetworkManager
////                        }
////
////                        it("does the right stuff") {
////                            waitUntil { done in
////                                subject.getSendListURL { actualURL, actualError in
////                                    // it does not call the sendListLinkBuilder's createLinkForList method
////                                    expect(fakeSendListService.getLinkForListCapturedListParam).to(beNil())
////
////                                    // it propagates the right url through the completion
////                                    expect(actualURL).to(beNil())
////
////                                    // it propagates the right error through the completion
////                                    expect(actualError?.toString) == ListViewModelError.networkNotConnectedError.toString
////
////                                    done()
////                                }
////                            }
////                        }
////                    }
////                }
////            }
//
//            describe("editTrailingSwipeActionTapped(at:)") {
//                beforeEach {
//                    let fakeList = ListFactory.stubList()
//                    fakeDataSource.addDataSourceElement(.uncategorized)
//                    subject = ListViewModel(
//                        list: fakeList,
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    subject.editTrailingSwipeActionTapped(at: IndexPath(row: 0, section: 0))
//                }
//
//                it("calls the viewControllerDelegate's presentItemView(_:withViewModel:) method with the right class") {
//                    let actual = fakeViewControllerDelegate.presentItemViewCapturedViewModelParam
//
//                    expect(actual).to(beAKindOf(ItemViewModel.self))
//                }
//            }
//
//            describe("getListItemViewModel(_:)") {
//
//            }
//
//            describe("getListTableViewSectionHeaderViewModel(for:)") {
//
//            }
//
//            // TODO: remove
////            describe("getAddFromRecentItemsViewModel()") {
////                var returnedViewModel: AddFromRecentItemsViewModelProtocol!
////
////                beforeEach {
////                    subject = ListViewModel(
////                        list: ListFactory.stubList(),
////                        isNewList: false,
////                        dataSourceRef: fakeDataSource)
////
////                    returnedViewModel = subject.getAddFromRecentItemsViewModel()
////                }
////
////                it("returns a view model of the right type") {
////                    let actual = returnedViewModel
////                    let expected = AddFromRecentItemsViewModel.self
////
////                    expect(actual).to(beAKindOf(expected))
////                }
////            }
//
////            describe("itemRowMoved(from:to:)") {
////                context("moved from uncategorized to categorized") {
////                    let fakeCategory = "fakecategory"
////                    var fakeListItem: ListItem!
////                    var fakeListItem2: ListItem!
////                    var fakeList: List!
////                    beforeEach {
////                        fakeListItem = ListItemFactory.stubListItem(uuid: "1", checked: false, category: nil)
////                        fakeListItem2 = ListItemFactory.stubListItem(uuid: "2", checked: false, category: fakeCategory)
////                        let fakeItems = [fakeListItem!, fakeListItem2!]
////                        fakeList = ListFactory.stubList(items: fakeItems)
////                        subject = ListViewModel(list: fakeList, isNewList: false)
////                        subject.delegate = fakeDelegate
////                        subject.viewControllerDelegate = fakeViewControllerDelegate
////
////                        subject.itemRowMoved(from: IndexPath(row: 0, section: 0), to: IndexPath(row: 0, section: 1))
////                    }
////
////                    it("sets up the data source correctly") {
////                        let actual = subject.dataSource
////                        fakeListItem.category = fakeCategory
////                        let expected =
////                            [
////                                (section: ListViewSectionType.categorized(categoryName: fakeCategory),
////                                 rowData:
////                                    [
////                                        ListViewRow(item: fakeListItem),
////                                        ListViewRow(item: fakeListItem2)
////                                    ])
////                            ]
////
////                        expect(actual.count) == expected.count
////                        expect(actual[0].rowData) == expected[0].rowData
////                    }
////
////                    it("calls the delegate's updateList func with the right list") {
////                        let actual = fakeDelegate.updateListCapturedListParam
////                        let expected = fakeList
////
////                        expect(actual) == expected
////                        expect(actual?.listItemOrder) == [fakeListItem.uuid!, fakeListItem2.uuid!]
////                        expect(actual?.listItemSortStyle) == .custom
////                    }
////
////                    it("calls the view controller delegate's refresh view func with the right animate bool") {
////                        let actual = fakeViewControllerDelegate.shouldRefreshViewCapturedAnimateParam
////
////                        expect(actual).to(beFalse())
////                    }
////                }
////
////                context("moved from uncategorized to done") {
////                    var fakeListItem: ListItem!
////                    var fakeListItem2: ListItem!
////                    var fakeList: List!
////                    beforeEach {
////                        fakeListItem = ListItemFactory.stubListItem(checked: false, category: nil)
////                        fakeListItem2 = ListItemFactory.stubListItem(checked: true, category: nil)
////                        let fakeItems = [fakeListItem!, fakeListItem2!]
////                        fakeList = ListFactory.stubList(items: fakeItems)
////                        subject = ListViewModel(list: fakeList, isNewList: false)
////                        subject.delegate = fakeDelegate
////                        subject.viewControllerDelegate = fakeViewControllerDelegate
////
////                        subject.itemRowMoved(from: IndexPath(row: 0, section: 0), to: IndexPath(row: 0, section: 1))
////                    }
////
////                    it("sets up the data source correctly") {
////                        let actual = subject.dataSource
////                        fakeListItem.checked = true
////                        let expected =
////                            [
////                                (section: ListViewSectionType.checked,
////                                 rowData:
////                                    [
////                                        ListViewRow(item: fakeListItem),
////                                        ListViewRow(item: fakeListItem2)
////                                    ])
////                            ]
////
////                        expect(actual.count) == expected.count
////                        expect(actual[0].rowData) == expected[0].rowData
////                    }
////
////                    it("calls the delegate's updateList func with the right list") {
////                        let actual = fakeDelegate.updateListCapturedListParam
////                        let expected = fakeList
////
////                        expect(actual) == expected
////                        expect(actual?.listItemOrder) == [fakeListItem.uuid!, fakeListItem2.uuid!]
////                        expect(actual?.listItemSortStyle) == .custom
////                    }
////
////                    it("calls the view controller delegate's refresh view func with the right animate bool") {
////                        let actual = fakeViewControllerDelegate.shouldRefreshViewCapturedAnimateParam
////
////                        expect(actual).to(beFalse())
////                    }
////                }
////
////                context("moved from categorized to done") {
////                    let fakeCategory = "fakecategory"
////                    var fakeListItem: ListItem!
////                    var fakeListItem2: ListItem!
////                    var fakeList: List!
////                    beforeEach {
////                        fakeListItem = ListItemFactory.stubListItem(checked: false, category: fakeCategory)
////                        fakeListItem2 = ListItemFactory.stubListItem(checked: true, category: nil)
////                        let fakeItems = [fakeListItem!, fakeListItem2!]
////                        fakeList = ListFactory.stubList(items: fakeItems)
////                        subject = ListViewModel(list: fakeList, isNewList: false)
////                        subject.delegate = fakeDelegate
////                        subject.viewControllerDelegate = fakeViewControllerDelegate
////
////                        subject.itemRowMoved(from: IndexPath(row: 0, section: 0), to: IndexPath(row: 0, section: 1))
////                    }
////
////                    it("sets up the data source correctly") {
////                        let actual = subject.dataSource
////                        fakeListItem.checked = true
////                        let expected =
////                            [
////                                (section: ListViewSectionType.checked,
////                                 rowData:
////                                    [
////                                        ListViewRow(item: fakeListItem),
////                                        ListViewRow(item: fakeListItem2)
////                                    ])
////                            ]
////
////                        expect(actual.count) == expected.count
////                        expect(actual[0].rowData) == expected[0].rowData
////                    }
////
////                    it("calls the delegate's updateList func with the right list") {
////                        let actual = fakeDelegate.updateListCapturedListParam
////                        let expected = fakeList
////
////                        expect(actual) == expected
////                        expect(actual?.listItemOrder) == [fakeListItem.uuid!, fakeListItem2.uuid!]
////                        expect(actual?.listItemSortStyle) == .custom
////                    }
////
////                    it("calls the view controller delegate's refresh view func with the right animate bool") {
////                        let actual = fakeViewControllerDelegate.shouldRefreshViewCapturedAnimateParam
////
////                        expect(actual).to(beFalse())
////                    }
////                }
////            }
//        }
//
//        // MARK: - ListTableViewSectionHeaderViewModelDelegate
//
//        describe("ListTableViewSectionHeaderViewModelDelegate") {
//            describe("listTableViewSectionHeaderViewModel(_:buttonTapped:)") {
//                context("done section") { // the only section right now that uses this delegate
//                    describe("button") {
//                        // TODO: move to action sheet specs
////                        context("right") {
////                            let fakeList = ListFactory.stubList(items: ListItemFactory.stubListItemArray())
////                            beforeEach {
////                                subject = ListViewModel(
////                                    list: fakeList,
////                                    isNewList: false,
////                                    dataSourceRef: fakeDataSource)
////                                subject.delegate = fakeDelegate
////                                subject.viewControllerDelegate = fakeViewControllerDelegate
////
////                                subject.listTableViewSectionHeaderViewModel(
////                                    FakeListTableViewSectionHeaderViewModel(),
////                                    buttonTapped: .right)
////                            }
////
////                            describe("view controller delegate's showConfirmCancelAlert method") {
////                                it("calls it with the right title param") {
////                                    let actual = fakeViewControllerDelegate.showConfirmCancelAlertCapturedTitleParam
////                                    let expected = "Remove all done items?"
////
////                                    expect(actual) == expected
////                                }
////
////                                it("calls it with the right message param") {
////                                    let actual = fakeViewControllerDelegate.showConfirmCancelAlertCapturedMessageParam
////
////                                    expect(actual).to(beNil())
////                                }
////                            }
////
////                            context("showConfirmCancelAlert method propagates back true") {
////                                beforeEach {
////                                    fakeViewControllerDelegate.showConfirmCancelAlertStubCompletion = true
////
////                                    subject.listTableViewSectionHeaderViewModel(
////                                        FakeListTableViewSectionHeaderViewModel(),
////                                        buttonTapped: .right)
////                                }
////
////                                it("calls the delegate's updateList method with the right list") {
////                                    let actual = fakeDelegate.updateListCapturedListParam
////                                    var expected = fakeList
////                                    expected.items?.removeCheckedItems()
////
////                                    expect(actual) == expected
////                                }
////                            }
////
////                            context("showConfirmCancelAlert method propagates back false") {
////                                beforeEach {
////                                    fakeViewControllerDelegate.showConfirmCancelAlertStubCompletion = false
////
////                                    subject.listTableViewSectionHeaderViewModel(
////                                        FakeListTableViewSectionHeaderViewModel(),
////                                        buttonTapped: .right)
////                                }
////
////                                it("does not call the delegate's updateList method") {
////                                    let actual = fakeDelegate.updateListCapturedListParam
////
////                                    expect(actual).to(beNil())
////                                }
////                            }
////                        }
//                    }
//                }
//            }
//
//            // TODO: replace with listViewModelShowActionSheet() specs
////            describe("listTableViewSectionHeaderViewModelOptionsButtonTapped(_:)") {
////                beforeEach {
////                    let fakeList = ListFactory.stubList()
////                    let listViewSectionType: ListViewSectionType = .categorized(category: CategoryFactory.stubCategory())
////                    let id = ListViewSection(type: listViewSectionType, collapsed: false, doneCollapsed: false).hashValue
////                    fakeDataSource.addDataSourceElement(listViewSectionType, collapsed: false)
////                    subject = ListViewModel(
////                        list: fakeList,
////                        isNewList: false,
////                        dataSourceRef: fakeDataSource)
////
////                    subject.viewControllerDelegate = fakeViewControllerDelegate
////                    subject.listTableViewSectionHeaderViewModelOptionsButtonTapped(FakeListTableViewSectionHeaderViewModel(), id: id)
////                }
////
////                it("calls the viewControllerDelegate's presentConfigureItemView(_:withViewModel:) method with the right class") {
////                    let actual = fakeViewControllerDelegate.actionSheet
////
////                    expect(actual).to(beAKindOf(ConfigureItemViewModel.self))
////                }
////            }
//
//            describe("listTableViewSectionHeaderViewModelCollapseButtonTapped(_:id:)") {
//                var fakeList: List!
//                var fakeSectionType: ListViewSectionType!
//                beforeEach {
//                    let dataSourceElement = fakeDataSource.addDataSourceElement(.uncategorized)
//                    fakeSectionType = dataSourceElement.sectionData.type
//                    fakeList = ListFactory.stubList(collapsedSections: [])
//                    subject = ListViewModel(
//                        list: fakeList,
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//                    subject.delegate = fakeDelegate
//
//                    subject.listTableViewSectionHeaderViewModelCollapseButtonTapped(
//                        FakeListTableViewSectionHeaderViewModel(),
//                        id: dataSourceElement.sectionData.hashValue)
//                }
//
//                it("calls the delegate's updateList method with the right list") {
//                    fakeList.collapsedSections = [fakeSectionType]
//                    let actual = fakeDelegate.updateListCapturedListParam
//                    let expected = fakeList
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        // MARK: - ConfigureItemViewModelDelegate
//
//        describe("ConfigureItemViewModelDelegate") {
////            describe("configureItemViewModelAddRecentItemsButtonTapped") {
////                beforeEach {
////                    subject = ListViewModel(
////                        list: ListFactory.stubList(),
////                        isNewList: false,
////                        dataSourceRef: fakeDataSource)
////                    subject.delegate = fakeDelegate
////                    subject.viewControllerDelegate = fakeViewControllerDelegate
////
////                    subject.configureItemViewModelAddRecentItemsButtonTapped(FakeConfigureItemViewModel())
////                }
////
////                it("calls") {
////                    let actual = fakeDelegate.getRecentItemCountCalled
////
////                    expect(actual).to(beTrue())
////                }
//////
//////            it("calls the viewControllerDelegate's showAddRecentItemsView method") {
//////                let actual = fakeViewControllerDelegate.showAddRecentItemsViewCalled
//////
//////                expect(actual).to(beTrue())
//////            }
////            }
//
//            describe("configureItemViewModelGetRecentItemCount(_:)") {
//                var returnedValue: Int!
//                beforeEach {
//                    fakeDelegate.getRecentItemCountStubReturn = 998
//                    subject = ListViewModel(
//                        list: ListFactory.stubList(),
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//                    subject.delegate = fakeDelegate
//
//                    returnedValue = subject.configureItemViewModelGetRecentItemCount(FakeConfigureItemViewModel())
//                }
//
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeDelegate.getRecentItemCountStubReturn
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        // MARK: - CategorySortStyleViewModelDelegate
//
//        describe("CategorySortStyleViewModelDelegate") {
//            describe("categorySortStyleViewModel(_:sortStyleUpdated:categoryOrder:)") {
//                let fakeSortStyle = List.CategorySortStyle.custom
//                let fakeCategoryOrder = ["A", "C", "B"]
//                var fakeList = ListFactory.stubList(categorySortStyle: .aToz)
//
//                beforeEach {
//                    subject = ListViewModel(
//                        list: fakeList,
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//                    subject.delegate = fakeDelegate
//
//                    subject.categorySortStyleViewModel(
//                        FakeCategorySortStyleViewModel(),
//                        sortStyleUpdated: fakeSortStyle,
//                        categoryOrder: fakeCategoryOrder)
//                }
//
//                it("calls the delgate's updateList method with the right list") {
//                    fakeList.categorySortStyle = fakeSortStyle
//                    fakeList.categoryOrder = fakeCategoryOrder
//                    let actual = fakeDelegate.updateListCapturedListParam
//                    let expected = fakeList
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        // MARK: - ItemSortStyleViewModelDelegate
//
//        describe("ItemSortStyleViewModelDelegate") {
//            describe("itemSortStyleViewModel(_:sortStyleUpdated:)") {
//                let fakeSortStyle = List.ItemSortStyle.alphabetical
//                var fakeList = ListFactory.stubList()
//                beforeEach {
//                    subject = ListViewModel(
//                        list: fakeList,
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//                    subject.delegate = fakeDelegate
//
//                    subject.itemSortStyleViewModel(
//                        FakeItemSortStyleViewModel(),
//                        sortStyleUpdated: fakeSortStyle)
//                }
//
//                it("calls the delgate's updateList method with the right list") {
//                    fakeList.listItemSortStyle = fakeSortStyle
//                    let actual = fakeDelegate.updateListCapturedListParam
//                    let expected = fakeList
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        // MARK: - AllListsViewModelListViewModelDelegate
//
//        describe("AllListsViewModelListViewModelDelegate") {
//            describe("allListsViewModelGetListId(_:)") {
//                let fakeList = ListFactory.stubList()
//                beforeEach {
//                    subject = ListViewModel(
//                        list: fakeList,
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//                }
//
//                it("returns the right string") {
//                    let actual = subject.allListsViewModelGetListId(FakeAllListsViewModel())
//                    let expected = fakeList.uuid
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("allListsViewModel(_:listUpdated:)") {
//                let fakeList = ListFactory.stubList()
//                beforeEach {
//                    subject = ListViewModel(
//                        list: ListFactory.stubList(),
//                        isNewList: false,
//                        dataSourceRef: fakeDataSource)
//
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    subject.itemSortStyleViewDelegate = nil // TODO: test this part of method (realm stuff)
//                    subject.categorySortStyleViewDelegate = nil // TODO: test this part of method (realm stuff)
//
//                    subject.allListsViewModel(FakeAllListsViewModel(), listUpdated: fakeList)
//                }
//
//                it("calls the viewControllerDelegate's shouldRefreshView param with the right animate param") {
//                    let actual = fakeViewControllerDelegate.shouldRefreshViewCapturedAnimateParam
//
//                    expect(actual).to(beTrue())
//                }
//
//                it("calls the data source reference's update method with the right list") {
//                    let actual = fakeDataSource.updateCapturedListParam
//                    let expected = fakeList
//
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeListViewModelDelegate: ListViewModelDelegate {
//    var addNewListWithNameCapturedNameParam: String?
//    var addNewListWithNameStubCompletion: (List?, Error?)?
//
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        addNewListWithName name: String,
//        completion: @escaping (List?, Error?) -> Void
//    ) {
//        addNewListWithNameCapturedNameParam = name
//        completion(
//            addNewListWithNameStubCompletion?.0,
//            addNewListWithNameStubCompletion?.1)
//    }
//
//    var getAllListNamesAndIdsCalled = false
//    var getAllListNamesAndIdsStubReturn: [(listName: String, listId: String)]?
//
//    func listViewModelGetAllListNamesAndIds(
//        _ viewModel: ListViewModelProtocol
//    ) -> [(listName: String, listId: String)]? {
//        getAllListNamesAndIdsCalled = true
//        return getAllListNamesAndIdsStubReturn
//    }
//
//    var shouldMoveListItemCapturedListItemParam: ListItem?
//    var shouldMoveListItemCaapturedSrcListIdParam: String?
//    var shouldMoveListItemCapturedDestListIdParam: String?
//    var shouldMoveListItemStubCompletion: Error?
//
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        shouldMoveListItem listItem: ListItem,
//        fromListWithId srcListId: String,
//        toListWithId destListId: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        shouldMoveListItemCapturedListItemParam = listItem
//        shouldMoveListItemCaapturedSrcListIdParam = srcListId
//        shouldMoveListItemCapturedDestListIdParam = destListId
//        completion(shouldMoveListItemStubCompletion)
//    }
//
//    var shouldRemoveListCapturedListParam: List?
//    var shouldRemoveListStubCompletion: Error?
//
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        shouldRemoveList list: List,
//        completion: @escaping (Error?) -> Void
//    ) {
//        shouldRemoveListCapturedListParam = list
//        completion(shouldRemoveListStubCompletion)
//    }
//
//    var getItemNamesForQueryCapturedQueryParam: String?
//    var getItemNamesForQueryStubCompletion: [String]?
//
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        getItemNamesForQuery query: String,
//        completion: @escaping ([String]) -> Void
//    ) {
//        getItemNamesForQueryCapturedQueryParam = query
//        completion(getItemNamesForQueryStubCompletion ?? [])
//    }
//
//    var getApplicableCategories = false
//    var getApplicableCategoriesStubCompletion: [listMaven.Category]?
//
//    func listViewModelGetApplicableCategories(
//        _ viewModel: ListViewModelProtocol,
//        completion: @escaping ([listMaven.Category]) -> Void
//    ) {
//        getApplicableCategories = true
//        completion(getApplicableCategoriesStubCompletion ?? [])
//    }
//
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        list: List,
//        listSharedFlagToggled isShared: Bool,
//        completion: @escaping (List?, Error?) -> Void
//    ) {
//        // implement later
//        return
//    }
//
//    var updateListCapturedListParam: List?
//
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        updateList list: List,
//        completion: @escaping (Error?) -> Void
//    ) {
//        updateListCapturedListParam = list
//    }
//
//    var addListItemCapturedPropsParam: (name: String, category: listMaven.Category?, notes: String?, quantity: Int?)?
//    var addListItemCapturedListParam: List?
//    var addListItemStubCompletion: (ListItem?, Error?)?
//
//    func listViewModelAddListItem(
//        _ viewModel: ListViewModelProtocol,
//        fromProperties props: (name: String, category: listMaven.Category?, notes: String?, quantity: Int?),
//        toList list: List,
//        completion: @escaping (ListItem?, Error?) -> Void
//    ) {
//        addListItemCapturedPropsParam = props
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
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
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
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        removeListItem listItem: ListItem,
//        fromList list: List,
//        completion: @escaping (Error?) -> Void
//    ) {
//        removeListItemCapturedListItemParam = listItem
//        removeListItemCapturedListParam = list
//        completion(removeListItemStubCompletion)
//    }
//
//    var moveItemToNewListCapturedListNameParam: String?
//    var moveItemToNewListCapturedSrcListIdParam: String?
//    var moveItemToNewListCaputredListItemParam: ListItem?
//    var moveItemToNewListStubCompletion: Error?
//
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        moveItemToNewList listName: String,
//        fromListWithId srcListId: String?,
//        listItem: ListItem,
//        completion: @escaping (Error?) -> Void
//    ) {
//        moveItemToNewListCapturedListNameParam = listName
//        moveItemToNewListCapturedSrcListIdParam = srcListId
//        moveItemToNewListCaputredListItemParam = listItem
//        completion(moveItemToNewListStubCompletion)
//    }
//
//    var removeHistoryItemCapturedItemParam: String?
//    var removeHistoryItemStubCompletion: Error?
//
//    func listViewModelRemoveHistoryItem(
//        _ viewModel: ListViewModelProtocol,
//        byName item: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        removeHistoryItemCapturedItemParam = item
//        completion(removeHistoryItemStubCompletion)
//    }
//
//    var getRecentItemCountCalled = false
//    var getRecentItemCountStubReturn: Int?
//
//    func listViewModelGetRecentItemCount(
//        _ viewModel: ListViewModelProtocol
//    ) -> Int {
//        getRecentItemCountCalled = true
//        return getRecentItemCountStubReturn ?? 0
//    }
//
//    var getRecentItemsCapturedQueryParam: String?
//    var getRecentItemsStubReturn: [RecentItemData]?
//
//    func listViewModelGetRecentItems(
//        _ viewModel: ListViewModelProtocol,
//        query: String?
//    ) -> [RecentItemData] {
//        getRecentItemsCapturedQueryParam = query
//        return getRecentItemsStubReturn ?? []
//    }
//
//    var addRecentItemsCapturedRecentItemData: [RecentItemData]?
//    var addRecentItemsCapturedToListParam: List?
//
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        addRecentItems: [RecentItemData],
//        toList list: List
//    ) {
//        addRecentItemsCapturedRecentItemData = addRecentItems
//        addRecentItemsCapturedToListParam = list
//    }
//}
//
//class FakeListViewModelViewControllerDelegate: ListViewModelViewControllerDelegate {
//    var shouldRefreshViewCapturedAnimateParam: Bool?
//
//    func listViewModelShouldRefreshView(
//        _ listViewControllerViewModel: ListViewModelProtocol,
//        animate: Bool
//    ) {
//        shouldRefreshViewCapturedAnimateParam = animate
//    }
//
//    var presentItemViewCapturedViewModelParam: ItemViewModelProtocol?
//
//    func listViewModelPresentItemView(
//        _ listViewControllerViewModel: ListViewModelProtocol,
//        withViewModel vm: ItemViewModelProtocol
//    ) {
//        presentItemViewCapturedViewModelParam = vm
//    }
//
//    var scrollToRowAtCapturedIndexPathParam: IndexPath?
//
//    func listViewModel(
//        _ listViewControllerViewModel: ListViewModelProtocol,
//        scrollToRowAt indexPath: IndexPath
//    ) {
//        scrollToRowAtCapturedIndexPathParam = indexPath
//    }
//
//    var showFirstCellToolTipCapturedMessageParam: String?
//
//    func listViewControllerViewModelShowFirstCellToolTip(
//        _ listViewControllerViewModel: ListViewModelProtocol,
//        withMessage message: String
//    ) {
//        showFirstCellToolTipCapturedMessageParam = message
//    }
//
//    var animateSpinnerViewCapturedBool: Bool?
//
//    func listViewControllerViewModel(
//        _ listViewControllerViewModel: ListViewModelProtocol,
//        animateSpinnerView: Bool
//    ) {
//        animateSpinnerViewCapturedBool = animateSpinnerView
//    }
//
//    var showConfirmCancelAlertCapturedTitleParam: String?
//    var showConfirmCancelAlertCapturedMessageParam: String?
//    var showConfirmCancelAlertStubCompletion: Bool?
//
//    func listViewModelShowConfirmCancelAlert(
//        _ listViewControllerViewModel: ListViewModelProtocol,
//        title: String,
//        message: String?,
//        completion: @escaping (Bool) -> Void
//    ) {
//        showConfirmCancelAlertCapturedTitleParam = title
//        showConfirmCancelAlertCapturedMessageParam = message
//        completion(showConfirmCancelAlertStubCompletion ?? false)
//    }
//
//    func listViewModelShowOkAlert(_ listViewControllerViewModel: listMaven.ListViewModelProtocol, title: String, message: String?) { }
//
//    var listViewModelUpdateListNameTextFieldCalled = false
//
//    func listViewModelUpdateListNameTextField(
//        _ listViewControllerViewModel: ListViewModelProtocol
//    ) {
//        listViewModelUpdateListNameTextFieldCalled = true
//    }
//
//    var listViewModelShouldDismissViewCalled = false
//
//    func listViewModelShouldDismissView(
//        _ listViewControllerViewModel: ListViewModelProtocol
//    ) {
//        listViewModelShouldDismissViewCalled = true
//    }
//
//    var dismissAnyPresentedViewsCalled = false
//
//    func listViewModelShouldDismissAnyPresentedViews(
//        _ listViewControllerViewModel: ListViewModelProtocol,
//        completion: (() -> Void)?
//    ) {
//        dismissAnyPresentedViewsCalled = true
//        completion?()
//    }
//
//    var showAddRecentItemsViewCapturedViewModelParam: AddFromRecentItemsViewModelProtocol?
//
//    func listViewModelShowAddRecentItemsView(
//        _ listViewControllerViewModel: ListViewModelProtocol,
//        viewModel: AddFromRecentItemsViewModelProtocol
//    ) {
//        showAddRecentItemsViewCapturedViewModelParam = viewModel
//    }
//
//    func listViewModelShowActionSheet(
//        _ listViewControllerViewModel: ListViewModelProtocol,
//        title: String?,
//        actions: [UIAlertAction]
//    ) {
//
//    }
//
//    func listViewModelPresentListDetailsView(_ listViewControllerViewModel: listMaven.ListViewModelProtocol, viewModel: listMaven.ListDetailsViewModelProtocol) { }
//
//    func listViewModelPresentCategorySortStyleView(_ listViewControllerViewModel: listMaven.ListViewModelProtocol, viewModel: listMaven.CategorySortStyleViewModelProtocol) { }
//
//    func listViewModelPresentItemSortingView(_ listViewControllerViewModel: listMaven.ListViewModelProtocol, viewModel: listMaven.ItemSortStyleViewModelProtocol) { }
//
//    func listViewModelPromptForListRename(_ listViewControllerViewModel: listMaven.ListViewModelProtocol) { }
//
//    func listViewModelToggleLoadingAnimation(_ listViewControllerViewModel: listMaven.ListViewModelProtocol, show: Bool, completion: (() -> Void)?) { }
//
//    func listViewModelPresentActivityView(_ listViewControllerViewModel: listMaven.ListViewModelProtocol, withItems: [Any]) { }
//}
