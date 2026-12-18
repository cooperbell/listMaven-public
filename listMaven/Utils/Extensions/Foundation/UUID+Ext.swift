import Foundation

extension UUID {
    var compressedUUIDString: String? {
        guard let tempUuid = NSUUID(uuidString: uuidString) else {
            return nil
        }

        let base64TailBuffer = "="
        var tempUuidBytes: UInt8 = 0
        tempUuid.getBytes(&tempUuidBytes)

        let data = Data(bytes: &tempUuidBytes, count: 16)
        let base64 = data.base64EncodedString(options: NSData.Base64EncodingOptions())
        let sanitizedBase64 = base64.replacingOccurrences(of: base64TailBuffer, with: "")

        return sanitizedBase64
    }
}
