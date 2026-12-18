import Quick
import Nimble

@testable import listMaven

class CategoryRLMExtSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("overwriteFrom") {
                let fakeCategoryRLM = CategoryRLMFactory.stubCategoryRLM()
                let fakeCategory = CategoryFactory.stubCategory()
                
                beforeEach {
                    fakeCategoryRLM.overwriteFrom(fakeCategory)
                }
                
                it("overwrites the name correctly") {
                    let actual = fakeCategoryRLM.name
                    let expected = fakeCategory.name
                    
                    expect(actual) == expected
                }
                
                it("overwrites the CommonCategory correctly") {
                    let actual = fakeCategoryRLM.commonCategoryEnum
                    let expected = fakeCategory.commonCategory
                    
                    expect(actual) == expected
                }
            }
        }
    }
}

class CategoryRLMFactory {
    static func stubCategoryRLM(
        category: listMaven.Category = CategoryFactory.stubCategory(),
        partition: String = "partition"
    ) -> CategoryRLM {
        CategoryRLM(category: category, partition: partition)!
    }
}
