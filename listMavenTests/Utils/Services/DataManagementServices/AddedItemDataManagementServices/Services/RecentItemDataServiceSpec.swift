import Quick
import Nimble

@testable import listMaven







class RecentItemDataServiceSpec: QuickSpec {
    override func spec() {
        var subject: RecentItemDataService!
        
        beforeEach {
            subject = RecentItemDataService()
        }
        
        describe("Public Methods") {
            describe("getRecentItemCount") {
                var fakeAddedItemData: [AddedItemData]!
                
                beforeEach {
                    let fakeAddedItemData1 = AddedItemDataFactory.stubAddedItemData(datesAdded: [DateFactory.stubCurrentDate()])
                    let fakeAddedItemData2 = AddedItemDataFactory.stubAddedItemData(datesAdded: [DateFactory.stubDistantPast])
                    fakeAddedItemData = [fakeAddedItemData1, fakeAddedItemData2]
                }
                
                it("returns the right count") {
                    let actual = subject.getRecentItemCount(fakeAddedItemData)
                    let expected = 1
                    
                    expect(actual) == expected
                }
            }
            
            describe("getRecentItems(_:addedItemData:)") {
                describe("no query supplied") {
                    var fakeAddedItemData1: AddedItemData!
                    var fakeAddedItemData2: AddedItemData!
                    var fakeAddedItemData: [AddedItemData]!
                    
                    beforeEach {
                        let currentDate = DateFactory.stubCurrentDate()
                        let twoMinutesAgo = DateFactory.stubMinutesAgo(2, from: currentDate)!
                        fakeAddedItemData1 = AddedItemDataFactory.stubAddedItemData(datesAdded: [currentDate], categoryData: [])
                        fakeAddedItemData2 = AddedItemDataFactory.stubAddedItemData(datesAdded: [twoMinutesAgo], categoryData: [])
                        let fakeAddedItemData3 = AddedItemDataFactory.stubAddedItemData(datesAdded: [DateFactory.stubDistantPast])
                        
                        fakeAddedItemData = [fakeAddedItemData1, fakeAddedItemData2, fakeAddedItemData3]
                    }
                    
                    it("returns the right array") {
                        let actual = subject.getRecentItems(nil, addedItemData: fakeAddedItemData)
                        let expected = [
                            RecentItemData(itemName: fakeAddedItemData1.name!, categoryName: nil),
                            RecentItemData(itemName: fakeAddedItemData2.name!, categoryName: nil)
                        ]
                        
                        expect(actual) == expected
                    }
                    
                    describe("item with multiple dates added") {
                        context("category associated with most recent date") {
                            var fakeAddedItemData1: AddedItemData!
                            var fakeAddedItemData: [AddedItemData]!
                            
                            beforeEach {
                                let currentDate = DateFactory.stubCurrentDate()
                                let twoMinutesAgo = DateFactory.stubMinutesAgo(2, from: currentDate)!
                                fakeAddedItemData1 = AddedItemDataFactory.stubAddedItemData(
                                    datesAdded: [currentDate, twoMinutesAgo],
                                    categoryData: [AddedItemDataFactory.stubCategoryData(datesAdded: [currentDate])])
                                
                                fakeAddedItemData = [fakeAddedItemData1]
                            }
                            
                            it("returns the right array") {
                                let actual = subject.getRecentItems(nil, addedItemData: fakeAddedItemData)
                                let expected = [RecentItemData(itemName: fakeAddedItemData1.name!, categoryName: fakeAddedItemData1.categoryData?[0].name)]
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("category associated doesn't have most recent date") {
                            var fakeAddedItemData1: AddedItemData!
                            var fakeAddedItemData: [AddedItemData]!
                            
                            beforeEach {
                                let currentDate = DateFactory.stubCurrentDate()
                                let twoMinutesAgo = DateFactory.stubMinutesAgo(2, from: currentDate)!
                                fakeAddedItemData1 = AddedItemDataFactory.stubAddedItemData(
                                    datesAdded: [currentDate, twoMinutesAgo],
                                    categoryData: [AddedItemDataFactory.stubCategoryData(datesAdded: [twoMinutesAgo])])
                                
                                fakeAddedItemData = [fakeAddedItemData1]
                            }
                            
                            it("returns the right array") {
                                let actual = subject.getRecentItems(nil, addedItemData: fakeAddedItemData)
                                let expected = [RecentItemData(itemName: fakeAddedItemData1.name!, categoryName: nil)]
                                
                                expect(actual) == expected
                            }
                        }
                    }
                }
                
                describe("query supplied") {
                    context("no categories") {
                        var fakeAddedItemData1: AddedItemData!
                        var fakeAddedItemData2: AddedItemData!
                        var fakeAddedItemData: [AddedItemData]!
                        
                        beforeEach {
                            let currentDate = DateFactory.stubCurrentDate()
                            let twoMinutesAgo = DateFactory.stubMinutesAgo(2, from: currentDate)!
                            fakeAddedItemData1 = AddedItemDataFactory.stubAddedItemData(name: "fakeName", datesAdded: [twoMinutesAgo], categoryData: [])
                            fakeAddedItemData2 = AddedItemDataFactory.stubAddedItemData(name: "fakeName1", datesAdded: [currentDate], categoryData: [])
                            let fakeAddedItemData3 = AddedItemDataFactory.stubAddedItemData(name: "asdf", datesAdded: [twoMinutesAgo], categoryData: [])
                            
                            fakeAddedItemData = [fakeAddedItemData1, fakeAddedItemData2, fakeAddedItemData3]
                        }
                        
                        it("returns the right array") {
                            let actual = subject.getRecentItems("fa", addedItemData: fakeAddedItemData)
                            let expected = [RecentItemData(itemName: fakeAddedItemData2.name!, categoryName: nil), RecentItemData(itemName: fakeAddedItemData1.name!, categoryName: nil)]
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("some categories") {
                        var fakeAddedItemData1: AddedItemData!
                        var fakeAddedItemData2: AddedItemData!
                        var fakeAddedItemData: [AddedItemData]!
                        
                        beforeEach {
                            let currentDate = DateFactory.stubCurrentDate()
                            let twoMinutesAgo = DateFactory.stubMinutesAgo(2, from: currentDate)!
                            fakeAddedItemData1 = AddedItemDataFactory.stubAddedItemData(name: "fakeName", datesAdded: [twoMinutesAgo], categoryData: [])
                            fakeAddedItemData2 = AddedItemDataFactory.stubAddedItemData(name: "fakeName1", datesAdded: [currentDate], categoryData: [AddedItemDataFactory.stubCategoryData(datesAdded: [currentDate])])
                            let fakeAddedItemData3 = AddedItemDataFactory.stubAddedItemData(name: "asdf", datesAdded: [twoMinutesAgo], categoryData: [])
                            
                            fakeAddedItemData = [fakeAddedItemData1, fakeAddedItemData2, fakeAddedItemData3]
                        }
                        
                        it("returns the right array") {
                            let actual = subject.getRecentItems("fa", addedItemData: fakeAddedItemData)
                            let expected = [RecentItemData(itemName: fakeAddedItemData1.name!, categoryName: nil), RecentItemData(itemName: fakeAddedItemData2.name!, categoryName: fakeAddedItemData2.categoryData?[0].name)]
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
        }
    }
}
