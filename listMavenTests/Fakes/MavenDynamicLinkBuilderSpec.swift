import Foundation

@testable import listMaven

class FakeMavenDynamicLinkBuilder: MavenDynamicLinkBuilderProtocol {
    
    var generateShortLinkCapturedQueryItemParam: String?
    var generateShortLinkCapturedSocialMetaTagParams: SocialMetaTagParameters?
    var generateShortLinkStubCompletion: (URL?, Error?)?
    
    func generateShortLink(
        withQueryItem queryItem: String,
        socialMetaTagParameters: SocialMetaTagParameters?,
        completion: @escaping (URL?, Error?) -> Void
    ) {
        generateShortLinkCapturedQueryItemParam = queryItem
        generateShortLinkCapturedSocialMetaTagParams = socialMetaTagParameters
        completion(
            generateShortLinkStubCompletion?.0,
            generateShortLinkStubCompletion?.1)
    }
}
