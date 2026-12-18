import Foundation
import RealmSwift

extension Array where Element == AddedItemDataRLM {
    // MARK: - Methods

    func first(name: String?) -> AddedItemDataRLM? {
        first { $0.name.sanitized == name?.sanitized }
    }
}
