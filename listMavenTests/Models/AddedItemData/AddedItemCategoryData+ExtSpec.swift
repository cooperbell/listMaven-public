import Quick
import Nimble

@testable import listMaven

class AddedItemCategoryDataExtSpec: QuickSpec {
    override func spec() {
        describe("public methods") {
            describe("mutating") {
                describe("appendDate()") {
                    var fakeCurrentDate: Date!
                    let fakeDateArray: [Date] = []
                    var fakeArr = AddedItemData.CategoryData(name: nil, stem: nil, datesAdded: fakeDateArray)
                    beforeEach {
                        fakeCurrentDate = Date()
                        fakeArr.appendDate(fakeCurrentDate)
                    }
                    it("correctly appends a date to the array") {
                        let actual = fakeArr.datesAdded?.count
                        let expected = fakeDateArray.count + 1
                        
                        expect(actual) == expected
                    }
                    
                    it("correctly appends the right date to the array") {
                        let actual = fakeArr.datesAdded?.last
                        let expected = fakeCurrentDate
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("static") {
                describe("create(_:)") {
                    var fakeCurrentDate: Date!
                    let fakeCategory = "engineering"
                    var returnedCategoryData: AddedItemData.CategoryData!
                    beforeEach {
                        fakeCurrentDate = Date()
                        returnedCategoryData = AddedItemData.CategoryData.create(
                            fakeCategory,
                            currentDate: fakeCurrentDate)
                    }
                    
                    it("has the right name") {
                        let actual = returnedCategoryData.name
                        let expected = fakeCategory
                        
                        expect(actual) == expected
                    }
                    
                    it("has the right category stem") {
                        let actual = returnedCategoryData.stem
                        let expected = "engin"
                        
                        expect(actual) == expected
                    }
                    
                    it("has the right date array") {
                        let actual = returnedCategoryData.datesAdded
                        let expected = [fakeCurrentDate]
                        
                        expect(actual) == expected
                    }
                }
            }
        }
    }
}
