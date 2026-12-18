import Quick
import Nimble

@testable import listMaven

class AddedItemDataArrExtSpec: QuickSpec {
    override func spec() {
        describe("Properties") {
            describe("names") {
                let fakeNames = ["as", "df"]
                let fakeAddedItemData1 = AddedItemDataFactory.stubAddedItemData(name: fakeNames[0])
                let fakeAddedItemData2 = AddedItemDataFactory.stubAddedItemData(name: fakeNames[1])
                let fakeAddedItemDataArr = [fakeAddedItemData1, fakeAddedItemData2]
                
                it("returns the right array") {
                    let actual = fakeAddedItemDataArr.names.sorted()
                    let expected = fakeNames.sorted()
                    
                    expect(actual) == expected
                }
            }
            
            describe("sortedByDateDesc") {
                let fakeAddedItemData1 = AddedItemDataFactory.stubAddedItemData(datesAdded: [DateFactory.stubDistantPast])
                let fakeAddedItemData2 = AddedItemDataFactory.stubAddedItemData(datesAdded: [DateFactory.stubCurrentDate()])
                let fakeAddedItemDataArr = [fakeAddedItemData1, fakeAddedItemData2]
                
                it("returns the right array") {
                    let actual = fakeAddedItemDataArr.sortedByDateDesc
                    let expected = [fakeAddedItemData2, fakeAddedItemData1]
                    
                    expect(actual) == expected
                }
            }
        }
    
        describe("Public methods") {
            describe("Mutating") {
                describe("addListItemData(_:name:mavenUtils:)") {
                    var fakeCurrentDate: Date!
                    let fakeName = "fakeName"
                    let fakeCategory = CategoryFactory.stubCategory()
                    let fakeQuantity = 5
                    context("data with name already exists") {
                        let fakeListItem = ListItemFactory.stubListItem(
                            name: fakeName,
                            category: fakeCategory,
                            quantity: fakeQuantity)
                        let fakeAddedItemData = AddedItemData(
                            name: fakeName,
                            datesAdded: [],
                            categoryData: [],
                            quantityData: [])
                        var fakeAddedItemDataArr: [AddedItemData]!
                        var originalDateCount: Int!
                        var originalCategoryDataCount: Int!
                        var originalQuantityDataCount: Int!
                        beforeEach {
                            fakeAddedItemDataArr = [fakeAddedItemData]
                            originalDateCount = fakeAddedItemDataArr[0].datesAdded?.count
                            originalCategoryDataCount = fakeAddedItemDataArr[0].categoryData?.count
                            originalQuantityDataCount = fakeAddedItemDataArr[0].quantityData?.count
                            fakeCurrentDate = Date()
                            fakeAddedItemDataArr.addListItemData(
                                fakeListItem,
                                currentDate: fakeCurrentDate)
                        }
                        
                        it("appends a date") {
                            let actual = fakeAddedItemDataArr[0].datesAdded?.count
                            let expected = originalDateCount + 1
                            
                            expect(actual) == expected
                        }
                        
                        it("appends category data") {
                            let actual = fakeAddedItemDataArr[0].categoryData?.count
                            let expected = originalCategoryDataCount + 1
                            
                            expect(actual) == expected
                        }
                        
                        it("appends quantity data") {
                            let actual = fakeAddedItemDataArr[0].quantityData?.count
                            let expected = originalQuantityDataCount + 1
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("data with name does not exist") {
                        var fakeCurrentDate: Date!
                        let fakeListItem = ListItemFactory.stubListItem(
                            name: fakeName,
                            category: fakeCategory,
                            quantity: fakeQuantity)
                        var fakeAddedItemDataArr = [AddedItemData()]
                        var originalArrCount: Int!
                        beforeEach {
                            fakeCurrentDate = Date()
                            originalArrCount = fakeAddedItemDataArr.count
                            fakeAddedItemDataArr.addListItemData(
                                fakeListItem,
                                currentDate: fakeCurrentDate)
                        }
                        
                        it("appends an AddedItemData object") {
                            let actual = fakeAddedItemDataArr.count
                            let expected = originalArrCount + 1
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
            
            describe("Non-mutating") {
                describe("firstIndexOfName(_:)") {
                    context("name exists") {
                        let fakeIndex = 0
                        let fakeAddedItemData = AddedItemDataFactory.stubAddedItemDataArray()
                        let fakeName = fakeAddedItemData[fakeIndex].name!
                        
                        it("returns the right index") {
                            let actual = fakeAddedItemData.firstIndexOfName(fakeName)
                            let expected = fakeIndex
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("name doesn't exist") {
                        let fakeAddedItemData = AddedItemDataFactory.stubAddedItemDataArray()
                        let fakeName = "fakeName"
                        
                        it("returns nil") {
                            let actual = fakeAddedItemData.firstIndexOfName(fakeName)
                            
                            expect(actual).to(beNil())
                        }
                    }
                }
                
                describe("filterByDatesSoonerThan(_:)") {
                    let fakeAddedItemData1 = AddedItemDataFactory.stubAddedItemData(datesAdded: [DateFactory.stubCurrentDate()])
                    let fakeAddedItemData2 = AddedItemDataFactory.stubAddedItemData(datesAdded: [DateFactory.stubDistantPast])
                    let fakeAddedItemDataArr = [fakeAddedItemData1, fakeAddedItemData2]
                    
                    it("returns the right array") {
                        let actual = fakeAddedItemDataArr.filterByDatesSoonerThan(DateFactory.stubCurrentDate().addingTimeInterval(-500))
                        let expected = [fakeAddedItemData1]

                        expect(actual) == expected
                    }
                }
            }
        }
    }
}
