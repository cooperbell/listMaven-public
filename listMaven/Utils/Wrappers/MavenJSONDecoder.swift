import Foundation

protocol MavenJSONCoderProtocol {
    func encode<T: Encodable>(_ value: T) throws -> Data
    func decode<T: Decodable>(_ type: T.Type, from data: Data) throws -> T
}

class MavenJSONCoder: MavenJSONCoderProtocol {
    var encoder = JSONEncoder()
    var decoder = JSONDecoder()

    func encode<T: Encodable>(
        _ value: T
    ) throws -> Data {
        try encoder.encode(value)
    }

    func decode<T: Decodable>(
        _ type: T.Type,
        from data: Data
    ) throws -> T {
        try decoder.decode(type, from: data)
    }
}
