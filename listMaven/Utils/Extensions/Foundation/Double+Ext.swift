import Foundation

extension Double {
    // MARK: - Properties

    var asInt: Int {
        Int(self)
    }

    // MARK: - Methods

    func rounded(digits: Int) -> Double {
        let behavior = NSDecimalNumberHandler(
            roundingMode: .bankers,
            scale: Int16(digits),
            raiseOnExactness: false,
            raiseOnOverflow: false,
            raiseOnUnderflow: false,
            raiseOnDivideByZero: true)

        return NSDecimalNumber(value: self)
            .rounding(accordingToBehavior: behavior)
            .doubleValue
    }

    private typealias Abbreviation = (threshold: Double, divisor: Double, suffix: String)

    func formatAbbreviated() -> String? {
        let numberFormatter = NumberFormatter()

        let abbreviations: [Abbreviation] = [
            (0, 1, ""),
            (1000.0, 1000.0, "K")
        ]

        let startValue = Double(abs(self))
        let abbreviation: Abbreviation = {
            var prevAbbreviation = abbreviations[0]
            for tmpAbbreviation in abbreviations {
                if startValue < tmpAbbreviation.threshold {
                    break
                }
                prevAbbreviation = tmpAbbreviation
            }
            return prevAbbreviation
        }()

        let value = Double(self) / abbreviation.divisor
        numberFormatter.positiveSuffix = abbreviation.suffix
        numberFormatter.negativeSuffix = abbreviation.suffix
        numberFormatter.allowsFloats = true
        numberFormatter.minimumIntegerDigits = 1
        numberFormatter.minimumFractionDigits = 0
        numberFormatter.maximumFractionDigits = startValue > 1000 ? 1 : 0

        return numberFormatter.string(from: NSNumber(value: value))
    }
}
