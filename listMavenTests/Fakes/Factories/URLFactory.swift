import Foundation

@testable import listMaven














class URLFactory {
    static func stubURL(
        hostname: String = "fakeHostName",
        domain: String = "fakeDomain",
        queryItems: [URLQueryItem]? = nil
    ) -> URL? {
        var url = "https://\(hostname).\(domain)"
        if let queryItems = queryItems {
            url.append("?")
            queryItems.enumerated().forEach { (index, element) in
                guard let value = element.value else {
                    return
                }
                var param = "\(element.name)=\(value)"
                if index != queryItems.count - 1 {
                    param.append("&")
                }
                
                url.append(param)
            }
        }

        return URL(string: url)
    }
}
