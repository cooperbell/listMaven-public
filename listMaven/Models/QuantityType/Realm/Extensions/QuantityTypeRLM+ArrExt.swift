import Foundation

extension Array where Element == QuantityTypeRLM {
    // MARK: - Methods

    func first(id: String?) -> QuantityTypeRLM? {
        first { $0._id == id }
    }
}
