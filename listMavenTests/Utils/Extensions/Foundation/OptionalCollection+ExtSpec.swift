import Quick
import Nimble
import Foundation

@testable import listMaven

class OptionalCollectionExtensionSpec: QuickSpec {
    override func spec() {
        describe("properties") {
            describe("isNilOrEmpty") {
                context("non-nil, non-empty") {
                    let fakeStr: String? = "fakeStr"
                    
                    it("returns the right boolean") {
                        let actual = fakeStr.isNilOrEmpty
                        
                        expect(actual).to(beFalse())
                    }
                }
                
                context("nil") {
                    let fakeStr: String? = nil
                    
                    it("returns the right boolean") {
                        let actual = fakeStr.isNilOrEmpty
                        
                        expect(actual).to(beTrue())
                    }
                }
                
                context("empty") {
                    let fakeStr: String? = ""
                    
                    it("returns the right boolean") {
                        let actual = fakeStr.isNilOrEmpty
                        
                        expect(actual).to(beTrue())
                    }
                }
            }
        }
    }
}
