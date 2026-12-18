import Foundation

extension Error {
    var toString: String {
        "\(self)"
    }
}

extension Optional where Wrapped: Error {
    var toStringElseNil: String {
        ""
    }
}
