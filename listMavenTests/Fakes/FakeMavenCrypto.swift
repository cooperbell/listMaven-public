@testable import listMaven

class FakeMavenCrypto: MavenCryptoProtocol {
    
    var aesEncryptCapturedStringParams: [String?] = []
    var aesEncryptStubReturn: String?
    
    func aesEncrypt(_ string: String) -> String? {
        aesEncryptCapturedStringParams.append(string)
        return aesEncryptStubReturn
    }
    
    var aesDecryptCapturedEncryptedStrParam: String?
    var aesDecryptStubReturn: String?
    
    func aesDecrypt(_ encryptedStr: String) -> String? {
        aesDecryptCapturedEncryptedStrParam = encryptedStr
        return aesDecryptStubReturn
    }
}
