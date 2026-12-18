import Quick
import Nimble

@testable import listMaven

class ErrorExtensionSpec: QuickSpec {
    override func spec() {
        describe("Properties") {
            describe("toString") {
                let fakeError = FakeError.fakeError
                
                it("returns the string representation of the error") {
                    let actual = fakeError.toString
                    let expected = "\(fakeError)"
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
