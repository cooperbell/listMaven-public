import Foundation

extension Array where Element == URLQueryItem {
    // MARK: - Methods

    func first(
        ofKey key: SendListLinkConstructor.QueryKey
    ) -> URLQueryItem? {
        first { $0.name == key.rawValue }
    }
}
