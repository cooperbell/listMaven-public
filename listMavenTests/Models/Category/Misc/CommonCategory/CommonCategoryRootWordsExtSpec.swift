import Quick
import Nimble

@testable import listMaven

class CommonCategoryRootWordsExtSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("keyForFirstValueExactMatch") {
                let fakeDairyRoots = ["yogurt", "cheese"]
                let fakeBakeryRoots = ["bread", "cake"]
                let fakeMapping: [CommonCategory: [String]] = [
                    .dairy: fakeDairyRoots,
                    .bakery: fakeBakeryRoots
                ]
                
                context("predicate matches at least one value exactly") {
                    it("returns the right key") {
                        let actual = fakeMapping.keyForFirstValueExactMatch(of: fakeDairyRoots[0])
                        let expected = CommonCategory.dairy
                        
                        expect(actual) == expected
                    }
                }
                
                context("predicate does not match any values exactly") {
                    it("returns the right key") {
                        let actual = fakeMapping.keyForFirstValueExactMatch(of: "asdf")
                        
                        expect(actual).to(beNil())
                    }
                }
            }
            
            describe("keyForFirstValueContainsWordMatch") {
                let fakeDairyRoots = ["Greek yogurt", "cheese"]
                let fakeBakeryRoots = ["bread", "cake"]
                let fakeMapping: [CommonCategory: [String]] = [
                    .dairy: fakeDairyRoots,
                    .bakery: fakeBakeryRoots
                ]
                
                context("predicate contains a word that contains a root word") {
                    it("returns the right key") {
                        let actual = fakeMapping.keyForFirstValueContainsWordMatch(of: "Good cheese")
                        let expected = CommonCategory.dairy
                        
                        expect(actual) == expected
                    }
                }
                
                context("predicate does not contain a word that contains a root word") {
                    it("returns the right key") {
                        let actual = fakeMapping.keyForFirstValueContainsWordMatch(of: "GreekYogurt")
                        
                        expect(actual).to(beNil())
                    }
                }
            }
        }
    }
}
