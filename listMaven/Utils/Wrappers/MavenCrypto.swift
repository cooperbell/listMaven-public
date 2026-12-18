import Foundation
import CryptoSwift
import Keys

protocol MavenCryptoProtocol {
    func aesEncrypt(_ string: String) -> String?
    func aesDecrypt(_ encryptedStr: String) -> String?
}

class MavenCrypto: MavenCryptoProtocol {
    // MARK: - Private Properties

    private let keys = ListMavenKeys()

    private var aesKey: String {
        keys.aesKeySendList
    }

    private var aesIV: String {
        keys.aesIVSendList
    }

    // MARK: - Public methods

    func aesEncrypt(_ string: String) -> String? {
        guard let data = string.data(using: .utf8) else {
            return nil
        }

        do {
            let uint8Data = [UInt8](data)
            let aes = try AES(key: aesKey, iv: aesIV, padding: .pkcs7)
            let encryptedStr = try aes.encrypt(uint8Data)
            return Data(encryptedStr).base64EncodedString()
        } catch {
            print(error)
            return nil
        }
    }

    func aesDecrypt(_ encryptedStr: String) -> String? {
        guard let data = Data(base64Encoded: encryptedStr) else {
            return nil
        }

        do {
            let decryptedStr = try AES(key: aesKey, iv: aesIV, padding: .pkcs7).decrypt([UInt8](data))
            return String(bytes: decryptedStr, encoding: .utf8)
        } catch {
            print(error.localizedDescription)
            return nil
        }
    }
}
