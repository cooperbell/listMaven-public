import Foundation

extension Dictionary where Key == CommonCategory, Value == [String] {
    func keyForFirstValueExactMatch(of predicate: String) -> Key? {
        keys.first {
            self[$0]?.containsExactMatch(predicate) ?? false
        }
    }

    func keyForFirstValueContainsWordMatch(of predicate: String) -> Key? {
        keys.first { key in
            self[key]?.predicateContainsElementAsWord(predicate) ?? false
        }
    }
}
