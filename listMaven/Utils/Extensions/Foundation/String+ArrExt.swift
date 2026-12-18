import Foundation

extension Array where Element == String {
    // MARK: - Public Properties

    var sortedByCountAscending: [String] {
        sorted { $0.count < $1.count }
    }

    // MARK: - Public Methods

    func elementsThatContainRootSubstring(_ subStr: String) -> [String] {
        compactMap { $0.containsRootSubstring(subStr) ? $0 : nil }
    }

    func containsExactMatch(_ predicate: String) -> Bool {
        contains { predicate == $0 }
    }

    func containsString(_ predicate: String) -> Bool {
        contains(predicate)
    }

    func predicateContainsElementAsWord(_ predicate: String) -> Bool {
        let match = first { value in
            predicate.containsWord(value)
        }

        return match != nil
    }

    func sortAtoZ() -> [String] {
        sorted { $0 < $1 }
    }

    func sortZtoA() -> [String] {
        sorted { $0 > $1 }
    }

    func customSort(_ sortOrder: [String]) -> [String] {
        sorted {
            String.compareAccordingToOrder(sortOrder, case0: $0, case1: $1)
        }
    }

    func sortByClosestLengthDescending(_ str: String) -> [String] {
        sorted {
            abs($0.count - str.count) < abs($1.count - str.count)
        }
    }
}
