import Quick
import Nimble

@testable import listMaven

class ReorderableSpec: QuickSpec {
    override func spec() {
        let fakeArray =
            [
                FakeStruct(element: "A"),
                FakeStruct(element: "B"),
                FakeStruct(element: "C")
            ]

        let fakeOrder = ["C", "A", "B"]
        
        it("reorders correctly") {
            let actual = fakeArray.reorder(by: fakeOrder)
            let expected =
                [
                    FakeStruct(element: "C"),
                    FakeStruct(element: "A"),
                    FakeStruct(element: "B")
                ]
            
            expect(actual) == expected
        }
    }
}

struct FakeStruct: Equatable, Reorderable {
    var element: String
    
    typealias OrderElement = String?
    var orderElement: OrderElement { element }
}
