import Foundation

extension Optional where Wrapped == String {
    // MARK: - Public Properties

    var isNilOrEmpty: Bool {
        guard let str = self else {
            return true
        }

        return str.isEmpty
    }
}
