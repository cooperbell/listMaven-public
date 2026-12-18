import Foundation

extension Data {
    var asHexadecimal: String {
        map { String(format: "%02x", $0) }
            .joined()
    }

    var asUTF8String: String {
        String(decoding: self, as: UTF8.self)
    }

    func decode<T: Decodable>() -> T? {
        let decoder = JSONDecoder()
        return try? decoder.decode(T.self, from: self)
    }
}

extension Array where Element == Data {
    func decodeAll<T: Decodable>() -> [T] {
        compactMap { $0.decode() }
    }
}
