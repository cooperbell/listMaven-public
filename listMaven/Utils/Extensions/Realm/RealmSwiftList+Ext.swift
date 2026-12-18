import Foundation
import RealmSwift

extension RealmSwift.List {
    // MARK: - Properties

    var asArray: [Element] {
        Array(self)
    }
}
