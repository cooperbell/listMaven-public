//import Quick
//import Nimble
//
//@testable import listMaven
//
//class AddFromRecentItemsViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: AddFromRecentItemsViewModel!
//        var fakeDelegate: FakeAddFromRecentItemViewModelDelegate!
//        var fakeViewControllerDelegate: FakeAddFromRecentItemsViewModelViewControllerDelegate!
//        
//        beforeEach {
//            fakeDelegate = FakeAddFromRecentItemViewModelDelegate()
//            fakeViewControllerDelegate = FakeAddFromRecentItemsViewModelViewControllerDelegate()
//        }
//        
//        describe("init") {
//            let fakeRecentItems = RecentItemDataFactory.stubArray(count: 3)
//            
//            beforeEach {
//                subject = AddFromRecentItemsViewModel(items: fakeRecentItems, delegate: fakeDelegate)
//            }
//            
//            it("sets the delegate correctly") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//            
//            it("sets up the data source correctly") {
//                let actual = subject.dataSource
//                let expected = [
//                    RecentItemRowData(itemData: fakeRecentItems[0], selected: false, maskedCorners: .top),
//                    RecentItemRowData(itemData: fakeRecentItems[1], selected: false, maskedCorners: nil),
//                    RecentItemRowData(itemData: fakeRecentItems[2], selected: false, maskedCorners: .bottom),
//                ]
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("Public properties") {
//            describe("numberOfSections") {
//                beforeEach {
//                    subject = AddFromRecentItemsViewModel(items: [])
//                }
//                
//                it("returns the right number") {
//                    let actual = subject.numberOfSections
//                    let expected = 1
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("titleText") {
//                beforeEach {
//                    subject = AddFromRecentItemsViewModel(items: [])
//                }
//                
//                it("returns the right string") {
//                    let actual = subject.titleText
//                    let expected = "Add from recent items"
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("actionButtonTitle") {
//                describe("number of items selected") {
//                    context("Less than 2") {
//                        let fakeRecentItems = RecentItemDataFactory.stubArray(count: 3)
//                        beforeEach {
//                            subject = AddFromRecentItemsViewModel(items: [])
//                            subject.dataSource = [
//                                RecentItemRowData(itemData: fakeRecentItems[0], selected: true, maskedCorners: .top),
//                                RecentItemRowData(itemData: fakeRecentItems[1], selected: false, maskedCorners: nil),
//                                RecentItemRowData(itemData: fakeRecentItems[2], selected: false, maskedCorners: .bottom),
//                            ]
//                        }
//                        
//                        it("returns the right string") {
//                            let actual = subject.actionButtonTitle
//                            let expected = "Add"
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    context("more than 1") {
//                        let fakeRecentItems = RecentItemDataFactory.stubArray(count: 3)
//                        beforeEach {
//                            subject = AddFromRecentItemsViewModel(items: [])
//                            subject.dataSource = [
//                                RecentItemRowData(itemData: fakeRecentItems[0], selected: true, maskedCorners: .top),
//                                RecentItemRowData(itemData: fakeRecentItems[1], selected: true, maskedCorners: nil),
//                                RecentItemRowData(itemData: fakeRecentItems[2], selected: true, maskedCorners: .bottom),
//                            ]
//                        }
//                        
//                        it("returns the right string") {
//                            let actual = subject.actionButtonTitle
//                            let expected = "Add (3)"
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//            
//            describe("enableActionButton") {
//                describe("number of items selected") {
//                    context("0") {
//                        let fakeRecentItems = RecentItemDataFactory.stubArray(count: 3)
//                        beforeEach {
//                            subject = AddFromRecentItemsViewModel(items: [])
//                            subject.dataSource = [
//                                RecentItemRowData(itemData: fakeRecentItems[0], selected: false, maskedCorners: .top),
//                                RecentItemRowData(itemData: fakeRecentItems[1], selected: false, maskedCorners: nil),
//                                RecentItemRowData(itemData: fakeRecentItems[2], selected: false, maskedCorners: .bottom),
//                            ]
//                        }
//                        
//                        it("returns the right boolean") {
//                            let actual = subject.enableActionButton
//                            
//                            expect(actual).to(beFalse())
//                        }
//                    }
//                    
//                    context("more than 0") {
//                        let fakeRecentItems = RecentItemDataFactory.stubArray(count: 3)
//                        beforeEach {
//                            subject = AddFromRecentItemsViewModel(items: [])
//                            subject.dataSource = [
//                                RecentItemRowData(itemData: fakeRecentItems[0], selected: true, maskedCorners: .top),
//                                RecentItemRowData(itemData: fakeRecentItems[1], selected: false, maskedCorners: nil),
//                                RecentItemRowData(itemData: fakeRecentItems[2], selected: false, maskedCorners: .bottom),
//                            ]
//                        }
//                        
//                        it("returns the right boolean") {
//                            let actual = subject.enableActionButton
//                            
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                }
//            }
//        }
//        
//        describe("Public methods") {
//            describe("numberOfRowsInSection") {
//                let fakeRecentItems = RecentItemDataFactory.stubArray(count: 3)
//                beforeEach {
//                    subject = AddFromRecentItemsViewModel(items: fakeRecentItems)
//                }
//                
//                it("returns the right number") {
//                    let actual = subject.numberOfRowsInSection(0)
//                    let expected = fakeRecentItems.count
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("heightForRow(at:)") {
//                describe("data source element's maskedCorners' property value") {
//                    context("top") {
//                        let fakeIndexPath = IndexPath(row: 0, section: 0)
//                        beforeEach {
//                            subject = AddFromRecentItemsViewModel(items: [])
//                            subject.dataSource = [
//                                RecentItemRowData(itemData: RecentItemDataFactory.stub(), selected: false, maskedCorners: .top)
//                            ]
//                        }
//                        
//                        it("returns the right value") {
//                            let actual = subject.heightForRow(at: fakeIndexPath)
//                            let expected: CGFloat = 56
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    context("bottom") {
//                        let fakeIndexPath = IndexPath(row: 0, section: 0)
//                        beforeEach {
//                            subject = AddFromRecentItemsViewModel(items: [])
//                            subject.dataSource = [
//                                RecentItemRowData(itemData: RecentItemDataFactory.stub(), selected: false, maskedCorners: .bottom)
//                            ]
//                        }
//                        
//                        it("returns the right value") {
//                            let actual = subject.heightForRow(at: fakeIndexPath)
//                            let expected: CGFloat = 56
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    context("all") {
//                        let fakeIndexPath = IndexPath(row: 0, section: 0)
//                        beforeEach {
//                            subject = AddFromRecentItemsViewModel(items: [])
//                            subject.dataSource = [
//                                RecentItemRowData(itemData: RecentItemDataFactory.stub(), selected: false, maskedCorners: .all)
//                            ]
//                        }
//                        
//                        it("returns the right value") {
//                            let actual = subject.heightForRow(at: fakeIndexPath)
//                            let expected: CGFloat = 62
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    context("nil") {
//                        let fakeIndexPath = IndexPath(row: 0, section: 0)
//                        beforeEach {
//                            subject = AddFromRecentItemsViewModel(items: [])
//                            subject.dataSource = [
//                                RecentItemRowData(itemData: RecentItemDataFactory.stub(), selected: false, maskedCorners: nil)
//                            ]
//                        }
//                        
//                        it("returns the right value") {
//                            let actual = subject.heightForRow(at: fakeIndexPath)
//                            let expected: CGFloat = 50
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//            
//            describe("rowSelected(at:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                let fakeSelected = false
//                var fakeRecentItemData: RecentItemData!
//                beforeEach {
//                    fakeRecentItemData = RecentItemDataFactory.stub()
//                    subject = AddFromRecentItemsViewModel(items: [])
//                    subject.dataSource = [
//                        RecentItemRowData(itemData: fakeRecentItemData, selected: fakeSelected, maskedCorners: nil)
//                    ]
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    
//                    subject.rowSelected(at: fakeIndexPath)
//                }
//                
//                it("updates the data source correctly") {
//                    let actual = subject.dataSource
//                    let expected = [
//                        RecentItemRowData(itemData: fakeRecentItemData, selected: !fakeSelected, maskedCorners: nil)
//                    ]
//                    
//                    expect(actual) == expected
//                }
//                
//                it("calls the view controller delegate's refreshView method") {
//                    let actual = fakeViewControllerDelegate.refreshViewCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//            
//            describe("actionButtonTapped()") {
//                beforeEach {
//                    subject = AddFromRecentItemsViewModel(items: [])
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    
//                    subject.actionButtonTapped()
//                }
//                
//                it("calls the view controller delegate's dismissView method") {
//                    let actual = fakeViewControllerDelegate.dismissSelfCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//            
//            describe("getSearchBarTableviewCellViewModel()") {
//                beforeEach {
//                    subject = AddFromRecentItemsViewModel(items: [])
//                }
//                
//                it("returns a view model of the right kind") {
//                    let actual = subject.getSearchBarTableviewCellViewModel()
//                    let expected = SearchBarTableViewHeaderViewModel.self
//                    
//                    expect(actual).to(beAKindOf(expected))
//                }
//            }
//            
//            describe("getRecentItemTableViewCellViewModel()") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                beforeEach {
//                    subject = AddFromRecentItemsViewModel(items: [])
//                    subject.dataSource = [
//                        RecentItemRowData(itemData: RecentItemDataFactory.stub(), selected: false, maskedCorners: nil)
//                    ]
//                }
//                
//                it("returns a view model of the right kind") {
//                    let actual = subject.getRecentItemTableViewCellViewModel(at: fakeIndexPath)
//                    let expected = RecentItemTableViewCellViewModel.self
//                    
//                    expect(actual).to(beAKindOf(expected))
//                }
//            }
//        }
//        
//        // MARK: - SearchBarTableViewHeaderViewModelDelegate
//        
//        describe("SearchBarTableViewHeaderViewModelDelegate") {
//            describe("searchBarTableViewHeaderViewModel(_:textfieldUpdatedText:)") {
//                
//            }
//        }
//        
//        // MARK: - RecentItemTableViewCellViewModelDelegate
//        
//        describe("RecentItemTableViewCellViewModelDelegate") {
////            describe("recentItemTableViewCellViewModelRemoveButtonTapped") {
////                var fakeRowData: RecentItemRowData!
////                beforeEach {
////                    fakeRowData = RecentItemRowData(listItem: ListItemFactory.stubListItem(), selected: false, maskedCorners: nil)
////                    subject = AddFromRecentItemsViewModel(items: [])
////                    subject.dataSource = [fakeRowData]
////                    subject.viewControllerDelegate = fakeViewControllerDelegate
////
////                    subject.recentItemTableViewCellViewModelRemoveButtonTapped(
////                        FakeRecentItemTableViewCellViewModel(),
////                        withId: fakeRowData.hashValue)
////                }
////
////                it("calls the view controller delegate's showConfirmCancelAlert method with the right title") {
////                    let actual = fakeViewControllerDelegate.showConfirmCancelAlertCapturedTitleParam
////                    let expected = "Remove \(fakeRowData.listItem.name!)?"
////
////                    expect(actual) == expected
////                }
////            }
//        }
//    }
//}
//
//class FakeAddFromRecentItemViewModelDelegate: AddFromRecentItemViewModelDelegate {
//    func addFromRecentItemsViewModelGetRecentItems(_ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol, query: String?) -> [RecentItemData] {
//        return []
//    }
//    
//    func addFromRecentItemsViewModel(_ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol, removeRecentItem itemName: String, completion: @escaping (Error?) -> Void) {
//        return
//    }
//    
//    func addFromRecentItemsViewModel(_ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol, addRecentItems: [RecentItemData]) {
//        return
//    }
//}
//
//class FakeAddFromRecentItemsViewModelViewControllerDelegate: AddFromRecentItemsViewModelViewControllerDelegate {
//    var refreshViewCalled = false
//
//    func addFromRecentItemsViewModelRefreshView(
//        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol
//    ) {
//        refreshViewCalled = true
//    }
//    
//    var dismissSelfCalled = false
//
//    func addFromRecentItemsViewModelDismissSelf(
//        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol
//    ) {
//        dismissSelfCalled = true
//    }
//    
//    var showConfirmCancelAlertCapturedTitleParam: String?
//    var showConfirmCancelAlertCapturedMessageParam: String?
//    var showConfirmCancelAlertStubCompletion: Bool?
//
//    func addFromRecentItemsViewModelShowConfirmCancelAlert(
//        _ addFromRecentItemsViewModel: AddFromRecentItemsViewModelProtocol,
//        title: String,
//        message: String?,
//        completion: @escaping (Bool) -> Void
//    ) {
//        showConfirmCancelAlertCapturedTitleParam = title
//        showConfirmCancelAlertCapturedMessageParam = message
//        completion(showConfirmCancelAlertStubCompletion ?? false)
//    }
//}
//
