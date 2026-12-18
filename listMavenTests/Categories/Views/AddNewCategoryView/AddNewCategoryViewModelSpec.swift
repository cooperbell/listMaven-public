//import Quick
//import Nimble
//
//@testable import listMaven
//
//class AddNewCategoryViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: AddNewCategoryViewModel!
//        var fakeDevice: FakeMavenUIDevice!
//        var fakeDelegate: FakeAddNewCategoryViewModelDelegate!
//        var fakeViewControllerDelegate: FakeAddNewCategoryViewModelViewControllerDelegate!
//        var fakeCategoriesCollectionViewDelegate: FakeCategoriesCollectionViewDelegate!
//    
//        beforeEach {
//            fakeDevice = FakeMavenUIDevice()
//            fakeDelegate = FakeAddNewCategoryViewModelDelegate()
//            fakeViewControllerDelegate = FakeAddNewCategoryViewModelViewControllerDelegate()
//            fakeCategoriesCollectionViewDelegate = FakeCategoriesCollectionViewDelegate()
//        }
//
//        describe("init") {
//            beforeEach {
//                subject = AddNewCategoryViewModel(
//                    currentCategory: nil,
//                    delegate: fakeDelegate)
//            }
//
//            it("assigns the delegate property") {
//                let actual = subject.delegate
//                let expected = fakeDelegate
//                
//                expect(actual) === expected
//            }
//        }
//        
//        describe("properties") {
//            describe("titleText") {
//                beforeEach {
//                    subject = AddNewCategoryViewModel(
//                        currentCategory: nil,
//                        delegate: fakeDelegate)
//                }
//                
//                it("returns the right string") {
//                    let actual = subject.titleText
//                    let expected = "New Category"
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("numberOfSections") {
//                beforeEach {
//                    subject = AddNewCategoryViewModel(
//                        currentCategory: nil,
//                        delegate: fakeDelegate)
//                }
//                
//                it("returns the right value") {
//                    let actual = subject.numberOfSections
//                    let expected = 1
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("cardHeight") {
//                beforeEach {
//                    subject = AddNewCategoryViewModel(
//                        currentCategory: nil,
//                        delegate: fakeDelegate)
//                }
//                
//                it("returns the right value") {
//                    let actual = subject.cardHeight
//                    let expected: CGFloat = 303.5
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("public methods") {
//            describe("numberOfRowsInSection(_:)") {
//                beforeEach {
//                    subject = AddNewCategoryViewModel(
//                        currentCategory: nil,
//                        delegate: nil)
//                }
//                
//                it("returns the right number") {
//                    let actual = subject.numberOfRowsInSection(0)
//                    let expected = 2
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("heightForHeader(_:)") {
//                beforeEach {
//                    subject = AddNewCategoryViewModel(
//                        currentCategory: nil,
//                        delegate: nil)
//                }
//                
//                it("returns the right number") {
//                    let actual = subject.heightForHeader(inSection: 0)
//                    let expected: CGFloat = 70
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("heightForRow(at:)") {
//                describe("rowType") {
//                    context("categoryPicker") {
//                        let indexPath = IndexPath(row: 0, section: 0)
//                        describe("device screen size") {
//                            context("larger than 4.7 inch") {
//                                beforeEach {
//                                    fakeDevice.stubIsSmallerThan47Inch = false
//                                    subject = AddNewCategoryViewModel(
//                                        currentCategory: nil,
//                                        delegate: nil)
//                                    subject.device = fakeDevice
//                                }
//                            
//                                it("returns the right value") {
//                                    let actual = subject.heightForRow(at: indexPath)
//                                    let expected: CGFloat = 100
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                            
//                            context("smaller than 4.7 inch") {
//                                beforeEach {
//                                    fakeDevice.stubIsSmallerThan47Inch = true
//                                    subject = AddNewCategoryViewModel(
//                                        currentCategory: nil,
//                                        delegate: nil)
//                                    subject.device = fakeDevice
//                                }
//                            
//                                it("returns the right value") {
//                                    let actual = subject.heightForRow(at: indexPath)
//                                    let expected: CGFloat = 70
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                    
//                    context("actionButton") {
//                        let indexPath = IndexPath(row: 1, section: 0)
//                        beforeEach {
//                            subject = AddNewCategoryViewModel(
//                                currentCategory: nil,
//                                delegate: nil)
//                        }
//                        
//                        it("returns the right number") {
//                            let actual = subject.heightForRow(at: indexPath)
//                            let expected: CGFloat = 80
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
//        
//        describe("SearchBarTableViewHeaderViewModelDelegate") {
//            describe("searchBarTableViewHeaderViewModel(_:textfieldUpdatedText:)") {
//                context("name is non-empty, != .general") {
//                    let fakeText = CommonCategory.snacks.rawValue
//                    beforeEach {
//                        subject = AddNewCategoryViewModel(
//                            currentCategory: nil,
//                            delegate: fakeDelegate)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        subject.categoriesCollectionViewDelegate = fakeCategoriesCollectionViewDelegate
//                        subject.searchBarTableViewHeaderViewModel(FakeSearchBarTableViewHeaderViewModel(), textfieldUpdatedText: fakeText)
//                    }
//                    
//                    it("calls the viewControllerDelegate's updateActionButtonEnabledState method with the right boolean") {
//                        let actual = fakeViewControllerDelegate.updateActionButtonEnabledStateCapturedEnabledParam
//                        
//                        expect(actual).to(beTrue())
//                    }
//                    
//                    it("calls the CategoriesCollectionViewDelegate's updateSelectedCategory with the right Common Category") {
//                        let actual = fakeCategoriesCollectionViewDelegate.updateSelectedCategoryCapturedCategoryParam
//                        let expected = CommonCategory.snacks
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("name is non-empty, == .general") {
//                    let fakeText = CommonCategory.general.rawValue
//                    beforeEach {
//                        subject = AddNewCategoryViewModel(
//                            currentCategory: nil,
//                            delegate: fakeDelegate)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        subject.categoriesCollectionViewDelegate = fakeCategoriesCollectionViewDelegate
//                        subject.searchBarTableViewHeaderViewModel(FakeSearchBarTableViewHeaderViewModel(), textfieldUpdatedText: fakeText)
//                    }
//                    
//                    it("calls the viewControllerDelegate's updateActionButtonEnabledState method with the right boolean") {
//                        let actual = fakeViewControllerDelegate.updateActionButtonEnabledStateCapturedEnabledParam
//                        
//                        expect(actual).to(beTrue())
//                    }
//                    
//                    it("calls the CategoriesCollectionViewDelegate's updateSelectedCategory with the right Common Category") {
//                        let actual = fakeCategoriesCollectionViewDelegate.updateSelectedCategoryCapturedCategoryParam
//                        
//                        expect(actual).to(beNil())
//                    }
//                }
//                
//                context("name is empty") {
//                    let fakeText = ""
//                    beforeEach {
//                        subject = AddNewCategoryViewModel(
//                            currentCategory: nil,
//                            delegate: fakeDelegate)
//                        subject.viewControllerDelegate = fakeViewControllerDelegate
//                        subject.categoriesCollectionViewDelegate = fakeCategoriesCollectionViewDelegate
//                        subject.searchBarTableViewHeaderViewModel(FakeSearchBarTableViewHeaderViewModel(), textfieldUpdatedText: fakeText)
//                    }
//                    
//                    it("calls the viewControllerDelegate's updateActionButtonEnabledState method with the right boolean") {
//                        let actual = fakeViewControllerDelegate.updateActionButtonEnabledStateCapturedEnabledParam
//                        
//                        expect(actual).to(beFalse())
//                    }
//                    
//                    it("calls the CategoriesCollectionViewDelegate's updateSelectedCategory with the right Common Category") {
//                        let actual = fakeCategoriesCollectionViewDelegate.updateSelectedCategoryCapturedCategoryParam
//                        
//                        expect(actual).to(beNil())
//                    }
//                }
//            }
//        }
//        
//        describe("ActionButtonTableViewCellViewModelDelegate") {
//            describe("actionButtonTableViewCellViewModelActionButtonTapped(_:withTag:)") {
//                describe("context") {
//                    context("edit") {
//                        describe("currentName private property value") {
//                            context("non-nil") {
//                                let fakeCategory = CategoryFactory.stubCategory()
//                                let fakeCommonCategory = CommonCategory.snacks
//                                beforeEach {
//                                    subject = AddNewCategoryViewModel(
//                                        currentCategory: fakeCategory,
//                                        delegate: fakeDelegate)
//                                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                                    subject.searchBarTableViewHeaderViewModel(FakeSearchBarTableViewHeaderViewModel(), textfieldUpdatedText: fakeCommonCategory.rawValue)
//                                    subject.categoriesCollectionView(FakeCategoriesCollectionViewTableViewCellViewModel(), categorySelected: fakeCommonCategory)
//                                    subject.actionButtonTableViewCellViewModelActionButtonTapped(FakeActionButtonTableViewCellViewModel(), withTag: nil)
//                                }
//                                
//                                it("calls the viewControllerDelegate's dismissView method") {
//                                    let actual = fakeViewControllerDelegate.dismissViewCalled
//                                    
//                                    expect(actual).to(beTrue())
//                                }
//                                
//                                it("calls the delegate's updateCategory method with the right existing category") {
//                                    let actual = fakeDelegate.updateCategoryCapturedExistingCategoryParam
//                                    let expected = fakeCategory
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("calls the delegate's updateCategory method with the right name") {
//                                    let actual = fakeDelegate.updateCategoryCapturedNewName
//                                    let expected = fakeCommonCategory.rawValue
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("calls the delegate's updateCategory method with the right common category") {
//                                    let actual = fakeDelegate.updateCategoryCapturedCommonCategory
//                                    let expected = fakeCommonCategory
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                            
//                            context("nil") {
//                                let fakeCategory = CategoryFactory.stubCategory()
//                                let fakeCommonCategory = CommonCategory.snacks
//                                beforeEach {
//                                    subject = AddNewCategoryViewModel(
//                                        currentCategory: fakeCategory,
//                                        delegate: fakeDelegate)
//                                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                                    subject.searchBarTableViewHeaderViewModel(FakeSearchBarTableViewHeaderViewModel(), textfieldUpdatedText: "")
//                                    subject.categoriesCollectionView(FakeCategoriesCollectionViewTableViewCellViewModel(), categorySelected: fakeCommonCategory)
//                                    subject.actionButtonTableViewCellViewModelActionButtonTapped(FakeActionButtonTableViewCellViewModel(), withTag: nil)
//                                }
//
//                                it("does not call the viewControllerDelegate's dismissView method") {
//                                    let actual = fakeViewControllerDelegate.dismissViewCalled
//
//                                    expect(actual).to(beFalse())
//                                }
//                                
//                                it("does not call the delegate's updateCategory method") {
//                                    let actual = fakeDelegate.updateCategoryCapturedExistingCategoryParam
//                                    
//                                    expect(actual).to(beNil())
//                                }
//                            }
//                        }
//                    }
//                    
//                    context("add") {
//                        describe("currentName private property value") {
//                            context("non-nil") {
//                                let fakeCommonCategory = CommonCategory.snacks
//                                beforeEach {
//                                    subject = AddNewCategoryViewModel(
//                                        currentCategory: nil,
//                                        delegate: fakeDelegate)
//                                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                                    subject.searchBarTableViewHeaderViewModel(FakeSearchBarTableViewHeaderViewModel(), textfieldUpdatedText: fakeCommonCategory.rawValue)
//                                    subject.categoriesCollectionView(FakeCategoriesCollectionViewTableViewCellViewModel(), categorySelected: fakeCommonCategory)
//                                    subject.actionButtonTableViewCellViewModelActionButtonTapped(FakeActionButtonTableViewCellViewModel(), withTag: nil)
//                                }
//                                
//                                it("calls the viewControllerDelegate's dismissView method") {
//                                    let actual = fakeViewControllerDelegate.dismissViewCalled
//                                    
//                                    expect(actual).to(beTrue())
//                                }
//                                
//                                it("calls the delegate's addCategory method with the right name") {
//                                    let actual = fakeDelegate.addCategoryCapturedNameParam
//                                    let expected = fakeCommonCategory.rawValue
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("calls the delegate's addCategory method with the right common category") {
//                                    let actual = fakeDelegate.addCategoryCapturedCommonCategoryParam
//                                    let expected = fakeCommonCategory
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                            
//                            context("nil") {
//                                let fakeCommonCategory = CommonCategory.snacks
//                                beforeEach {
//                                    subject = AddNewCategoryViewModel(
//                                        currentCategory: nil,
//                                        delegate: fakeDelegate)
//                                    subject.viewControllerDelegate = fakeViewControllerDelegate
//                                    subject.searchBarTableViewHeaderViewModel(FakeSearchBarTableViewHeaderViewModel(), textfieldUpdatedText: "")
//                                    subject.categoriesCollectionView(FakeCategoriesCollectionViewTableViewCellViewModel(), categorySelected: fakeCommonCategory)
//                                    subject.actionButtonTableViewCellViewModelActionButtonTapped(FakeActionButtonTableViewCellViewModel(), withTag: nil)
//                                }
//
//                                it("does not call the viewControllerDelegate's dismissView method") {
//                                    let actual = fakeViewControllerDelegate.dismissViewCalled
//
//                                    expect(actual).to(beFalse())
//                                }
//                                
//                                it("does not call the delegate's addCategory method") {
//                                    let actual = fakeDelegate.addCategoryCapturedNameParam
//                                    
//                                    expect(actual).to(beNil())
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
//class FakeAddNewCategoryViewModelDelegate: AddNewCategoryViewModelDelegate {
//    var addCategoryCapturedNameParam: String?
//    var addCategoryCapturedCommonCategoryParam: CommonCategory?
//
//    func addNewCategoryViewModelAddCategory(
//        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
//        name: String,
//        commonCategory: CommonCategory
//    ) {
//        addCategoryCapturedNameParam = name
//        addCategoryCapturedCommonCategoryParam = commonCategory
//    }
//    
//    var updateCategoryCapturedExistingCategoryParam: listMaven.Category?
//    var updateCategoryCapturedNewName: String?
//    var updateCategoryCapturedCommonCategory: CommonCategory?
//
//    func addNewCategoryViewModel(
//        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
//        updateCategory existingCategory: listMaven.Category,
//        toNewName newName: String,
//        commonCategory: CommonCategory
//    ) {
//        updateCategoryCapturedExistingCategoryParam = existingCategory
//        updateCategoryCapturedNewName = newName
//        updateCategoryCapturedCommonCategory = commonCategory
//    }
//}
//
//class FakeAddNewCategoryViewModelViewControllerDelegate: AddNewCategoryViewModelViewControllerDelegate {
//    var dismissViewCalled = false
//
//    func addNewCategoryViewModelDismissView(
//        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol
//    ) {
//        dismissViewCalled = true
//    }
//    
//    var updateActionButtonEnabledStateCapturedEnabledParam: Bool?
//
//    func addNewCategoryViewModel(
//        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
//        updateActionButtonEnabledState enabled: Bool
//    ) {
//        updateActionButtonEnabledStateCapturedEnabledParam = enabled
//    }
//}
//
//class FakeCategoriesCollectionViewDelegate: CategoriesCollectionViewDelegate {
//    var updateSelectedCategoryCapturedCategoryParam: CommonCategory?
//
//    func addNewCategoryViewModel(
//        _ addNewCategoryViewModel: AddNewCategoryViewModelProtocol,
//        updateSelectedCategory category: CommonCategory
//    ) {
//        updateSelectedCategoryCapturedCategoryParam = category
//    }
//}
