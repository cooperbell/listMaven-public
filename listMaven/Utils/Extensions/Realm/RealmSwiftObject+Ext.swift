import Foundation
import RealmSwift

extension Object {
    var typeString: String {
        String(describing: type(of: self))
    }
}
