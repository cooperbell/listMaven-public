import Foundation
import RealmSwift

class QuantityTypeRLM: Object {
    @Persisted var _id: String = ""
    @Persisted var _partition: String = ""
    @Persisted var name: String = ""

    override static func primaryKey() -> String? {
        Key._id.rawValue
    }

    // MARK: - Init

    convenience init?(quantityType: QuantityType, partition: String) {
        self.init()
        guard
            let id = quantityType.uuid,
            let name = quantityType.name
        else {
            return
        }

        self._id = id
        self._partition = partition
        self.name = name
    }

    // MARK: - Enum

    enum Key: String {
        case _id
    }
}
