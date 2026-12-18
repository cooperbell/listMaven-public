import Quick
import Nimble

@testable import listMaven

class CategoryArrExtSpec: QuickSpec {
    override func spec() {
        describe("Properties") {
            describe("names") {
                let fakeName1 = "fakeName1"
                let fakeName2 = "fakeName2"
                let fakeCategory1 = CategoryFactory.stubCategory(name: fakeName1)
                let fakeCategory2 = CategoryFactory.stubCategory(name: fakeName2)
                let fakeCategories = [fakeCategory1, fakeCategory2]
                
                it("correctly returns the categories' names") {
                    let actual = fakeCategories.names
                    let expected = [fakeName1, fakeName2]
                    
                    expect(actual) == expected
                }
            }
            
            describe("sortedAToZ") {
                let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
                let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
                let fakeCategories = [fakeCategoryB, fakeCategoryA]
                
                it("correctly returns the categories sorted alphabetically") {
                    let actual = fakeCategories.sortedAToZ
                    let expected = [fakeCategoryA, fakeCategoryB]
                    
                    expect(actual) == expected
                }
            }
            
            describe("sortedZToA") {
                let fakeCategoryA = CategoryFactory.stubCategory(name: "A")
                let fakeCategoryB = CategoryFactory.stubCategory(name: "B")
                let fakeCategories = [fakeCategoryA, fakeCategoryB]
                
                it("correctly returns the categories sorted alphabetically") {
                    let actual = fakeCategories.sortedZToA
                    let expected = [fakeCategoryB, fakeCategoryA]
                    
                    expect(actual) == expected
                }
            }
        }
        
        describe("Methods") {
            describe("firstIndexOf(id:)") {
                let fakeCategory1 = CategoryFactory.stubCategory()
                let fakeCategory2 = CategoryFactory.stubCategory()
                let fakeCategories = [fakeCategory1, fakeCategory2]
                
                it("returns the right index") {
                    let actual = fakeCategories.firstIndexOf(id: fakeCategory2.uuid!)
                    let expected = 1
                    
                    expect(actual) == expected
                }
            }
            
            describe("firstIndexOf(name:)") {
                let fakeCategory1 = CategoryFactory.stubCategory(name: "12")
                let fakeCategory2 = CategoryFactory.stubCategory(name: "34")
                let fakeCategories = [fakeCategory1, fakeCategory2]
                
                it("returns the right index") {
                    let actual = fakeCategories.firstIndexOf(name: fakeCategory2.name!)
                    let expected = 1
                    
                    expect(actual) == expected
                }
            }
            
            describe("first(name:)") {
                let fakeCategory1 = CategoryFactory.stubCategory(name: "12")
                let fakeCategory2 = CategoryFactory.stubCategory(name: "34")
                let fakeCategories = [fakeCategory1, fakeCategory2]
                
                it("returns the right category") {
                    let actual = fakeCategories.first(name: fakeCategory2.name!)
                    let expected = fakeCategory2
                    
                    expect(actual) == expected
                }
            }
            
            describe("first(id:)") {
                context("exists in arr") {
                    let fakeCategory1 = CategoryFactory.stubCategory()
                    let fakeCategory2 = CategoryFactory.stubCategory()
                    let fakeCategories = [fakeCategory1, fakeCategory2]
                    
                    it("returns the right category") {
                        let actual = fakeCategories.first(id: fakeCategory2.uuid!)
                        let expected = fakeCategory2
                        
                        expect(actual) == expected
                    }
                }
                context("does not exist in arr") {
                    let fakeCategory1 = CategoryFactory.stubCategory()
                    let fakeCategory2 = CategoryFactory.stubCategory()
                    let fakeCategories = [fakeCategory1]
                    
                    it("returns nil") {
                        let actual = fakeCategories.first(id: fakeCategory2.uuid!)
                        
                        expect(actual).to(beNil())
                    }
                }
            }
            
            describe("contains(name:)") {
                context("true") {
                    let fakeCategory1 = CategoryFactory.stubCategory(name: "12")
                    let fakeCategory2 = CategoryFactory.stubCategory(name: "34")
                    let fakeCategories = [fakeCategory1, fakeCategory2]
                    
                    it("returns the right boolean") {
                        let actual = fakeCategories.contains(name: fakeCategory2.name!)
                        
                        expect(actual).to(beTrue())
                    }
                }
                context("false") {
                    let fakeCategory1 = CategoryFactory.stubCategory(name: "12")
                    let fakeCategory2 = CategoryFactory.stubCategory(name: "34")
                    let fakeCategories = [fakeCategory1]
                    
                    it("returns the right boolean") {
                        let actual = fakeCategories.contains(name: fakeCategory2.name!)
                        
                        expect(actual).to(beFalse())
                    }
                }
            }
            
            describe("contains(id:)") {
                context("true") {
                    let fakeCategory1 = CategoryFactory.stubCategory()
                    let fakeCategory2 = CategoryFactory.stubCategory()
                    let fakeCategories = [fakeCategory1, fakeCategory2]
                    
                    it("returns the right boolean") {
                        let actual = fakeCategories.contains(id: fakeCategory2.uuid!)
                        
                        expect(actual).to(beTrue())
                    }
                }
                context("false") {
                    let fakeCategory1 = CategoryFactory.stubCategory()
                    let fakeCategory2 = CategoryFactory.stubCategory()
                    let fakeCategories = [fakeCategory1]
                    
                    it("returns the right boolean") {
                        let actual = fakeCategories.contains(id: fakeCategory2.uuid!)
                        
                        expect(actual).to(beFalse())
                    }
                }
            }
            
            describe("customSort") {
                let fakeName1 = "fakeName1"
                let fakeName2 = "fakeName2"
                let fakeCategory1 = CategoryFactory.stubCategory(name: fakeName1)
                let fakeCategory2 = CategoryFactory.stubCategory(name: fakeName2)
                let fakeCategories = [fakeCategory1, fakeCategory2]
                let fakeSortOrder = [fakeName2, fakeName1]
                
                it("correctly sorts") {
                    let actual = fakeCategories.sortAgainstOrder(fakeSortOrder)
                    let expected = [fakeCategory2, fakeCategory1]
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
