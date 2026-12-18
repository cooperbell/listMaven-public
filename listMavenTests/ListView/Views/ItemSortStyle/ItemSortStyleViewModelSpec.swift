//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ItemSortStyleViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ItemSortStyleViewModel!
//        var fakeDelegate: FakeItemSortStyleViewModelDelegate!
//        var fakeViewControllerDelegate: FakeItemSortStyleViewModelViewControllerDelegate!
//        
//        beforeEach {
//            fakeDelegate = FakeItemSortStyleViewModelDelegate()
//            fakeViewControllerDelegate = FakeItemSortStyleViewModelViewControllerDelegate()
//        }
//        
//        describe("init") {
//            let fakeListItemSortStyle = List.ItemSortStyle.dateCreated
//            beforeEach {
//                subject = ItemSortStyleViewModel(
//                    delegate: fakeDelegate,
//                    listSortStyle: fakeListItemSortStyle)
//            }
//            
//            it("assigns the given delegate to its delegate var") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//            
//            describe("data source setup") {
//                it("creates the right data source") {
//                    let actual = subject.dataSource.map { $0.itemSortStyle }
//                    let expected = List.ItemSortStyle.allCases
//                    
//                    expect(actual) == expected
//                }
//                
//                it("sets the given sort style as the selected one") {
//                    let actual = subject.dataSource.filter { $0.selected == true }[0]
//                    let expected = fakeListItemSortStyle
//                    
//                    expect(actual.itemSortStyle) == expected
//                }
//            }
//        }
//        
//        describe("public properties") {
//            describe("cell height") {
//                beforeEach {
//                    subject = ItemSortStyleViewModel(
//                        delegate: fakeDelegate,
//                        listSortStyle: .alphabetical)
//                }
//                it("returns the right value") {
//                    let actual = subject.cellHeight
//                    let expected: CGFloat = 40
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("public methods") {
//            describe("optionSelected(at:)") {
//                context("not already selected option selected") {
//                    beforeEach {
//                        subject = ItemSortStyleViewModel(
//                            delegate: fakeDelegate,
//                            listSortStyle: .dateCreated)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        
//                        subject.optionSelected(at: IndexPath(row: 0, section: 0))
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated func with the right sort style param") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedSortStyle
//                        let expected = List.ItemSortStyle.alphabetical
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    // TODO: Look at. I took out the update() call
////                    it("updates the data source correctly") {
////                        let actual = subject.dataSource
////                        let expected: [(itemSortStyle: List.ItemSortStyle, selected: Bool)] =
////                            [
////                                (itemSortStyle: .alphabetical, selected: true),
////                                (itemSortStyle: .dateCreated, selected: false),
////                                (itemSortStyle: .custom, selected: false)
////                            ]
////
////                        expect(actual.map { $0.itemSortStyle }) == expected.map { $0.itemSortStyle }
////                        expect(actual.map { $0.selected }) == expected.map { $0.selected }
////                    }
////
////                    it("calls the viewControllerDelegate's reloadTableView func") {
////                        let actual = fakeViewControllerDelegate.reloadTableViewCalled
////
////                        expect(actual).to(beTrue())
////                    }
//                }
//                
//                context("already selected option selected") {
//                    beforeEach {
//                        subject = ItemSortStyleViewModel(
//                            delegate: fakeDelegate,
//                            listSortStyle: .alphabetical)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        
//                        subject.optionSelected(at: IndexPath(row: 0, section: 0))
//                    }
//                    
//                    it("does not call the delegate's sortStyleUpdated func") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedSortStyle
//                        
//                        expect(actual).to(beNil())
//                    }
//                    
//                    it("does not update the data source") {
//                        let actual = subject.dataSource
//                        let expected: [(itemSortStyle: List.ItemSortStyle, selected: Bool)] =
//                            [
//                                (itemSortStyle: .alphabetical, selected: true),
//                                (itemSortStyle: .dateCreated, selected: false),
//                                (itemSortStyle: .custom, selected: false)
//                            ]
//                        
//                        expect(actual.map { $0.itemSortStyle }) == expected.map { $0.itemSortStyle }
//                        expect(actual.map { $0.selected }) == expected.map { $0.selected }
//                    }
//                    
//                    it("does not call the viewControllerDelegate's reloadTableView func") {
//                        let actual = fakeViewControllerDelegate.reloadTableViewCalled
//                        
//                        expect(actual).to(beFalse())
//                    }
//                }
//            }
//            
////            describe("getItemSortStyleOptionViewModel(at:)") {
////                var returnedViewModel: ItemSortStyleOptionViewModelProtocol!
////                beforeEach {
////                    subject = ItemSortStyleViewModel(
////                        delegate: fakeDelegate,
////                        listSortStyle: .alphabetical)
////
////                    returnedViewModel = subject.getItemSortStyleOptionViewModel(at: IndexPath(row: 0, section: 0))
////                }
////
////            }
//        }
//        
//        // MARK: - ListViewModelItemSortStyleViewDelegate
//        
//        describe("ListViewModelItemSortStyleViewDelegate") {
//            // TODO: test when I have a listViewModel fake
////            describe("listViewModel(_:sortStyleUpdated:)") {
////                beforeEach {
////                    subject.listViewModel(FakeListViewControllerViewModel, sortStyleUpdated: .alphabetical)
////                }
////            }
//        }
//    }
//}
//
//class FakeItemSortStyleViewModelDelegate: ItemSortStyleViewModelDelegate {
//    
//    var sortStyleUpdatedCapturedSortStyle: List.ItemSortStyle?
//    
//    func itemSortStyleViewModel(
//        _ itemSortStyleViewModel: ItemSortStyleViewModelProtocol,
//        sortStyleUpdated sortStyle: List.ItemSortStyle
//    ) {
//        sortStyleUpdatedCapturedSortStyle = sortStyle
//    }
//}
//
//class FakeItemSortStyleViewModelViewControllerDelegate: ItemSortStyleViewModelViewControllerDelegate {
//    
//    var reloadTableViewCalled = false
//    
//    func itemSortStyleViewModelReloadTableView(
//        _ itemSortStyleViewModel: ItemSortStyleViewModelProtocol
//    ) {
//        reloadTableViewCalled = true
//    }
//}
