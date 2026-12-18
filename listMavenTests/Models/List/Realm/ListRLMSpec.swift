import Quick
import Nimble

@testable import listMaven

class ListRLMSpec: QuickSpec {
    override func spec() {
        var subject: ListRLM!

        describe("Init") {
            context("happy path") {
                let fakeList = ListFactory.stubListWithItems()
                let fakeCurrentUserId = "123"
                beforeEach {
                    subject = ListRLM(fakeList, ownerId: fakeCurrentUserId)
                }
                
                it("sets the right _id") {
                    let actual = subject._id
                    let expected = fakeList.uuid
                    
                    expect(actual) == expected
                }
                
                it("sets the right _partition") {
                    let actual = subject._partition
                    let expected = "list=\(fakeList.uuid!)"
                    
                    expect(actual) == expected
                }
                
                it("sets the right _ownerId") {
                    let actual = subject._ownerId
                    let expected = fakeCurrentUserId
                    
                    expect(actual) == expected
                }
                
                it("sets the right name") {
                    let actual = subject.name
                    let expected = fakeList.name
                    
                    expect(actual) == expected
                }
                
                it("sets the right created date") {
                    let actual = subject.createdDate
                    let expected = fakeList.createdDate
                    
                    expect(actual) == expected
                }
                
                it("sets the right listItemSortStyle") {
                    let actual = subject.listItemSortStyle
                    let expected = fakeList.listItemSortStyle?.rawValue
                    
                    expect(actual) == expected
                }
                
                it("sets the right categorySortStyle") {
                    let actual = subject.categorySortStyle
                    let expected = fakeList.categorySortStyle?.rawValue
                    
                    expect(actual) == expected
                }
                
                it("sets the right listItemOrder") {
                    let actual = subject.listItemOrder.asArray
                    let expected = fakeList.listItemOrder
                    
                    expect(actual) == expected
                }
                
                it("sets the right categoryOrder") {
                    let actual = subject.categoryOrder.asArray
                    let expected = fakeList.categoryOrder
                    
                    expect(actual) == expected
                }
                
                describe("items") {
                    it("sets the right categoryOrder") {
                        let actual = subject.categoryOrder.asArray
                        let expected = fakeList.categoryOrder
                        
                        expect(actual) == expected
                    }
                }
            }
        }
    }
}
