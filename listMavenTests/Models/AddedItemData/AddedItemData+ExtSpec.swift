import Quick
import Nimble

@testable import listMaven

class AddedItemDataExtSpec: QuickSpec {
    override func spec() {
        describe("Public methods") {
            describe("Non-Mutating") {
                describe("indexOfCategory(_:)") {
                    let fakeCategory = "fakeCategory"
                    let categoryData = AddedItemData.CategoryData(name: "fakeCategory")
                    let addedItemData = AddedItemData(categoryData: [categoryData])
                    it("returns the right index") {
                        let actual = addedItemData.indexOfCategory(fakeCategory)
                        let expected = 0
                        
                        expect(actual) == expected
                    }
                }
                
                describe("indexOfQuantity(_:)") {
                    let fakeQuantity = 5
                    let quantityData = AddedItemData.QuantityData(quantity: fakeQuantity)
                    let addedItemData = AddedItemData(quantityData: [quantityData])
                    it("returns the right index") {
                        let actual = addedItemData.indexOfQuantity(fakeQuantity)
                        let expected = 0
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("Mutating") {
                describe("appendDate()") {
                    var fakeCurrentDate: Date!
                    let fakeDateArray: [Date] = []
                    var fakeAddedItemData = AddedItemData(
                        datesAdded: fakeDateArray)
                    beforeEach {
                        fakeCurrentDate = Date()
                        fakeAddedItemData.appendDate(fakeCurrentDate)
                    }
                    
                    it("correctly appends a date to the array") {
                        let actual = fakeAddedItemData.datesAdded?.count
                        let expected = fakeDateArray.count + 1
                        
                        expect(actual) == expected
                    }
                    
                    it("correctly appends the right date to the array") {
                        let actual = fakeAddedItemData.datesAdded?.last
                        let expected = fakeCurrentDate
                        
                        expect(actual) == expected
                    }
                }
                
                describe("appendCategoryDate(at:)") {
                    var fakeCurrentDate: Date!
                    let fakeDateArray: [Date] = []
                    let fakeCategoryData = AddedItemData.CategoryData(datesAdded: fakeDateArray)
                    var fakeAddedItemData = AddedItemData(categoryData: [fakeCategoryData])
                    beforeEach {
                        fakeCurrentDate = Date()
                        fakeAddedItemData.appendCategoryDate(fakeCurrentDate, at: 0)
                    }
                    
                    it("correctly appends a date to the array") {
                        let actual = fakeAddedItemData.categoryData?[0].datesAdded?.count
                        let expected = fakeDateArray.count + 1
                        
                        expect(actual) == expected
                    }
                    
                    it("correctly appends the right date to the array") {
                        let actual = fakeAddedItemData.categoryData?[0].datesAdded?.last
                        let expected = fakeCurrentDate
                        
                        expect(actual) == expected
                    }
                }
                
                describe("appendQuantityDate(at:)") {
                    var fakeCurrentDate: Date!
                    let fakeDateArray: [Date] = []
                    let fakeQuantityData = AddedItemData.QuantityData(datesAdded: fakeDateArray)
                    var fakeAddedItemData = AddedItemData(quantityData: [fakeQuantityData])
                    
                    beforeEach {
                        fakeCurrentDate = Date()
                        fakeAddedItemData.appendQuantityDate(fakeCurrentDate, at: 0)
                    }
                    
                    it("correctly appends a date to the array") {
                        let actual = fakeAddedItemData.quantityData?[0].datesAdded?.count
                        let expected = fakeDateArray.count + 1
                        
                        expect(actual) == expected
                    }
                    
                    it("correctly appends the right date to the array") {
                        let actual = fakeAddedItemData.quantityData?[0].datesAdded?.last
                        let expected = fakeCurrentDate
                        
                        expect(actual) == expected
                    }
                }
                
                describe("addCategoryData(_:)") {
                    context("category data already exists") {
                        var fakeCurrentDate: Date!
                        let fakeDateArray: [Date] = []
                        let fakeCategory = "fakeCategory"
                        let fakeCategoryData = AddedItemData.CategoryData(name: fakeCategory, stem: nil, datesAdded: fakeDateArray)
                        var fakeAddedItemData = AddedItemData(categoryData: [fakeCategoryData])
                        beforeEach {
                            fakeCurrentDate = Date()
                            fakeAddedItemData.addCategoryData(
                                fakeCategory,
                                currentDate: fakeCurrentDate)
                        }
                        
                        it("appends a date to the array") {
                            let actual = fakeAddedItemData.categoryData?[0].datesAdded?.count
                            let expected = fakeDateArray.count + 1
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("category data does not exist") {
                        var fakeCurrentDate: Date!
                        var fakeAddedItemData = AddedItemData(categoryData: [])
                        let fakeCategory = "engineering"
                        beforeEach {
                            fakeCurrentDate = Date()
                            fakeAddedItemData.addCategoryData(
                                fakeCategory,
                                currentDate: fakeCurrentDate)
                        }
                        
                        it("appends an addedItemCategory struct") {
                            let actual = fakeAddedItemData.categoryData
                            let expected = [AddedItemData.CategoryData(
                                name: fakeCategory,
                                stem: "engin",
                                datesAdded: [fakeCurrentDate])]
                            
                            expect(actual) == expected
                        }
                    }
                }
                
                describe("addQuantityData(_:)") {
                    context("quantity data already exists") {
                        var fakeCurrentDate: Date!
                        let fakeDateArray: [Date] = []
                        let fakeQuantity = 5
                        let fakeQuantityData = AddedItemData.QuantityData(
                            quantity: fakeQuantity,
                            datesAdded: fakeDateArray)
                        var fakeAddedItemData = AddedItemData(quantityData: [fakeQuantityData])
                        
                        beforeEach {
                            fakeCurrentDate = Date()
                            fakeAddedItemData.addQuantityData(
                                fakeQuantity,
                                currentDate: fakeCurrentDate)
                        }
                        
                        it("appends a date to the array") {
                            let actual = fakeAddedItemData.quantityData?[0].datesAdded?.count
                            let expected = fakeDateArray.count + 1
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("quantity data does not exist") {
                        var fakeCurrentDate: Date!
                        let fakeQuantity = 5
                        var fakeAddedItemData = AddedItemData(quantityData: [])
                        beforeEach {
                            fakeCurrentDate = Date()
                            fakeAddedItemData.addQuantityData(fakeQuantity, currentDate: fakeCurrentDate)
                        }
                        
                        it("appends an QuantityData struct") {
                            let actual = fakeAddedItemData.quantityData
                            let expected = [AddedItemData.QuantityData(
                                quantity: fakeQuantity,
                                datesAdded: [fakeCurrentDate])]
                           
                            expect(actual) == expected
                        }
                    }
                }
            }
            
            describe("Static") {
                describe("create(_:name:)") {
                    var fakeCurrentDate: Date!
                    let fakeName = "engineering"
                    let fakeCategory = CategoryFactory.stubCategory(name: "engineering")
                    let fakeQuantity = 5
                    let fakeListItem = ListItemFactory.stubListItem(
                        name: fakeName,
                        category: fakeCategory,
                        quantity: fakeQuantity)
                    var returnedAddedItemData: AddedItemData!
                    
                    beforeEach {
                        fakeCurrentDate = Date()
                        returnedAddedItemData = AddedItemData.create(
                            fakeListItem,
                            name: fakeName,
                            currentDate: fakeCurrentDate)
                    }
                    
                    it("sets the right name") {
                        let actual = returnedAddedItemData.name
                        let expected = fakeName
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right stem") {
                        let actual = returnedAddedItemData.stem
                        let expected = "engin"
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right datesAdded arr") {
                        let actual = returnedAddedItemData.datesAdded
                        let expected = [fakeCurrentDate]
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right categoryData") {
                        let actual = returnedAddedItemData.categoryData
                        let expected = [AddedItemData.CategoryData(
                            name: fakeCategory.name,
                            stem: "engin",
                            datesAdded: [fakeCurrentDate])]
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right quantityData") {
                        let actual = returnedAddedItemData.quantityData
                        let expected = [AddedItemData.QuantityData(
                            quantity: fakeQuantity,
                            datesAdded: [fakeCurrentDate])]
                        
                        expect(actual) == expected
                    }
                }
            }
        }
    }
}
