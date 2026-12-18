import Foundation

enum MavenRegex {
    // MARK: - Static methods

    static func validate(
        _ candidate: String,
        against pattern: CommonPattern
    ) -> Bool {
        let predicate = NSPredicate(format: "SELF MATCHES %@", pattern.rawValue)
        return predicate.evaluate(with: candidate)
    }

    // MARK: - Enum

    enum CommonPattern: String {
        case emailPattern = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}" // http://emailregex.com/
    }
}
