import Quick
import Nimble

@testable import listMaven

class SetExtensionSpec: QuickSpec {
    override func spec() {
        describe("Properties") {
            describe("asArray") {
                let fakeArr = ["1", "2"]
                let fakeSet = Set(fakeArr)
                
                it("returns it as an array") {
                    let actual = fakeSet.asArray
                    let expected = fakeArr
                    
                    expect(actual.sorted()) == expected.sorted()
                }
            }
        }
        
        describe("Methods") {
            describe("getComplementOf(_:comparator:)") {
                let fakeCategory = CategoryFactory.stubCategory(name: "fakeName")
                let fakeCategory2 = CategoryFactory.stubCategory(name: "fakeName2")
                let fakeCategory3 = CategoryFactory.stubCategory(name: "fakeName3")
                let fakeSet1 = Set([fakeCategory, fakeCategory2, fakeCategory3])
                let fakeSet2 = Set([fakeCategory, fakeCategory2])
                
                it("returns a new set with the right elements") {
                    let actual = fakeSet1.getComplementOf(fakeSet2) { $0.name }
                    let expected = Set([fakeCategory3])
                    
                    expect(actual) == expected
                }
            }
            
            describe("intersection(_:comparator:)") {
                let fakeCategory = CategoryFactory.stubCategory(name: "fakeName")
                let fakeCategory2 = CategoryFactory.stubCategory(name: "fakeName2")
                let fakeCategory3 = CategoryFactory.stubCategory(name: "fakeName3")
                let fakeSet1 = Set([fakeCategory, fakeCategory2, fakeCategory3])
                let fakeSet2 = Set([fakeCategory, fakeCategory2])
                
                it("returns a new set with the right elements") {
                    let actual = fakeSet1.intersection(fakeSet2) { $0.name }
                    let expected = Set([fakeCategory, fakeCategory2])
                    
                    expect(actual) == expected
                }
            }
            
            describe("insert(_:comparator:)") {
                context("inserts") {
                    let fakeCategory = CategoryFactory.stubCategory(name: "fakeName")
                    let fakeCategory2 = CategoryFactory.stubCategory(name: "fakeName2")
                    var fakeSet1 = Set([fakeCategory])
                    beforeEach {
                        fakeSet1.insert(fakeCategory2) { $0.name }
                    }
                    
                    it("doesinsert") {
                        let actual = fakeSet1
                        let expected = [fakeCategory, fakeCategory2].asSet
                        
                        expect(actual) == expected
                    }
                }
                context("does not insert") {
                    let fakeCategory = CategoryFactory.stubCategory(name: "fakeName")
                    var fakeSet1 = Set([fakeCategory])
                    beforeEach {
                        fakeSet1.insert(fakeCategory) { $0.name }
                    }
                    
                    it("does not insert") {
                        let actual = fakeSet1
                        let expected = fakeSet1
                        
                        expect(actual) == expected
                    }
                }

            }
        }
    }
}
