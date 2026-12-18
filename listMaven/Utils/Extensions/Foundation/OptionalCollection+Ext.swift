import Foundation

extension Optional where Wrapped: Collection {
    // MARK: - Properties

    var isNilOrEmpty: Bool {
        self?.isEmpty ?? true
    }
}
