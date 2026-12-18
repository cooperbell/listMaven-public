import Foundation

@testable import listMaven

class RadioOptionFactory {
    static func stub(
        id: Int = Int.random(in:0..<100),
        title: String = "fakeTitle",
        selected: Bool = true
    ) -> RadioOption {
        RadioOption(
            id: id,
            title: title,
            selected: selected)
    }
    
    static func stubArray(count: Int = 5) -> [RadioOption] {
        var arr: [RadioOption] = []
        for _ in 0..<count { arr.append(RadioOptionFactory.stub()) }
        return arr
    }
}
