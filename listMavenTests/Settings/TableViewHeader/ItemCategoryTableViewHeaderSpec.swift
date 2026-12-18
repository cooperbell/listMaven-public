import Quick
import Nimble

@testable import listMaven

class ItemCategoryTableViewHeaderSpec: QuickSpec {
    override func spec() {
        var subject: ItemCategoryTableViewHeader!
        
        beforeEach {
            subject = ItemCategoryTableViewHeader.newInstance()
        }
        
        describe("outlets") {
            describe("titleLabel") {
                let fakeTitleText = "fakeTitleText"
                beforeEach {
                    subject.titleText = fakeTitleText
                }
                
                it("sets the right text") {
                    let actual = subject.titleLabel.text
                    let expected = fakeTitleText.uppercased()
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
