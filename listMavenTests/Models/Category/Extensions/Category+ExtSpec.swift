import Quick
import Nimble

@testable import listMaven

class CategoryExtensionSpec: QuickSpec {
    override func spec() {
        describe("getAssociatedImageName") {
            context("category has existing commonCategory") {
                let fakeCategory = CategoryFactory.stubCategory(name: "Fruits", commonCategory: .snacks)
                
                it("returns the right image name") {
                    let actual = fakeCategory.getAssociatedImageName()
                    let expected = ImageName.categorySnacks

                    expect(actual) == expected
                }
            }
            context("category does not have existing commonCategory, name maps to a common category") {
                let fakeCategory = CategoryFactory.stubCategory(name: "Fruits", commonCategory: nil)

                it("returns the right image name") {
                    let actual = fakeCategory.getAssociatedImageName()
                    let expected = ImageName.categoryFruits

                    expect(actual) == expected
                }
            }

            context("name does not map to a common category") {
                let fakeCategory = CategoryFactory.stubCategory(name: "Aisle 12", commonCategory: nil)

                it("returns the right image name") {
                    let actual = fakeCategory.getAssociatedImageName()
                    let expected = ImageName.categoryOther

                    expect(actual) == expected
                }
            }
        }
    }
}
