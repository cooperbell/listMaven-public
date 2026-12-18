import Quick
import Nimble

@testable import listMaven

class CategorySetExtSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("getComplementFrom(_:)") {
                let fakeName1 = "fakeName1"
                let fakeName2 = "fakeName2"
                let fakeName3 = "fakeName3"
                let fakeCategory1 = CategoryFactory.stubCategory(name: fakeName1)
                let fakeCategory2 = CategoryFactory.stubCategory(name: fakeName2)
                let fakeCategory3 = CategoryFactory.stubCategory(name: fakeName3)

                let fakeCategories = [fakeCategory1, fakeCategory2]
                let fakeOtherCategories = [fakeCategory1, fakeCategory3]
                
                it("returns the right categories") {
                    let actual = fakeCategories.asSet.getComplementFrom(fakeOtherCategories.asSet).asArray
                    let expected = [fakeCategory2]
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
