import Foundation

class NSAttributedStringFactory {
    static func stub(
        string: String = "fakeString",
        attributes: [NSAttributedString.Key : Any]? = nil
    ) -> NSAttributedString {
        NSAttributedString(string: string, attributes: attributes)
    }
}
