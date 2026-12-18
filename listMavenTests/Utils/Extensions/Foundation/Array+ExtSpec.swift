import Quick
import Nimble

@testable import listMaven

class ArrayExtensionSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("compactFilter(_:)") {
                let fakeListItem1 = ListItemFactory.stubListItem(checked: true)
                let fakeListItem2 = ListItemFactory.stubListItem(checked: false)
                let fakeListItem3 = ListItemFactory.stubListItem(checked: nil)
                let listItems = [fakeListItem1, fakeListItem2, fakeListItem3]
                
                it("correctly filters them") {
                    let actual = listItems.compactFilter { $0.checked }
                    let expected = [fakeListItem1]
                    
                    expect(actual) == expected
                }
            }
        }
        
        describe("Hashable Conforming Elements") {
            describe("Properties") {
                describe("asSet") {
                    it("correctly returns a set representation of the array") {
                        let actual = ["1", "1", "2"].asSet
                        let expected = Set(["1", "2"])
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("Methods") {
                describe("toSetFromPredicate") {
                    let fakeCategory = CategoryFactory.stubCategory(name: "fakeName")
                    let fakeCategory2 = CategoryFactory.stubCategory(name: "fakeName")
                    let fakeCategory3 = CategoryFactory.stubCategory(name: "fakeOtherName")
                    let fakeCategories = [fakeCategory, fakeCategory2, fakeCategory3]
                    
                    it("correctly returns a set representation based on the supplied predicate") {
                        let actual = fakeCategories.toSetFromPredicate { $0.name }
                        let expected = [fakeCategory, fakeCategory3].asSet
                        
                        expect(actual) == expected
                    }
                }
                
                describe("moveElement(_:to:)") {
                    describe("happy path") {
                        it("correctly moves the element") {
                            var actual = ["1", "2", "3"]
                            actual.moveElement("2", to: 0)
                            let expected = ["2", "1", "3"]
                            
                            expect(actual) == expected
                        }
                    }
                    
                    describe("sad paths") {
                        context("element doesn't exist") {
                            it("does not update the array") {
                                var actual = ["1", "2", "3"]
                                actual.moveElement("4", to: 0)
                                let expected = ["1", "2", "3"]
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("index out of range") {
                            it("does not update the array") {
                                var actual = ["1", "2", "3"]
                                actual.moveElement("2", to: 3)
                                let expected = ["1", "2", "3"]
                                
                                expect(actual) == expected
                            }
                        }
                    }
                }
            }
        }
    }
}
