import Foundation
import RealmSwift

extension RealmSwift.Results {
    // MARK: - Properties

    var asArray: [Element] {
        Array(self)
    }
}

extension RealmSwift.Results where Element == User {
    // MARK: - Methods

    func first(id: String) -> Element? {
        first { $0._id == id }
    }
}

extension Array where Element == Results<ListRLM>? {
    // MARK: - Properties

    var flatMapped: [ListRLM] {
        compactMap { $0?.asArray }
            .flatMap { $0 }
    }
}

extension RealmSwift.Results where Element == CategoryRLM {
    // MARK: - Properties

    var asCategoryArray: [Category] {
        asArray.map { Category($0) }
    }

    // MARK: - Methods

    func contains(name: String?) -> Bool {
        contains { $0.name.sanitized == name?.sanitized }
    }

    func contains(id: String?) -> Bool {
        contains { $0._id == id }
    }
}

extension RealmSwift.Results where Element == QuantityTypeRLM {
    // MARK: - Properties
    
    var asNativeArray: [QuantityType] {
        asArray.map { QuantityType($0) }
    }

    // MARK: - Methods

    func first(id: String) -> Element? {
        first { $0._id == id }
    }
}
