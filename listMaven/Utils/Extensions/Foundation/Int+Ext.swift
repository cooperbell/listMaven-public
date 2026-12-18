import Foundation

extension Int {
    // MARK: - Properties

    var asString: String {
        String(self)
    }

    var asFormattedString: String? {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .decimal
        return numberFormatter.string(from: self as NSNumber)
    }

    var asDouble: Double {
        Double(self)
    }
}
