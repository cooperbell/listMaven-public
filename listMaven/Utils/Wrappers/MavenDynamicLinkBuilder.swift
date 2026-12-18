import Foundation
import FirebaseDynamicLinks

protocol MavenDynamicLinkBuilderProtocol {
    func generateShortLink(
        withQueryItem queryItem: String,
        socialMetaTagParameters: SocialMetaTagParameters?,
        completion: @escaping (URL?, Error?) -> Void
    )
}

enum MavenDynamicLinkBuilderError: Error {
    case invalidURL(String)
}

class MavenDynamicLinkBuilder: MavenDynamicLinkBuilderProtocol {
    // MARK: - Private properties

    private let domainURIPrefix = "https://listmaven.page.link"
    private var bundleID: String {
        Bundle.main.bundleIdentifier ?? "columbia.listMaven"
    }
    private let appStoreID = "1528191547"
    private let minAppVersion = "1.2.1"

    // MARK: - Public methods

    func generateShortLink(
        withQueryItem queryItem: String,
        socialMetaTagParameters: SocialMetaTagParameters? = nil,
        completion: @escaping (URL?, Error?) -> Void
    ) {
        guard let link = URL(string: "\(domainURIPrefix)?\(queryItem)") else {
            let msg = "domainURIPrefix or queryItem incorrect"
            let error = MavenDynamicLinkBuilderError.invalidURL(msg)
            completion(nil, error)
            return
        }

        let linkBuilder = DynamicLinkComponents(link: link, domainURIPrefix: domainURIPrefix)
        addIOSParameters(linkBuilder)

        if let socialMetaTagParameters = socialMetaTagParameters {
            addSocialMetaTagParameters(
                linkBuilder,
                title: socialMetaTagParameters.title,
                description: socialMetaTagParameters.description)
        }

        linkBuilder?.shorten { url, warnings, error in
            if let error = error {
                print(error)
                completion(nil, error)
                return
            }

            if let warnings = warnings {
                print(warnings)
            }

            completion(url, nil)
        }
    }

    // MARK: - Private functions

    private func addIOSParameters(
        _ linkBuilder: DynamicLinkComponents?
    ) {
        linkBuilder?.iOSParameters = DynamicLinkIOSParameters(bundleID: bundleID)
        linkBuilder?.iOSParameters?.appStoreID = appStoreID
        linkBuilder?.iOSParameters?.minimumAppVersion = minAppVersion
    }

    private func addSocialMetaTagParameters(
        _ linkBuilder: DynamicLinkComponents?,
        title: String? = nil,
        description: String? = nil
    ) {
        linkBuilder?.socialMetaTagParameters = DynamicLinkSocialMetaTagParameters()
        linkBuilder?.socialMetaTagParameters?.title = title
        linkBuilder?.socialMetaTagParameters?.descriptionText = description
    }
}
