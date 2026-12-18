//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CategoriesCollectionViewTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: CategoriesCollectionViewTableViewCellViewModel!
//        var fakeDelegate: FakeCategoriesCollectionViewTableViewCellViewModelDelegate!
//        var fakeViewControllerDelegate: FakeCategoriesCollectionViewControllerDelegate!
//        
//        beforeEach {
//            fakeDelegate = FakeCategoriesCollectionViewTableViewCellViewModelDelegate()
//            fakeViewControllerDelegate = FakeCategoriesCollectionViewControllerDelegate()
//        }
//        
//        describe("init") {
//            beforeEach {
//                subject = CategoriesCollectionViewTableViewCellViewModel(delegate: fakeDelegate)
//            }
//            
//            it("assigns the delegate correctly") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//        }
//        
//        describe("properties") {
//            describe("selectedIndexPath") {
//                let fakeInitialCategory = CommonCategory.allCases.first
//                beforeEach {
//                    subject = CategoriesCollectionViewTableViewCellViewModel(delegate: fakeDelegate, initialCategory: fakeInitialCategory)
//                }
//                
//                it("returns the right indexPath") {
//                    let actual = subject.selectedIndexPath
//                    let expected = IndexPath(row: 0, section: 0)
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("public methods") {
//            describe("numberOfItemsInSection(_:)") {
//                beforeEach {
//                    subject = CategoriesCollectionViewTableViewCellViewModel()
//                }
//
//                it("returns the right value") {
//                    let actual = subject.numberOfItemsInSection(0)
//                    let expected = CommonCategory.allCases.count
//                    
//                    expect(actual) == expected
//                }
//            }
//            
////            describe("cellForItemAt(_:collectionView:)") {
////                beforeEach {
////                    subject = CategoriesCollectionViewTableViewCellViewModel()
////                }
////                
////                it("returns a cell of the right type") {
////                    let actual = subject.cellForItemAt(IndexPath(row: 0, section: 0), collectionView: UICollectionView())
////                    let expected = CategoryCollectionViewCell.self
////                    
////                    expect(actual).to(beAKindOf(expected))
////                }
////            }
//            
//            describe("itemSelected") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                beforeEach {
//                    subject = CategoriesCollectionViewTableViewCellViewModel(delegate: fakeDelegate)
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    
//                    subject.itemSelected(at: indexPath)
//                }
//                
//                it("calls the delegate's categorySelected method with the right common category") {
//                    let actual = fakeDelegate.categorySelectedCapturedCommonCategoryParam
//                    let expected = CommonCategory.allCases.first
//                    
//                    expect(actual) == expected
//                }
//                
//                it("calls the viewControllerDelegate's reloadCollectionView method") {
//                    let actual = fakeViewControllerDelegate.reloadCollectionViewCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//                
//                it("calls the viewControllerDelegate's scrollToRowAt method with the right IndexPath") {
//                    let actual = fakeViewControllerDelegate.scrollToRowAtCapturedIndexPathParam
//                    let expected = indexPath
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeCategoriesCollectionViewTableViewCellViewModelDelegate: CategoriesCollectionViewTableViewCellViewModelDelegate {
//    var categorySelectedCapturedCommonCategoryParam: CommonCategory?
//
//    func categoriesCollectionView(
//        _ categoriesCollectionView: CategoriesCollectionViewTableViewCellViewModelProtocol,
//        categorySelected category: CommonCategory
//    ) {
//        categorySelectedCapturedCommonCategoryParam = category
//    }
//}
//
//class FakeCategoriesCollectionViewControllerDelegate: CategoriesCollectionViewControllerDelegate {
//    var reloadCollectionViewCalled = false
//
//    func reloadCollectionView() {
//        reloadCollectionViewCalled = true
//    }
//    
//    var scrollToRowAtCapturedIndexPathParam: IndexPath?
//
//    func scrollToRowAt(_ indexPath: IndexPath) {
//        scrollToRowAtCapturedIndexPathParam = indexPath
//    }
//}
