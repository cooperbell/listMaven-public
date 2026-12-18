import Quick
import Nimble

@testable import listMaven
import Foundation

class URLQueryItemArrExtSpec: QuickSpec {
    override func spec() {
        describe("Methods") {
            describe("first(ofKey:)") {
                let fakeKey = SendListLinkConstructor.QueryKey.listData
                var fakeQueryItem: URLQueryItem!
                var fakeQueryItems: [URLQueryItem]!
                
                beforeEach {
                    fakeQueryItems = []
                    fakeQueryItem = URLQueryItem(name: fakeKey.rawValue, value: "fakeValue")
                    fakeQueryItems.append(fakeQueryItem)
                }
                
                it("returns the right query item") {
                    let actual = fakeQueryItems.first(ofKey: fakeKey)
                    let expected = fakeQueryItem
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
