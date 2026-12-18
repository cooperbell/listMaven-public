import Foundation
import RealmSwift

extension Array where Element == CategoryRLM {
    // MARK: - Methods

    func first(id: String?) -> CategoryRLM? {
        first { $0._id == id }
    }
}
