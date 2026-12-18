import Quick
import Nimble

@testable import listMaven

class AddedItemQuantityDataExtSpec: QuickSpec {
    override func spec() {
        describe("public methods") {
            describe("mutating") {
                describe("appendDate()") {
                    var fakeCurrentDate: Date!
                    let fakeDateArray: [Date] = []
                    var fakeArr = AddedItemData.QuantityData(
                        quantity: nil,
                        datesAdded: fakeDateArray)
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
                    let fakeQuantity = 5
                    var fakeCurrentDate: Date!
                    var returnedAddedItemQuantityData: AddedItemData.QuantityData!
                    beforeEach {
                        fakeCurrentDate = Date()
                        returnedAddedItemQuantityData = AddedItemData.QuantityData.create(fakeQuantity, currentDate: fakeCurrentDate)
                    }
                    
                    it("has the right quantity") {
                        let actual = returnedAddedItemQuantityData.quantity
                        let expected = fakeQuantity
                        
                        expect(actual) == expected
                    }
                    
                    it("has the right date array") {
                        let actual = returnedAddedItemQuantityData.datesAdded
                        let expected = [fakeCurrentDate]
                        
                        expect(actual) == expected
                    }
                }
            }
        }
    }
}
