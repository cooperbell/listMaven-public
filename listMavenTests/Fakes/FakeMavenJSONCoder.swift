import Foundation

@testable import listMaven

class FakeMavenJSONCoder: MavenJSONCoderProtocol {
    
    var encodeCapturedValueParam: Any?
    var encodeStubThrow: Bool = false
    var encodeStubReturn: Data?
    
    func encode<T>(
        _ value: T
    ) throws -> Data where T : Encodable {
        encodeCapturedValueParam = value
        if encodeStubThrow {
            throw FakeError.fakeError
        }
        return encodeStubReturn ?? Data()
    }
    
    var decodeCapturedTypeParam: Any?
    var decodeCapturedDataParam: Data?
    var decodeStubThrow: Bool = false
    var decodeStubReturn: Any?
    
    func decode<T>(
        _ type: T.Type,
        from data: Data
    ) throws -> T where T : Decodable {
        decodeCapturedTypeParam = type
        decodeCapturedDataParam = data
        
        if decodeStubThrow {
            throw FakeError.fakeError
        }
        
        if let decodeStubReturn = decodeStubReturn {
            return decodeStubReturn as! T
        } else {
            throw FakeError.fakeError
        }
    }
}
