import Foundation
import RealmSwift

extension RealmSwift.List where Element == ListItemRLM {
    // MARK: - Methods

    func index(ofId id: String?) -> Int? {
        guard let id = id else {
            return nil
        }

        return index(
            matching: NSPredicate(
                format: NSPredicateFormat.equalsId.rawValue,
                id))
    }
}
