import UIKit

extension String {
    // MARK: - Properties

    var addStrikeThrough: NSAttributedString {
        let attributeString = NSMutableAttributedString(string: self)
        attributeString.addAttribute(
            NSAttributedString.Key.strikethroughStyle,
            value: NSUnderlineStyle.single.rawValue,
            range: NSRange(location: 0, length: attributeString.length))
        return attributeString
    }

    var underlined: NSAttributedString {
        let attributeString = NSMutableAttributedString(string: self)
        attributeString.addAttribute(
            NSAttributedString.Key.underlineStyle,
            value: NSUnderlineStyle.single.rawValue,
            range: NSRange(location: 0, length: attributeString.length))
        return attributeString
    }

    var sanitized: String {
        lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var asInt: Int? {
        let deFormattedString = self.replacingOccurrences(of: ",", with: "")
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .decimal
        return numberFormatter.number(from: deFormattedString) as? Int
    }

    var asData: Data? {
        var data = Data(capacity: count / 2)

        guard
            let regex = try? NSRegularExpression(pattern: "[0-9a-f]{1,2}", options: .caseInsensitive)
        else {
            return nil
        }

        regex.enumerateMatches(in: self, range: NSRange(startIndex..., in: self)) { match, _, _ in
            if let match = match {
                let byteString = (self as NSString).substring(with: match.range)
                if let num = UInt8(byteString, radix: 16) {
                    data.append(num)
                }
            }
        }

        return data.isEmpty ? nil : data
    }

    var asRange: NSRange {
        NSRange(location: 0, length: count)
    }

    var splitIntoWords: [String] {
        components(separatedBy: " ")
    }

    // MARK: - Methods

    func regexGetFirstMatch(pattern: String) -> String? {
        guard
            let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive)
        else {
            return nil
        }

        var stringMatches: [String] = []
        regex.enumerateMatches(in: self, range: NSRange(startIndex..., in: self)) { match, _, _ in
            if let match = match, let rangeThing = Range(match.range, in: self) {
                stringMatches.append(String(self[rangeThing]))
            }
        }

        return stringMatches.first
    }

    func containsRootSubstring(
        _ substr: String,
        ignoreExactMatch: Bool = true
    ) -> Bool {
        if self == substr && ignoreExactMatch {
            return false
        }

        let substrRangeLoc = (self as NSString)
            .localizedStandardRange(of: substr)
            .location

        return substrRangeLoc == 0
    }

    func containsWord(_ word: String) -> Bool {
        splitIntoWords.containsString(word) ||
            splitIntoWords.containsString(word + "s")
    }

    func convertToDate(format: Date.CommonDateFormat) -> Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = format.rawValue
        return dateFormatter.date(from: self)
    }

    func containsRoots(
        _ rootWords: [String]
    ) -> Bool {
        rootWords.allSatisfy { contains($0) }
    }

    func getRange(of subStr: String) -> NSRange {
        (self as NSString).range(of: subStr)
    }

    // MARK: - Static Methods

    static func compareAccordingToOrder(
        _ sortOrder: [String],
        case0: String,
        case1: String
    ) -> Bool {
        guard let first = sortOrder.firstIndex(of: case0) else {
            return false
        }

        guard let second = sortOrder.firstIndex(of: case1) else {
            return true
        }

        return first < second
    }
}
