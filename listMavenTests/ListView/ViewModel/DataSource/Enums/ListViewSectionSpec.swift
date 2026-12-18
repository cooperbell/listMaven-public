import Quick
import Nimble

@testable import listMaven

class ListViewSectionSpec: QuickSpec {
    override func spec() {
        describe("Properties") {
            describe("displayValue") {
                describe("cases") {
                    context("uncategorized") {
                        it("returns the right string") {
                            let actual = ListViewSectionType.uncategorized.displayValue
                            let expected = "Other"
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("categorized") {
                        context("category's name exists") {
                            let fakeCategory = CategoryFactory.stubCategory(name: "fakeCategoryName")
                            it("returns the right string") {
                                let actual = ListViewSectionType.categorized(category: fakeCategory).displayValue
                                let expected = fakeCategory.name?.localizedCapitalized
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("category's name doesn't exist") {
                            let fakeCategory = CategoryFactory.stubCategory(name: nil)
                            it("returns the right string") {
                                let actual = ListViewSectionType.categorized(category: fakeCategory).displayValue
                                let expected = "Category"
                                
                                expect(actual) == expected
                            }
                        }
                    }
                }
            }
            
            describe("associatedImageName") {
                describe("cases") {
                    context("uncategorized") {
                        it("returns the right case") {
                            let actual = ListViewSectionType.uncategorized.associatedImageName
                            let expected = ImageName.categoryOther
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("categorized") {
                        // todo: stubbing fruits is too much of a stretch. Mock out getAssociatedImageName() somehow
                        let fakeCategory = CategoryFactory.stubCategory(name: "Fruits", commonCategory: .fruits)
                        it("returns the right case") {
                            let actual = ListViewSectionType.categorized(category: fakeCategory).associatedImageName
                            let expected = ImageName.categoryFruits
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
        }
    }
}
