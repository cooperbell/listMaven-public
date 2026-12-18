import Quick
import Nimble

@testable import listMaven

class ListItemExtSpec: QuickSpec {
    override func spec() {
        describe("Static methods") {
            describe("generate(properties:") {
                let fakeProperties: ListItem.Properties = (
                    name: "fakeName",
                    category: CategoryFactory.stubCategory(),
                    notes: "fakeNotes",
                    quantity: 5,
                    quantityType: nil)
                var actualListItem: ListItem!
                beforeEach {
                    actualListItem = ListItem.generate(properties: fakeProperties)
                }
                
                it("sets the right name") {
                    let actual = actualListItem.name
                    let expected = fakeProperties.name
                    
                    expect(actual) == expected
                }
                
                it("sets the right category") {
                    let actual = actualListItem.categoryV2
                    let expected = fakeProperties.category
                    
                    expect(actual) == expected
                }
                
                it("sets the right notes") {
                    let actual = actualListItem.notes
                    let expected = fakeProperties.notes
                    
                    expect(actual) == expected
                }
                
                it("sets the right quantity") {
                    let actual = actualListItem.quantity
                    let expected = fakeProperties.quantity
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
