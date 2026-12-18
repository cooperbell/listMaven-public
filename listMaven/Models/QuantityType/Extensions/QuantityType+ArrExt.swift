import Foundation

extension Array where Element == QuantityType {
    // MARK: - Properties

    var sortedAToZ: [QuantityType] {
        sorted {
            guard
                let name0 = $0.name,
                let name1 = $1.name
            else {
                return false
            }
            return name0.localizedCaseInsensitiveCompare(name1) == .orderedAscending
        }
    }

    // MARK: - Methods

    func firstIndexOf(id uuid: String?) -> Int? {
        firstIndex { $0.uuid == uuid }
    }

    func first(id: String?) -> QuantityType? {
        first { $0.uuid == id }
    }
}
