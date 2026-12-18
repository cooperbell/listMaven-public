import Quick
import Nimble

@testable import listMaven

class StringArrExtensionSpec: QuickSpec {
    override func spec() {
        describe("Properties") {
            describe("sortedByCountAscending") {
                let strArr = ["abc", "a", "ab"]
                
                it("returns it sorted correctly by length ascending") {
                    let actual = strArr.sortedByCountAscending
                    let expected = ["a", "ab", "abc"]
                    
                    expect(actual) == expected
                }
            }
        }

        describe("Methods") {
            describe("elementsThatContainRootSubstring") {
                let strArr = ["Beans", "Beer", "Baked Goods"]
                
                it("correctly returns the elements that contain the substr as a root") {
                    let actual = strArr.elementsThatContainRootSubstring("Be")
                    let expected = ["Beans", "Beer"]
                    
                    expect(actual) == expected
                }
            }
            
            describe("containsExactMatch") {
                context("contains exact matches") {
                    let strArr = ["Beans", "Beer", "Baked Goods"]
                    
                    it("correctly returns true") {
                        let actual = strArr.containsExactMatch("Beer")
                        
                        expect(actual).to(beTrue())
                    }
                }
                
                context("no exact matches") {
                    let strArr = ["Beans", "Beer", "Baked Goods"]
                    
                    it("correctly returns true") {
                        let actual = strArr.containsExactMatch("Beers")
                        
                        expect(actual).to(beFalse())
                    }
                }
            }
            
            describe("containsString") {
                context("root word is a substring of the predicate word") {
                    let strArr = ["Beans", "Beer", "Baked Goods"]
                    
                    it("correctly returns true") {
                        let actual = strArr.containsString("Beer")
                        
                        expect(actual).to(beTrue())
                    }
                }
                
                context("root word not a substring of the predicate word") {
                    let strArr = ["Beans", "Beer", "Baked Goods"]
                    
                    it("correctly returns false") {
                        let actual = strArr.containsString("Bear")
                        
                        expect(actual).to(beFalse())
                    }
                }
            }
            
            describe("predicateContainsElementAsWord") {
                context("does contain") {
                    let strArr = ["Beans", "Beer", "Baked"]
                    
                    it("correctly returns true") {
                        let actual = strArr.predicateContainsElementAsWord("Baked Goods")
                        
                        expect(actual).to(beTrue())
                    }
                }
                
                context("does not contain") {
                    let strArr = ["Beans", "Beer", "Baked Goods"]
                    
                    it("correctly returns true") {
                        let actual = strArr.predicateContainsElementAsWord("Bear")
                        
                        expect(actual).to(beFalse())
                    }
                }
            }

            describe("sortAtoZ") {
                let arr = ["B", "C", "A"]
                
                it("sorts the array correctly") {
                    let actual = arr.sortAtoZ()
                    let expected = ["A", "B", "C"]
                    
                    expect(actual) == expected
                }
            }
            
            describe("sortZtoA") {
                let arr = ["B", "C", "A"]
                
                it("sorts the array correctly") {
                    let actual = arr.sortZtoA()
                    let expected = ["C", "B", "A"]
                    
                    expect(actual) == expected
                }
            }
            
            describe("sortZtoA") {
                let arr = ["B", "C", "A"]
                let order = ["A", "B", "C"]
                
                it("sorts the array correctly") {
                    let actual = arr.customSort(order)
                    let expected = ["A", "B", "C"]
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
