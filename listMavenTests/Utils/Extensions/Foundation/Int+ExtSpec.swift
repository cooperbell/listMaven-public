import Quick
import Nimble
import Foundation

@testable import listMaven

class IntExtensionSpec: QuickSpec {
    override func spec() {
        describe("properties") {
            describe("asString") {
                let fakeInt = 123
                it("returns the correct string representation of the int") {
                    let actual = fakeInt.asString
                    let expected = "\(fakeInt)"
                    
                    expect(actual) == expected
                }
            }
            
            describe("asFormattedString") {
                context(" < 1,000") {
                    let fakeInt = 123
                    it("returns the correct string representation of the int") {
                        let actual = fakeInt.asFormattedString
                        let expected = "123"
                        
                        expect(actual) == expected
                    }
                }
                
                context(" > 1,000") {
                    let fakeInt = 1234
                    it("returns the correct string representation of the int") {
                        let actual = fakeInt.asFormattedString
                        let expected = "1,234"
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("asDouble") {
                let fakeInt = 1234
                
                it("returns the right value as a double") {
                    let actual = fakeInt.asDouble
                    let expected = 1234.0
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
