import Foundation

protocol SendListLinkConstructorProtocol {
    func buildLinkForList(
        _ list: List,
        completion: @escaping (URL?, Error?) -> Void
    )

    func deserializeListFromStr(
        _ encryptedListStr: String
    ) -> List?

    func deserializeDateFromStr(
        _ encryptedDateStr: String
    ) -> Date?
}

struct SocialMetaTagParameters: Equatable {
    let title: String?
    let description: String?
}

enum SendListLinkBuilderError: Error {
    case listMaxSizeExceeded
    case general(String?)
}

class SendListLinkConstructor: SendListLinkConstructorProtocol, MavenLoggerProtocol {
    // MARK: - Enum

    enum QueryKey: String {
        case listData = "ld"
        case sendDate = "sd"
    }

    // MARK: - Public properties

    var mavenCrypto: MavenCryptoProtocol = MavenCrypto()

    var dynamicLinkBuilder: MavenDynamicLinkBuilderProtocol = MavenDynamicLinkBuilder()

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    var mavenJSONCoder: MavenJSONCoderProtocol = MavenJSONCoder()

    // MARK: - Public methods

    func buildLinkForList(
        _ list: List,
        completion: @escaping (URL?, Error?) -> Void
    ) {
        guard let queryItem = createQueryItem(list) else {
            let msg = "Unable to construct query item. Check list data or send date construction"
            let error = ListViewModelError.dynamicLinkCreationError(msg)
            log(.error, message: error.toString, error: error)
            completion(nil, error)
            return
        }

        let socialMetaTagParams = createSocialMetaTagParams(listName: list.name)

        dynamicLinkBuilder.generateShortLink(
            withQueryItem: queryItem,
            socialMetaTagParameters: socialMetaTagParams) { url, error in
            if let error = error {
                self.log(.error, message: error.toString, error: error)
                completion(nil, self.formatError(error))
                return
            }

            completion(url, nil)
        }
    }

    func deserializeListFromStr(
        _ encryptedListStr: String
    ) -> List? {
        guard
            let decryptedString = mavenCrypto.aesDecrypt(encryptedListStr),
            let compressedData = decryptedString.asData,
            let decompressedData = try? (compressedData as NSData).decompressed(using: .lzfse) as Data,
            var decodedList = try? mavenJSONCoder.decode(List.self, from: decompressedData)
        else {
            return nil
        }

        decodedList.uuid = mavenUtils.generateUUIDString()
        decodedList.createdDate = mavenUtils.getCurrentDate()

        return decodedList
    }

    func deserializeDateFromStr(
        _ encryptedDateStr: String
    ) -> Date? {
        guard
            let decryptedDateStr = mavenCrypto.aesDecrypt(encryptedDateStr),
            let date = decryptedDateStr.convertToDate(format: .isoFull)
        else {
            return nil
        }

        return date
    }

    // MARK: - Private Methods

    private func formatError(_ error: Error) -> Error? {
        let listTooLargePattern = "Length of DynamicLink \\d* is over the allowed limit of \\d*"
        if error.toString.regexGetFirstMatch(pattern: listTooLargePattern) != nil {
            return SendListLinkBuilderError.listMaxSizeExceeded
        } else {
            return error
        }
    }

    private func createQueryItem(_ list: List) -> String? {
        guard
            let listDataQueryParam = getListDataQueryParam(list),
            let sendDataQueryParam = getSendDateQueryParam()
        else {
            return nil
        }
        return listDataQueryParam + "&" + sendDataQueryParam
    }

    private func getListDataQueryParam(_ list: List) -> String? {
        guard
            let encodedListData = encodeListData(list),
            let encryptedListData = mavenCrypto.aesEncrypt(encodedListData)
        else {
            return nil
        }
        return "\(QueryKey.listData.rawValue)=\(encryptedListData)"
    }

    private func getSendDateQueryParam() -> String? {
        let dateStr = mavenUtils.getCurrentDate().format(.isoFull)
        guard let encryptedDateStr = mavenCrypto.aesEncrypt(dateStr) else {
            return nil
        }
        return "\(QueryKey.sendDate.rawValue)=\(encryptedDateStr)"
    }

    private func encodeListData(_ list: List) -> String? {
        if let data = try? mavenJSONCoder.encode(list),
            let compressedData = try? (data as NSData).compressed(using: .lzfse) {
            return (compressedData as Data).asHexadecimal
        }
        return nil
    }

    private func createSocialMetaTagParams(listName: String?) -> SocialMetaTagParameters {
        var title: String
        if let listName = listName {
            title = "List '\(listName)'"
        } else {
            title = "A list"
        }
        title += " has been sent to you"
        let description = "Tap Open below to import it"
        return SocialMetaTagParameters(title: title, description: description)
    }
}
