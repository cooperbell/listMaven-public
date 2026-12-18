import Foundation

struct QuantityType: Codable, Hashable {
    var uuid: String?
    var name: String?

    // MARK: - Init

    init(uuid: String? = nil, name: String? = nil) {
        self.uuid = uuid
        self.name = name
    }

    init(_ realmObj: QuantityTypeRLM) {
        uuid = realmObj._id
        name = realmObj.name
    }
}
