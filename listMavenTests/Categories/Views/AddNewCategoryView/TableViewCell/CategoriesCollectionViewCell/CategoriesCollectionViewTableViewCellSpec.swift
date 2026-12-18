//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CategoriesCollectionViewTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: CategoriesCollectionViewTableViewCell!
//        var fakeViewModel: FakeCategoriesCollectionViewTableViewCellViewModel!
//
//        beforeEach {
//            fakeViewModel = FakeCategoriesCollectionViewTableViewCellViewModel()
//            subject = CategoriesCollectionViewTableViewCell.newInstance()
//        }
//        
//        describe("Lifecycle methods") {
//            describe("awakeFromNib") {
//                it("sets the right selectionStyle") {
//                    let actual = subject.selectionStyle
//                    let expected = UITableViewCell.SelectionStyle.none
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("setting the viewModel") {
//            beforeEach {
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("collection view setup") {
//                it("sets the right dataSource") {
//                    let actual = subject.collectionView.dataSource
//                    let expected = subject
//
//                    expect(actual) === expected
//                }
//
//                it("sets the right delegate") {
//                    let actual = subject.collectionView.delegate
//                    let expected = subject
//
//                    expect(actual) === expected
//                }
//
//                it("sets the right background color") {
//                    let actual = subject.collectionView.backgroundColor?.cgColor
//                    let expected = UIColor.clear.cgColor
//
//                    expect(actual) == expected
//                }
//                
//                it("sets the right value for isScrollEnabled") {
//                    let actual = subject.collectionView.isScrollEnabled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//        
//        describe("UICollectionViewDataSource") {
//            describe("collectionView(_:numberOfItemsInSection:)") {
//                beforeEach {
//                    fakeViewModel.numberOfItemsInSectionStubReturn = 55
//                    subject.viewModel = fakeViewModel
//                }
//
//                it("returns the right number") {
//                    let actual = subject.collectionView(
//                        subject.collectionView,
//                        numberOfItemsInSection: 0)
//                    let expected = fakeViewModel.numberOfItemsInSectionStubReturn
//
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("collectionView(_:cellForItemAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                let fakeCell = UICollectionViewCell()
//                var returnedViewCell: UICollectionViewCell!
//                
//                beforeEach {
//                    fakeViewModel.cellForItemAtStubReturn = fakeCell
//                    subject.viewModel = fakeViewModel
//                    returnedViewCell = subject.collectionView(subject.collectionView, cellForItemAt: indexPath)
//                }
//                
//                it("calls the view model's cellForItemAt method with the right indexPath") {
//                    let actual = fakeViewModel.cellForItemAtCapturedIndexPathParam
//                    let expected = indexPath
//                    
//                    expect(actual) == expected
//                }
//                
//                it("returns the right cell") {
//                    let actual = returnedViewCell
//                    let expected = fakeCell
//                    
//                    expect(actual) === expected
//                }
//            }
//        }
//        
//        describe("UICollectionViewDelegate") {
//            describe("collectionView(_:didSelectItemAt:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                beforeEach {
//                    subject.viewModel = fakeViewModel
//                    subject.collectionView(subject.collectionView, didSelectItemAt: indexPath)
//                }
//                
//                it("calls the view model's itemSelected method with the right index path") {
//                    let actual = fakeViewModel.itemSelectedCapturedIndexPathParam
//                    let expected = indexPath
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeCategoriesCollectionViewTableViewCellViewModel: CategoriesCollectionViewTableViewCellViewModelProtocol {
//    var selectedIndexPath: IndexPath?
//    
//    var delegate: CategoriesCollectionViewTableViewCellViewModelDelegate?
//    
//    var viewControllerDelegate: CategoriesCollectionViewControllerDelegate?
//    
//    var numberOfItemsInSectionCapturedSectionParam: Int?
//    var numberOfItemsInSectionStubReturn: Int?
//
//    func numberOfItemsInSection(_ section: Int) -> Int {
//        numberOfItemsInSectionCapturedSectionParam = section
//        return numberOfItemsInSectionStubReturn ?? 0
//    }
//    
//    var cellForItemAtCapturedIndexPathParam: IndexPath?
//    var cellForItemAtCapturedCollectionViewParam: UICollectionView?
//    var cellForItemAtStubReturn: UICollectionViewCell?
//
//    func cellForItemAt(
//        _ indexPath: IndexPath,
//        collectionView: UICollectionView
//    ) -> UICollectionViewCell {
//        cellForItemAtCapturedIndexPathParam = indexPath
//        cellForItemAtCapturedCollectionViewParam = collectionView
//        return cellForItemAtStubReturn ?? UICollectionViewCell()
//    }
//    
//    var itemSelectedCapturedIndexPathParam: IndexPath?
//
//    func itemSelected(at indexPath: IndexPath) {
//        itemSelectedCapturedIndexPathParam = indexPath
//    }
//}
