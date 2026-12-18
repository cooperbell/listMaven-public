import Foundation

extension Array where Element == Category {
    // MARK: - Properties

    var names: [String] { compactMap { $0.name } }

    var sortedAToZ: [Category] {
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

    var sortedZToA: [Category] {
        sorted {
            guard
                let name0 = $0.name,
                let name1 = $1.name
            else {
                return false
            }
            return name0.localizedCaseInsensitiveCompare(name1) == .orderedDescending
        }
    }

    // MARK: - Methods

    func firstIndexOf(name: String?) -> Int? {
        firstIndex { $0.name?.sanitized == name?.sanitized }
    }

    func firstIndexOf(id uuid: String?) -> Int? {
        firstIndex { $0.uuid == uuid }
    }

    func first(name: String?) -> Category? {
        first { $0.name?.sanitized == name?.sanitized }
    }

    func first(id: String?) -> Category? {
        first { $0.uuid == id }
    }

    func contains(id: String?) -> Bool {
        contains { $0.uuid == id }
    }

    func contains(name: String?) -> Bool {
        contains { $0.name?.sanitized == name?.sanitized }
    }

    func sortAgainstOrder(_ sortOrder: [String]) -> [Category] {
        sorted {
            guard
                let name0 = $0.name,
                let name1 = $1.name
            else {
                return false
            }

            return String.compareAccordingToOrder(
                sortOrder,
                case0: name0,
                case1: name1)
        }
    }
}
