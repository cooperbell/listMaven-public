//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CategorySortStyleViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: CategorySortStyleViewModel!
//        var fakeDelegate: FakeCategorySortStyleViewModelDelegate!
//        var fakeViewControllerDelegate: FakeCategorySortStyleViewModelViewControllerDelegate!
//        
//        beforeEach {
//            fakeDelegate = FakeCategorySortStyleViewModelDelegate()
//            fakeViewControllerDelegate = FakeCategorySortStyleViewModelViewControllerDelegate()
//        }
//        
//        describe("init") {
//            let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//            let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
//            let fakeCategories = [fakeCategoryB, fakeCategoryA]
//            let fakeCategorySortStyle = List.CategorySortStyle.aToz
//            
//            beforeEach {
//                subject = CategorySortStyleViewModel(
//                    categories: fakeCategories,
//                    categorySortStyle: fakeCategorySortStyle,
//                    categorySortOrder: nil,
//                    delegate: fakeDelegate)
//            }
//            
//            it("assigns the given delegate to its delegate var") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//            
//            it("sorts the data source correctly") {
//                let actual = subject.dataSource
//                let expected = fakeCategories.sortedAToZ
//                
//                expect(actual) == expected
//            }
//            
//            it("sets up the segmentedControlDataSource correctly") {
//                let actual = subject.segmentedControlDataSource
//                let expected = List.CategorySortStyle.allCases
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("Public properties") {
//            describe("selectedSegmentedIndex") {
//                context("categorySortStyle aToz") {
//                    let fakeCategorySortStyle = List.CategorySortStyle.aToz
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: [],
//                            categorySortStyle: fakeCategorySortStyle,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                    }
//                    
//                    it("returns the right index") {
//                        let actual = subject.selectedSegmentedIndex
//                        let expected = List.CategorySortStyle.allCases.firstIndex(of: fakeCategorySortStyle)
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("categorySortStyle zToa") {
//                    let fakeCategorySortStyle = List.CategorySortStyle.zToA
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: [],
//                            categorySortStyle: fakeCategorySortStyle,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                    }
//                    
//                    it("returns the right index") {
//                        let actual = subject.selectedSegmentedIndex
//                        let expected = List.CategorySortStyle.allCases.firstIndex(of: fakeCategorySortStyle)
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("categorySortStyle custom") {
//                    let fakeCategorySortStyle = List.CategorySortStyle.custom
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: [],
//                            categorySortStyle: fakeCategorySortStyle,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                    }
//                    
//                    it("returns the right index") {
//                        let actual = subject.selectedSegmentedIndex
//                        let expected = List.CategorySortStyle.allCases.firstIndex(of: fakeCategorySortStyle)
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("categorySortStyle not set") {
//                    var returnedIndex: Int!
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: [],
//                            categorySortStyle: nil,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                        
//                        returnedIndex = subject.selectedSegmentedIndex
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right sort style") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedSortStyleParam
//                        let expected = List.CategorySortStyle.aToz
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right categoryOrder") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedCategoryOrderParam
//                        
//                        expect(actual).to(beNil())
//                    }
//                    
//                    it("returns the right index") {
//                        let actual = returnedIndex
//                        let expected = 0
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//            
//            describe("rowHeight") {
//                beforeEach {
//                    subject = CategorySortStyleViewModel(
//                        categories: [],
//                        categorySortStyle: nil,
//                        categorySortOrder: nil,
//                        delegate: fakeDelegate)
//                }
//                
//                it("returns the right value") {
//                    let actual = subject.rowHeight
//                    let expected: CGFloat = 44
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("Public methods") {
//            describe("getCategoryName(at:)") {
//                let fakeCategories = CategoryFactory.stubCategoryArray()
//                
//                beforeEach {
//                    subject = CategorySortStyleViewModel(
//                        categories: fakeCategories,
//                        categorySortStyle: .aToz,
//                        categorySortOrder: nil,
//                        delegate: fakeDelegate)
//                }
//                
//                it("returns the right category name") {
//                    let actual = subject.getCategoryName(at: IndexPath(row: 0, section: 0))
//                    let expected = fakeCategories.sortedAToZ[0].name
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("getTitleForSegment(at:)") {
//                context("aToZ") {
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: [],
//                            categorySortStyle: .aToz,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                    }
//                    
//                    it("returns the right text") {
//                        let actual = subject.getTitleForSegment(at: 0)
//                        let expected = List.CategorySortStyle.aToz.toString
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("zToA") {
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: [],
//                            categorySortStyle: .aToz,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                    }
//                    
//                    it("returns the right text") {
//                        let actual = subject.getTitleForSegment(at: 1)
//                        let expected = List.CategorySortStyle.zToA.toString
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("custom") {
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: [],
//                            categorySortStyle: .aToz,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                    }
//                    
//                    it("returns the right text") {
//                        let actual = subject.getTitleForSegment(at: 2)
//                        let expected = List.CategorySortStyle.custom.toString
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//            
//            describe("segmentedControlValueChanged(_:)") {
//                context("aToZ") {
//                    let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//                    let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
//                    let fakeCategories = [fakeCategoryB, fakeCategoryA]
//                    let fakeCategory = List.CategorySortStyle.aToz
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: fakeCategories,
//                            categorySortStyle: fakeCategory,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                        
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        let index = List.CategorySortStyle.allCases.firstIndex(of: fakeCategory)!
//                        subject.segmentedControlValueChanged(index)
//                    }
//                    
//                    it("sorts the data source correctly") {
//                        let actual = subject.dataSource
//                        let expected = fakeCategories.sortedAToZ
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the view controller delegate's updateTableView func") {
//                        let actual = fakeViewControllerDelegate.updateTableViewCalled
//                        
//                        expect(actual).to(beTrue())
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right sortStyle") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedSortStyleParam
//                        let expected = fakeCategory
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with no categoryOrder") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedCategoryOrderParam
//                        
//                        expect(actual).to(beNil())
//                    }
//                }
//                
//                context("ZtoA") {
//                    let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//                    let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
//                    let fakeCategories = [fakeCategoryA, fakeCategoryB]
//                    let fakeSortStyle = List.CategorySortStyle.zToA
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: fakeCategories,
//                            categorySortStyle: fakeSortStyle,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                        
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        let index = List.CategorySortStyle.allCases.firstIndex(of: fakeSortStyle)!
//                        subject.segmentedControlValueChanged(index)
//                    }
//                    
//                    it("sorts the data source correctly") {
//                        let actual = subject.dataSource
//                        let expected = fakeCategories.sortedZToA
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the view controller delegate's updateTableView func") {
//                        let actual = fakeViewControllerDelegate.updateTableViewCalled
//                        
//                        expect(actual).to(beTrue())
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right sortStyle") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedSortStyleParam
//                        let expected = fakeSortStyle
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with no categoryOrder") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedCategoryOrderParam
//                        
//                        expect(actual).to(beNil())
//                    }
//                }
//                
//                context("custom") {
//                    let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//                    let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
//                    let fakeCategories = [fakeCategoryA, fakeCategoryB]
//                    let fakeSortOrder = ["B", "A"]
//                    let fakeCategory = List.CategorySortStyle.custom
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: fakeCategories,
//                            categorySortStyle: fakeCategory,
//                            categorySortOrder: fakeSortOrder,
//                            delegate: fakeDelegate)
//                        
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        let index = List.CategorySortStyle.allCases.firstIndex(of: fakeCategory)!
//                        subject.segmentedControlValueChanged(index)
//                    }
//                    
//                    it("sorts the data source correctly") {
//                        let actual = subject.dataSource
//                        let expected = fakeCategories.customSort(fakeSortOrder)
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the view controller delegate's updateTableView func") {
//                        let actual = fakeViewControllerDelegate.updateTableViewCalled
//                        
//                        expect(actual).to(beTrue())
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right sortStyle") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedSortStyleParam
//                        let expected = fakeCategory
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right categoryOrder") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedCategoryOrderParam
//                        let expected = fakeSortOrder
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//            
//            describe("itemRowMoved(from:to:)") {
//                context("sort style not already custom") {
//                    let fakeCategory1 = CategoryFactory.stubCategory(name: "A")
//                    let fakeCategory2 = CategoryFactory.stubCategory(name: "B")
//                    let fakeCategories = [fakeCategory1, fakeCategory2]
//                    let fakeCategorySortStyle = List.CategorySortStyle.aToz
//                    
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: fakeCategories,
//                            categorySortStyle: fakeCategorySortStyle,
//                            categorySortOrder: nil,
//                            delegate: fakeDelegate)
//                        
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        
//                        subject.itemRowMoved(
//                            from: IndexPath(row: 0, section: 0),
//                            to: IndexPath(row: 1, section: 0))
//                    }
//                    
//                    it("calls the view controller delegate's updateSegmentedControlIndex with the right index value") {
//                        let actual = fakeViewControllerDelegate.updateSegmentedControlIndexCapturedIndexParam
//                        let expected = List.CategorySortStyle.allCases.firstIndex(of: .custom)
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right sortStyle") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedSortStyleParam
//                        let expected = List.CategorySortStyle.custom
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right categoryOrder") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedCategoryOrderParam
//                        let expected = [fakeCategory2.name, fakeCategory1.name]
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("sort style already custom") {
//                    let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
//                    let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
//                    let fakeCategories = [fakeCategoryB, fakeCategoryA]
//                    let fakeSortOrder = ["B", "A"]
//                    let fakeCategorySortStyle = List.CategorySortStyle.custom
//                    
//                    beforeEach {
//                        subject = CategorySortStyleViewModel(
//                            categories: fakeCategories,
//                            categorySortStyle: fakeCategorySortStyle,
//                            categorySortOrder: fakeSortOrder,
//                            delegate: fakeDelegate)
//                        
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        
//                        subject.itemRowMoved(
//                            from: IndexPath(row: 0, section: 0),
//                            to: IndexPath(row: 1, section: 0))
//                    }
//                    
//                    it("does not call the view controller delegate's updateSegmentedControlIndex with the right index value") {
//                        let actual = fakeViewControllerDelegate.updateSegmentedControlIndexCapturedIndexParam
//                        
//                        expect(actual).to(beNil())
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right sortStyle") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedSortStyleParam
//                        let expected = List.CategorySortStyle.custom
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("calls the delegate's sortStyleUpdated with the right categoryOrder") {
//                        let actual = fakeDelegate.sortStyleUpdatedCapturedCategoryOrderParam
//                        let expected = ["A", "B"]
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeCategorySortStyleViewModelDelegate: CategorySortStyleViewModelDelegate {
//    
//    var sortStyleUpdatedCapturedSortStyleParam: List.CategorySortStyle?
//    var sortStyleUpdatedCapturedCategoryOrderParam: [String]?
//    
//    func categorySortStyleViewModel(
//        _ categorySortStyleViewModel: CategorySortStyleViewModelProtocol,
//        sortStyleUpdated sortStyle: List.CategorySortStyle,
//        categoryOrder: [String]?
//    ) {
//        sortStyleUpdatedCapturedSortStyleParam = sortStyle
//        sortStyleUpdatedCapturedCategoryOrderParam = categoryOrder
//    }
//}
//
//class FakeCategorySortStyleViewModelViewControllerDelegate: CategorySortStyleViewModelViewControllerDelegate {
//    
//    var updateTableViewCalled = false
//    
//    func categorySortStyleViewModelUpdateTableView(
//        _ categorySortStyleViewModel: CategorySortStyleViewModelProtocol
//    ) {
//        updateTableViewCalled = true
//    }
//    
//    var updateSegmentedControlIndexCapturedIndexParam: Int?
//    
//    func categorySortStyleViewModel(
//        _ categorySortStyleViewModel: CategorySortStyleViewModelProtocol,
//        updateSegmentedControlIndex index: Int
//    ) {
//        updateSegmentedControlIndexCapturedIndexParam = index
//    }
//}
