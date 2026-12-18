//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CategoriesViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: CategoriesViewModel!
//        var fakeDelegate: FakeCategoriesViewModelDelegate!
//        var fakeViewControllerDelegate: FakeCategoriesViewModelViewControllerDelegate!
//
//        beforeEach {
//            fakeDelegate = FakeCategoriesViewModelDelegate()
//            fakeViewControllerDelegate = FakeCategoriesViewModelViewControllerDelegate()
//        }
//
//        // MARK: - Init
//
//        describe("init") {
//            var fakeCategory1: listMaven.Category!
//            var fakeCategory2: listMaven.Category!
//            beforeEach {
//                fakeCategory1 = CategoryFactory.stubCategory(name: "meats")
//                fakeCategory2 = CategoryFactory.stubCategory(name: "fruits")
//                let fakeCategories = [fakeCategory1!, fakeCategory2!]
//                fakeDelegate.getAllCategoriesStubCompletionValue = fakeCategories
//                subject = CategoriesViewModel(delegate: fakeDelegate)
//            }
//
//            it("assigns the given delegate to its delegate property") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//
//                expect(actual) === expected
//            }
//
//            it("calls the delegate's GetAllCategories method") {
//                let actual = fakeDelegate.getAllCategoriesCalled
//
//                expect(actual).to(beTrue())
//            }
//
//            it("sets up the right data source") {
//                let actual = subject.dataSource
//                let expected = [
//                    CategoriesViewRowData(category: fakeCategory2, maskedCorners: .top),
//                    CategoriesViewRowData(category: fakeCategory1, maskedCorners: .bottom)
//                ]
//
//                expect(actual) == expected
//            }
//        }
//
//        // MARK: - Public Methods
//
//        describe("Public methods") {
//            describe("editTrailingSwipeActionTapped(at:completion:)") {
//                context("category exists in data source") {
//                    let indexPath = IndexPath(row: 0, section: 0)
//                    var fakeCategory: listMaven.Category!
//                    var capturedBool: Bool?
//
//                    beforeEach {
//                        fakeCategory = CategoryFactory.stubCategory(name: "meats")
//                        subject = CategoriesViewModel(delegate: nil)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        subject.delegate = fakeDelegate
//
//                        subject.dataSource = [CategoriesViewRowData(category: fakeCategory, maskedCorners: nil)]
//
//                        subject.editTrailingSwipeActionTapped(at: indexPath) {
//                            capturedBool = $0
//                        }
//                    }
//
//                    it("calls the viewControllerDelegate's presentNewCategoryView method with the right view model type") {
//                        let actual = fakeViewControllerDelegate.presentNewCategoryViewCapturedViewModelParam
//                        let expected = AddNewCategoryViewModel.self
//
//                        expect(actual).to(beAKindOf(expected))
//                    }
//
//                    it("propagates the right bool through the completion") {
//                        let actual = capturedBool
//
//                        expect(actual).to(beTrue())
//                    }
//                }
//
//                context("cateogry does not exist in data source") {
//                    let indexPath = IndexPath(row: 0, section: 0)
//                    var capturedBool: Bool?
//
//                    beforeEach {
//                        subject = CategoriesViewModel(delegate: nil)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        subject.dataSource = []
//
//                        subject.editTrailingSwipeActionTapped(at: indexPath) {
//                            capturedBool = $0
//                        }
//                    }
//
//                    it("does not call the viewControllerDelegate's presentNewCategoryView method") {
//                        let actual = fakeViewControllerDelegate.presentNewCategoryViewCapturedViewModelParam
//
//                        expect(actual).to(beNil())
//                    }
//
//                    it("propagates the right bool through the completion") {
//                        let actual = capturedBool
//
//                        expect(actual).to(beFalse())
//                    }
//                }
//            }
//
//            describe("removeTrailingSwipeActionTapped(at:completion:)") {
//                // TODO
//            }
//
//            describe("getAddCategoryTableViewCellViewModel") {
//                // TODO
//            }
//
////            describe("removeCategory") {
////                let indexPath = IndexPath(row: 0, section: 0)
////                let fakeCategories = CategoryFactory.stubCategoryArray().sortedAToZ
////
////                beforeEach {
////                    fakeDelegate.getAllCategoriesStubCompletionValue = fakeCategories
////
////                    subject = CategoriesViewModel(delegate: fakeDelegate)
////                    subject.viewControllerDelegate = fakeViewControllerDelegate
////                }
////
////                context("removeCategory does not return an error") {
////                    beforeEach {
////                        fakeDelegate.removeCategoryStubCompletionValue = nil
////                        subject.removeCategory(at: indexPath)
////                    }
////
////                    it("calls the delegate's removeCategory method with the right category") {
////                        let actual = fakeDelegate.removeCategoryCapturedCateogryParam
////                        let expected = fakeCategories[0]
////
////                        expect(actual) == expected
////                    }
////
////                    // TODO: figure this out
//////                    it("calls the view controller delegate's updateDiffableDataWithData func") {
//////                        let actual = fakeViewControllerDelegate.updateDiffableDataWithDataCalled
//////
//////                        expect(actual).to(beTrue())
//////                    }
////                }
////
////                context("removeCategory does return an error") {
////                    beforeEach {
////                        fakeDelegate.removeCategoryStubCompletionValue = FakeError.fakeError
////                        subject.removeCategory(at: indexPath)
////                    }
////
////                    it("calls the delegate's removeCategory method with the right category") {
////                        let actual = fakeDelegate.removeCategoryCapturedCateogryParam
////                        let expected = fakeCategories[0]
////
////                        expect(actual) == expected
////                    }
////
////                    it("does not call the view controller delegate's updateDiffableDataWithData func") {
////                        let actual = fakeViewControllerDelegate.updateDiffableDataWithDataCalled
////
////                        expect(actual).to(beFalse())
////                    }
////                }
////            }
//
//            describe("getCategoryViewTableViewCellViewModel") {
//                let fakeDataSource = [CategoriesViewRowData(category: CategoryFactory.stubCategory(), maskedCorners: nil)]
//                let indexPath = IndexPath(row: 0, section: 0)
//                var returnedViewModel: CategoryViewTableViewCellViewModelProtocol?
//
//                beforeEach {
//                    subject.dataSource = fakeDataSource
//                    returnedViewModel = subject.getCategoryViewTableViewCellViewModel(at: indexPath)
//                }
//
//                it("returns a view model of the right type") {
//                    let actual = returnedViewModel
//                    let expected = CategoryViewTableViewCellViewModel.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//            }
//        }
//
//        // MARK: - AddCategoryTableViewCellViewModelDelegate
//
//        describe("AddCategoryTableViewCellViewModelDelegate") {
//            // TODO
//        }
//
//        // MARK: - TabBarControllerViewModelManageCategoriesViewModelDelegate
//
//        describe("TabBarControllerViewModelManageCategoriesViewModelDelegate") {
//            describe("tabBarControllerViewModel(_:categoriesUpdated:)") {
//                let fakeCategory1 = CategoryFactory.stubCategory(name: "meats")
//                let fakeCategory2 = CategoryFactory.stubCategory(name: "fruits")
//                let fakeCategories = [fakeCategory1, fakeCategory2]
//                beforeEach {
//                    subject = CategoriesViewModel()
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    subject.tabBarControllerViewModel(FakeTabBarControllerViewModel(), categoriesUpdated: fakeCategories)
//                }
//
//                it("sets the right data source") {
//                    let actual = subject.dataSource
//                    let expected = [
//                        CategoriesViewRowData(category: fakeCategory2, maskedCorners: .top),
//                        CategoriesViewRowData(category: fakeCategory1, maskedCorners: .bottom)
//                    ]
//
//                    expect(actual) == expected
//                }
//
//                it("calls the viewControllerDelegate's updateDiffableDataWithData method") {
//                    let actual = fakeViewControllerDelegate?.updateDiffableDataWithDataCalled
//
//                    expect(actual).to(beTrue())
//                }
//            }
//
//            describe("tabBarControllerViewModelUpdateColorScheme") {
//                beforeEach {
//                    subject = CategoriesViewModel()
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                    subject.tabBarControllerViewModelUpdateColorScheme(FakeTabBarControllerViewModel())
//                }
//
//                it("calls the viewControllerDelegate's updateColorScheme method") {
//                    let actual = fakeViewControllerDelegate?.updateColorSchemeCalled
//
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//
//        describe("AddNewCategoryViewModelDelegate") {
//            describe("addNewCategoryViewModelAddCategory(_:name:commonCategory:)") {
//                beforeEach {
//                    subject = CategoriesViewModel(delegate: fakeDelegate)
//                    subject.delegate = fakeDelegate
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                }
//
//                context("name is non-empty") {
//                    let fakeName = "fakeName"
//                    let fakeCommonCategory = CommonCategory.snacks
//                    let fakeCategory = CategoryFactory.stubCategory(name: fakeName)
//                    let fakeDataSource = [fakeCategory]
//
//                    beforeEach {
//                        fakeDelegate.addCategoryStubCompletionValue = (fakeCategory, nil)
//                        fakeDelegate.getAllCategoriesStubCompletionValue = fakeDataSource
//                        subject.addNewCategoryViewModelAddCategory(FakeAddNewCategoryViewModel(), name: fakeName, commonCategory: fakeCommonCategory)
//                    }
//
//                    it("calls the delegate's addCategory method with the right name") {
//                        let actual = fakeDelegate.addCategoryCapturedNameParam
//                        let expected = fakeName
//
//                        expect(actual) == expected
//                    }
//
//                    it("calls the delegate's addCategory method with the right CommonCategory") {
//                        let actual = fakeDelegate.addCategoryCapturedCommonCategoryParam
//                        let expected = fakeCommonCategory
//
//                        expect(actual) == expected
//                    }
//
//                    it("calls the view controller delegate's updateDiffableDataWithData func") {
//                        let actual = fakeViewControllerDelegate.updateDiffableDataWithDataCalled
//
//                        expect(actual).to(beTrue())
//                    }
//
//                    it("calls the view controller delegate's scrollToRowAt func with the right index") {
//                        let actual = fakeViewControllerDelegate.scrollToRowAtCapturedscrollToRowAtParam
//                        let expected = 0
//
//                        expect(actual) == expected
//                    }
//                }
//
//                context("delegate's addCategory returns error") {
//                    let fakeName = "fakeName"
//                    let fakeCommonCategory = CommonCategory.snacks
//                    beforeEach {
//                        fakeDelegate.addCategoryStubCompletionValue = (nil, FakeError.fakeError)
//                        subject.addNewCategoryViewModelAddCategory(FakeAddNewCategoryViewModel(), name: fakeName, commonCategory: fakeCommonCategory)
//                    }
//
//                    it("calls the delegate's addCategory method with the right name") {
//                        let actual = fakeDelegate.addCategoryCapturedNameParam
//                        let expected = fakeName
//
//                        expect(actual) == expected
//                    }
//
//                    it("calls the delegate's addCategory method with the right CommonCategory") {
//                        let actual = fakeDelegate.addCategoryCapturedCommonCategoryParam
//                        let expected = fakeCommonCategory
//
//                        expect(actual) == expected
//                    }
//
//                    it("does not call the view controller delegate's updateDiffableDataWithData func") {
//                        let actual = fakeViewControllerDelegate.updateDiffableDataWithDataCalled
//
//                        expect(actual).to(beFalse())
//                    }
//                }
//
//                context("name is empty") {
//                    let fakeCommonCategory = CommonCategory.snacks
//                    beforeEach {
//                        subject.addNewCategoryViewModelAddCategory(FakeAddNewCategoryViewModel(), name: "", commonCategory: fakeCommonCategory)
//                    }
//
//                    it("does not call the delegate's addNewItemCategory method") {
//                        let actual = fakeDelegate.addCategoryCapturedNameParam
//
//                        expect(actual).to(beNil())
//                    }
//                }
//            }
//
//            describe("addNewCategoryViewModel(_:updateCategory:toNewName:commonCategory:)") {
//                context("name is non-empty and unique") {
//                    let fakeCategory = CategoryFactory.stubCategory(name: "fakeName")
//                    let fakeNewName = "fakeNewName"
//                    let fakeCommonCategory = CommonCategory.snacks
//                    beforeEach {
//                        fakeDelegate.getAllCategoriesStubCompletionValue = [fakeCategory]
//
//                        subject = CategoriesViewModel(delegate: fakeDelegate)
//                        subject.delegate = fakeDelegate
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//
//                        subject.addNewCategoryViewModel(FakeAddNewCategoryViewModel(), updateCategory: fakeCategory, toNewName: fakeNewName, commonCategory: fakeCommonCategory)
//                    }
//
//                    it("calls the delegate's updateCategory method with the right id") {
//                        let actual = fakeDelegate.updateCategoryCapturedIdParam
//                        let expected = fakeCategory.uuid
//
//                        expect(actual) == expected
//                    }
//
//                    it("calls the delegate's updateCategory method with the right new name") {
//                        let actual = fakeDelegate.updateCategoryCapturedNameParam
//                        let expected = fakeNewName
//
//                        expect(actual) == expected
//                    }
//
//                    it("calls the delegate's updateCategory method with the right CommonCategory") {
//                        let actual = fakeDelegate.updateCategoryCapturedCommonCategoryParam
//                        let expected = fakeCommonCategory
//
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeCategoriesViewModelDelegate: CategoriesViewModelDelegate {
//    var getAllCategoriesCalled = false
//    var getAllCategoriesStubCompletionValue: [listMaven.Category]?
//
//    func categoriesViewModelGetAllCategories(
//        _ categoriesViewModel: CategoriesViewModelProtocol,
//        completion: @escaping ([listMaven.Category]) -> Void
//    ) {
//        getAllCategoriesCalled = true
//        completion(getAllCategoriesStubCompletionValue ?? [])
//    }
//
//    var addCategoryCapturedNameParam: String?
//    var addCategoryCapturedCommonCategoryParam: CommonCategory?
//    var addCategoryStubCompletionValue: (listMaven.Category?, Error?)?
//
//    func categoriesViewModelAddCategory(
//        _ categoriesViewModel: CategoriesViewModelProtocol,
//        name: String,
//        commonCategory: CommonCategory?,
//        completion: @escaping (listMaven.Category?, Error?) -> Void
//    ) {
//        addCategoryCapturedNameParam = name
//        addCategoryCapturedCommonCategoryParam = commonCategory
//        completion(
//            addCategoryStubCompletionValue?.0,
//            addCategoryStubCompletionValue?.1)
//    }
//
//    var removeCategoryCapturedCateogryParam: listMaven.Category?
//    var removeCategoryStubCompletionValue: Error?
//
//    func categoriesViewModel(
//        _ categoriesViewModel: CategoriesViewModelProtocol,
//        removeCategory category: listMaven.Category,
//        completion: @escaping (Error?) -> Void
//    ) {
//        removeCategoryCapturedCateogryParam = category
//        completion(removeCategoryStubCompletionValue)
//    }
//
//    var updateCategoryCapturedIdParam: String?
//    var updateCategoryCapturedNameParam: String?
//    var updateCategoryCapturedCommonCategoryParam: CommonCategory?
//    var updateCategoryStubCompletion: Error?
//
//    func categoriesViewModelUpdateCategory(
//        _ categoriesViewModel: CategoriesViewModelProtocol,
//        id: String,
//        name: String,
//        commonCategory: CommonCategory?,
//        completion: @escaping (Error?) -> Void
//    ) {
//        updateCategoryCapturedIdParam = id
//        updateCategoryCapturedNameParam = name
//        updateCategoryCapturedCommonCategoryParam = commonCategory
//        completion(updateCategoryStubCompletion)
//    }
//}
//
//class FakeCategoriesViewModelViewControllerDelegate: CategoriesViewModelViewControllerDelegate {
//    func categoriesViewModelPopSelf(
//        _ categoriesViewModel: listMaven.CategoriesViewModelProtocol
//    ) { }
//
//    func categoriesViewModelDismissSelf(
//        _ categoriesViewModel: listMaven.CategoriesViewModelProtocol
//    ) {}
//
//    var updateDiffableDataWithDataCalled = false
//
//    func categoriesViewModelUpdateTableViewDataSource(
//        _ categoriesViewModel: CategoriesViewModelProtocol
//    ) {
//        updateDiffableDataWithDataCalled = true
//    }
//
//    var scrollToRowAtCapturedscrollToRowAtParam: Int?
//
//    func categoriesViewModel(
//        _ categoriesViewModel: CategoriesViewModelProtocol,
//        scrollToRowAt row: Int
//    ) {
//        scrollToRowAtCapturedscrollToRowAtParam = row
//    }
//
//    var presentNewCategoryViewCapturedViewModelParam: AddNewCategoryViewModelProtocol?
//
//    func categoriesViewModelPresentNewCategoryView(
//        _ categoriesViewModel: CategoriesViewModelProtocol,
//        withViewModel viewModel: AddNewCategoryViewModelProtocol
//    ) {
//        presentNewCategoryViewCapturedViewModelParam = viewModel
//    }
//
//    var updateColorSchemeCalled = false
//
//    func categoriesViewModelUpdateColorScheme(
//        _ categoriesViewModel: CategoriesViewModelProtocol
//    ) {
//        updateColorSchemeCalled = true
//    }
//}
