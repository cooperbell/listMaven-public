import UIKit

extension Array where Element == CALayer {
    func firstOfType<T>() -> T? {
        first { type(of: $0) == T.self } as? T
    }
}
