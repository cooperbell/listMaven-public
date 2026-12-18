import Quick
import Nimble

@testable import listMaven

class DoubleExtensionSpec: QuickSpec {
    override func spec() {
        describe("formatAbbreviated") {
            context("less than 1000") {
                let fakeNum = 345.0
                
                it("returns the same number as a string, no decimal places") {
                    let actual = fakeNum.formatAbbreviated()
                    let expected = "345"
                    
                    expect(actual) == expected
                }
            }
            
            context("greater than or equal to 1000") {
                context("factor of 1000") {
                    let fakeNum = 4000.0
                    
                    it("truncates trailing 0's, appends a K, no decimal places") {
                        let actual = fakeNum.formatAbbreviated()
                        let expected = "4K"
                        
                        expect(actual) == expected
                    }
                }
                
                context("not a factor of 1000") {
                    let fakeNum = 4100.0
                    
                    it("truncates trailing 0's, appends a K, 1 decimal place") {
                        let actual = fakeNum.formatAbbreviated()
                        let expected = "4.1K"
                        
                        expect(actual) == expected
                    }
                }
            }
        }
    }
}
